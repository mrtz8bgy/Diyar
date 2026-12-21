<?php

namespace App\Http\Controllers;

use App\BusinessSetting;
use App\Order;
use Illuminate\Contracts\Encryption\DecryptException;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Crypt;
use Illuminate\Support\Facades\Log;
use SoapClient;
use Throwable;

class MellatPaymentController extends Controller
{
    public function isReady()
    {
        $settings = $this->gatewaySettings();

        return $settings['active'] && $settings['terminalId'] && $settings['username']
            && $settings['password'] && class_exists(SoapClient::class);
    }

    public function checkout()
    {
        $order = Order::find(session('order_id'));

        if (!$order || $order->payment_type !== 'mellat') {
            flash('سفارش معتبری برای پرداخت بانک ملت پیدا نشد.')->error();
            return redirect()->route('checkout.payment_info');
        }

        $settings = $this->gatewaySettings();
        if (!$settings['active'] || !$settings['terminalId'] || !$settings['username'] || !$settings['password']) {
            flash('درگاه پرداخت بانک ملت فعال نیست یا تنظیمات اتصال آن کامل نشده است.')->error();
            return redirect()->route('checkout.payment_info');
        }

        if (!class_exists(SoapClient::class)) {
            Log::error('Mellat payment requires the PHP SOAP extension.');
            flash('افزونه SOAP روی سرور فعال نیست؛ لطفاً با پشتیبانی سایت تماس بگیرید.')->error();
            return redirect()->route('checkout.payment_info');
        }

        $amountToman = (int) round((float) $order->grand_total);
        if ($amountToman < 1000) {
            flash('حداقل مبلغ قابل پرداخت از طریق بانک ملت ۱۰۰۰ تومان است.')->error();
            return redirect()->route('checkout.payment_info');
        }

        $orderId = (string) $order->id;
        $details = [
            'provider' => 'mellat',
            'order_id' => $orderId,
            'amount' => $amountToman,
            'status' => 'pending',
        ];

        try {
            $order->payment_details = json_encode($details, JSON_UNESCAPED_UNICODE);
            $order->save();

            $parameters = [
                'terminalId' => $settings['terminalId'],
                'userName' => $settings['username'],
                'userPassword' => $settings['password'],
                'orderId' => $orderId,
                'amount' => $amountToman * 10,
                'localDate' => date('Ymd'),
                'localTime' => date('His'),
                'additionalData' => '',
                'callBackUrl' => route('mellat.callback'),
                'payerId' => 0,
            ];

            $response = $this->soapClient($settings)->bpPayRequest($parameters);
            $result = explode(',', $this->responseValue($response), 2);
            $responseCode = isset($result[0]) ? trim($result[0]) : '';
            $refId = isset($result[1]) ? trim($result[1]) : '';

            if ($responseCode !== '0' || $refId === '') {
                $code = $responseCode !== '' ? $responseCode : 'missing';
                throw new \RuntimeException(
                    'Mellat bpPayRequest was rejected or returned no RefId (response code '.$code.').'
                );
            }

            $details['ref_id'] = $refId;
            $order->payment_details = json_encode($details, JSON_UNESCAPED_UNICODE);
            $order->save();

            return response()->view('frontend.payment.mellat_redirect', compact('refId'));
        } catch (Throwable $exception) {
            $details['status'] = 'failed';
            $order->payment_details = json_encode($details, JSON_UNESCAPED_UNICODE);
            $order->save();

            Log::error('Mellat payment authorization failed.', [
                'order_id' => $order->id,
                'message' => $exception->getMessage(),
            ]);
            flash('اتصال به درگاه بانک ملت ناموفق بود. لطفاً دوباره تلاش کنید.')->error();
            return redirect()->route('checkout.payment_info');
        }
    }

    public function callback(Request $request)
    {
        $saleOrderId = $request->input('SaleOrderId');
        $orderId = $request->input('OrderId', $saleOrderId);
        $saleReferenceId = $request->input('SaleReferenceId');
        $responseCode = $request->input('ResCode');

        if (!is_scalar($orderId) || !ctype_digit((string) $orderId)
            || !is_scalar($saleOrderId) || !ctype_digit((string) $saleOrderId)) {
            flash('اطلاعات بازگشت از درگاه بانک ملت معتبر نیست.')->error();
            return redirect()->route('home');
        }

        $order = Order::find($orderId);
        $details = $order ? json_decode($order->payment_details, true) : null;
        if (!$order || $order->payment_type !== 'mellat'
            || !is_array($details) || !isset($details['provider'], $details['order_id'])
            || $details['provider'] !== 'mellat' || (string) $details['order_id'] !== (string) $order->id
            || (string) $saleOrderId !== (string) $order->id) {
            flash('سفارش متناظر با پرداخت بانک ملت معتبر نیست.')->error();
            return redirect()->route('home');
        }

        if ($order->isPaid()) {
            session(['order_id' => $order->id]);
            return redirect()->route('order_confirmed');
        }

        if ((string) $responseCode !== '0') {
            flash('پرداخت بانک ملت انجام نشد.')->error();
            return redirect()->route('checkout.payment_info');
        }

        $refId = $request->input('RefId');
        if (!isset($details['amount']) || !is_numeric($details['amount'])
            || (int) $details['amount'] !== (int) round((float) $order->grand_total)
            || !is_scalar($saleReferenceId) || !ctype_digit((string) $saleReferenceId)
            || !isset($details['ref_id']) || !is_scalar($refId)
            || (string) $details['ref_id'] !== (string) $refId) {
            Log::warning('Mellat callback did not match the initiated transaction.', [
                'order_id' => $order->id,
            ]);
            flash('اطلاعات پرداخت بانک ملت با سفارش مطابقت ندارد.')->error();
            return redirect()->route('checkout.payment_info');
        }

        $settings = $this->gatewaySettings();
        if (!$settings['terminalId'] || !$settings['username'] || !$settings['password']) {
            Log::error('Mellat callback could not be verified because gateway settings are incomplete.', [
                'order_id' => $order->id,
            ]);
            flash('امکان تأیید پرداخت در حال حاضر وجود ندارد. لطفاً با پشتیبانی تماس بگیرید.')->error();
            return redirect()->route('checkout.payment_info');
        }

        if (!class_exists(SoapClient::class)) {
            Log::error('Mellat callback could not be verified because the PHP SOAP extension is unavailable.', [
                'order_id' => $order->id,
            ]);
            flash('امکان تأیید پرداخت در حال حاضر وجود ندارد. لطفاً با پشتیبانی تماس بگیرید.')->error();
            return redirect()->route('checkout.payment_info');
        }

        $parameters = [
            'terminalId' => $settings['terminalId'],
            'userName' => $settings['username'],
            'userPassword' => $settings['password'],
            'orderId' => (string) $order->id,
            'saleOrderId' => (string) $saleOrderId,
            'saleReferenceId' => (string) $saleReferenceId,
        ];

        try {
            $client = $this->soapClient($settings);
            $verifyResponse = $client->bpVerifyRequest($parameters);
            if ($this->responseValue($verifyResponse) !== '0') {
                Log::warning('Mellat payment verification was rejected.', [
                    'order_id' => $order->id,
                    'response_code' => $this->responseValue($verifyResponse),
                ]);
                flash('پرداخت بانک ملت تأیید نشد. در صورت کسر وجه، مبلغ طبق روال بانک بازمی‌گردد.')->error();
                return redirect()->route('checkout.payment_info');
            }

            $settleResponse = $client->bpSettleRequest($parameters);
            if (!in_array($this->responseValue($settleResponse), ['0', '45'], true)) {
                Log::warning('Mellat payment settlement was rejected.', [
                    'order_id' => $order->id,
                    'response_code' => $this->responseValue($settleResponse),
                ]);
                flash('تأیید نهایی پرداخت بانک ملت انجام نشد؛ لطفاً با پشتیبانی تماس بگیرید.')->error();
                return redirect()->route('checkout.payment_info');
            }
        } catch (Throwable $exception) {
            Log::error('Mellat payment callback verification failed.', [
                'order_id' => $order->id,
                'message' => $exception->getMessage(),
            ]);
            flash('تأیید پرداخت بانک ملت ناموفق بود. در صورت کسر وجه، مبلغ طبق روال بانک بازمی‌گردد.')->error();
            return redirect()->route('checkout.payment_info');
        }

        session(['order_id' => $order->id]);
        $paymentDetails = json_encode([
            'provider' => 'mellat',
            'transaction_id' => (string) $saleReferenceId,
            'order_id' => (string) $order->id,
            'ref_id' => isset($details['ref_id']) ? $details['ref_id'] : null,
            'sale_order_id' => (string) $saleOrderId,
            'sale_reference_id' => (string) $saleReferenceId,
        ], JSON_UNESCAPED_UNICODE);

        return app(CheckoutController::class)->checkout_done($order->id, $paymentDetails);
    }

    private function gatewaySettings()
    {
        $values = [];
        foreach ([
            'terminalId' => 'mellat_terminal_id',
            'username' => 'mellat_username',
            'password' => 'mellat_password',
        ] as $configKey => $settingType) {
            $values[$configKey] = config('gateways.mellat.'.$configKey, '');
            $encrypted = BusinessSetting::where('type', $settingType)->value('value');
            try {
                if ($encrypted) {
                    $values[$configKey] = Crypt::decrypt($encrypted);
                }
            } catch (DecryptException $exception) {
                Log::error('Stored Mellat configuration could not be decrypted.', [
                    'setting' => $settingType,
                ]);
                $values[$configKey] = '';
            }
        }

        return array_merge(config('gateways.mellat', []), $values, [
            'active' => BusinessSetting::where('type', 'mellat_payment')->value('value') == 1,
        ]);
    }

    private function soapClient(array $settings)
    {
        return new SoapClient($settings['wsdl'], [
            'encoding' => 'UTF-8',
            'connection_timeout' => 15,
            'exceptions' => true,
        ]);
    }

    private function responseValue($response)
    {
        return is_object($response) && isset($response->return)
            ? trim((string) $response->return)
            : '';
    }
}
