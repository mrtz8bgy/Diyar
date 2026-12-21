<?php

namespace App\Http\Controllers;

use App\BusinessSetting;
use App\Order;
use App\Support\SadadTransactionKey;
use Illuminate\Contracts\Encryption\DecryptException;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Crypt;
use Illuminate\Support\Facades\Log;
use RuntimeException;
use Throwable;

class SadadPaymentController extends Controller
{
    const PAYMENT_REQUEST_URL = 'https://sadad.shaparak.ir/vpg/api/v0/Request/PaymentRequest';
    const VERIFY_URL = 'https://sadad.shaparak.ir/vpg/api/v0/Advice/Verify';
    const PURCHASE_URL = 'https://sadad.shaparak.ir/VPG/Purchase';

    public function isReady()
    {
        $settings = $this->gatewaySettings();

        return $settings['active'] && $settings['merchant'] && $settings['terminalId']
            && SadadTransactionKey::decode($settings['transactionKey']) !== false
            && function_exists('curl_init') && function_exists('openssl_encrypt');
    }

    public function checkout()
    {
        $order = Order::find(session('order_id'));

        if (!$order || $order->payment_type !== 'sadad' || $order->isPaid()) {
            flash('سفارش معتبری برای پرداخت بانک ملی پیدا نشد.')->error();
            return redirect()->route('checkout.payment_info');
        }

        $settings = $this->gatewaySettings();
        if (!$settings['active'] || !$settings['merchant'] || !$settings['terminalId'] || !$settings['transactionKey']) {
            flash('درگاه پرداخت بانک ملی فعال نیست یا تنظیمات اتصال آن کامل نشده است.')->error();
            return redirect()->route('checkout.payment_info');
        }

        $amountToman = (int) round((float) $order->grand_total);
        $amountRial = $amountToman * 10;
        if ($amountToman < 1 || $amountRial > 9999999999) {
            flash('مبلغ سفارش برای پرداخت از طریق بانک ملی معتبر نیست.')->error();
            return redirect()->route('checkout.payment_info');
        }

        $orderId = (string) $order->id;
        $details = [
            'provider' => 'sadad',
            'order_id' => $orderId,
            'amount_toman' => $amountToman,
            'amount_rial' => $amountRial,
            'status' => 'pending',
        ];

        try {
            $payload = [
                'TerminalId' => $settings['terminalId'],
                'MerchantId' => $settings['merchant'],
                'Amount' => $amountRial,
                'SignData' => $this->sign($settings['transactionKey'], $settings['terminalId'].';'.$orderId.';'.$amountRial),
                'ReturnUrl' => route('sadad.callback'),
                'LocalDateTime' => date('m/d/Y g:i:s a'),
                'OrderId' => $orderId,
            ];

            $order->payment_details = json_encode($details, JSON_UNESCAPED_UNICODE);
            $order->save();

            $response = $this->callSadadApi(self::PAYMENT_REQUEST_URL, $payload);
            if (!isset($response['ResCode']) || (string) $response['ResCode'] !== '0'
                || empty($response['Token']) || !is_scalar($response['Token'])) {
                $responseCode = isset($response['ResCode']) && is_scalar($response['ResCode'])
                    ? (string) $response['ResCode']
                    : 'missing';
                $description = isset($response['Description']) && is_scalar($response['Description'])
                    ? trim((string) $response['Description'])
                    : '';
                throw new RuntimeException(
                    'Sadad PaymentRequest was rejected or returned no token (response code '.$responseCode.')'
                    .($description !== '' ? ': '.$description : '.')
                );
            }

            $details['token'] = (string) $response['Token'];
            $order->payment_details = json_encode($details, JSON_UNESCAPED_UNICODE);
            $order->save();

            return redirect()->away(self::PURCHASE_URL.'?Token='.urlencode($details['token']));
        } catch (Throwable $exception) {
            $details['status'] = 'failed';
            $order->payment_details = json_encode($details, JSON_UNESCAPED_UNICODE);
            $order->save();

            Log::error('Sadad payment authorization failed.', [
                'order_id' => $order->id,
                'message' => $exception->getMessage(),
            ]);
            flash('اتصال به درگاه بانک ملی ناموفق بود. لطفاً دوباره تلاش کنید.')->error();
            return redirect()->route('checkout.payment_info');
        }
    }

    public function callback(Request $request)
    {
        $orderId = $request->input('OrderId');
        $token = $request->input('Token', $request->input('token'));
        $responseCode = $request->input('ResCode');

        if (!is_scalar($orderId) || !ctype_digit((string) $orderId)
            || !is_scalar($token) || (string) $token === '') {
            flash('اطلاعات بازگشت از درگاه بانک ملی معتبر نیست.')->error();
            return redirect()->route('home');
        }

        $order = Order::find($orderId);
        $details = $order ? json_decode($order->payment_details, true) : null;
        if (!$order || $order->payment_type !== 'sadad'
            || !is_array($details) || !isset($details['provider'], $details['order_id'], $details['token'])
            || !isset($details['amount_toman'], $details['amount_rial'])
            || $details['provider'] !== 'sadad'
            || (string) $details['order_id'] !== (string) $order->id
            || (string) $details['token'] !== (string) $token
            || (int) $details['amount_toman'] !== (int) round((float) $order->grand_total)
            || (int) $details['amount_rial'] !== ((int) round((float) $order->grand_total) * 10)) {
            flash('سفارش متناظر با پرداخت بانک ملی معتبر نیست.')->error();
            return redirect()->route('home');
        }

        if ($order->isPaid()) {
            session(['order_id' => $order->id]);
            return redirect()->route('order_confirmed');
        }

        if (!is_scalar($responseCode) || (string) $responseCode !== '0') {
            $details['status'] = 'failed';
            $order->payment_details = json_encode($details, JSON_UNESCAPED_UNICODE);
            $order->save();
            flash('پرداخت بانک ملی انجام نشد.')->error();
            return redirect()->route('checkout.payment_info');
        }

        $settings = $this->gatewaySettings();
        if (!$settings['merchant'] || !$settings['terminalId'] || !$settings['transactionKey']) {
            Log::error('Sadad callback could not be verified because gateway settings are incomplete.', [
                'order_id' => $order->id,
            ]);
            flash('امکان تأیید پرداخت در حال حاضر وجود ندارد. لطفاً با پشتیبانی تماس بگیرید.')->error();
            return redirect()->route('checkout.payment_info');
        }

        try {
            $verification = $this->callSadadApi(self::VERIFY_URL, [
                'Token' => (string) $token,
                'SignData' => $this->sign($settings['transactionKey'], (string) $token),
            ]);

            if (!isset($verification['ResCode']) || (string) $verification['ResCode'] !== '0'
                || (isset($verification['OrderId']) && (string) $verification['OrderId'] !== (string) $order->id)) {
                throw new RuntimeException('Sadad payment verification was rejected.');
            }

            $details['status'] = 'paid';
            $details['tracking_code'] = isset($verification['SystemTraceNo'])
                ? (string) $verification['SystemTraceNo']
                : null;
            $details['retrieval_reference'] = isset($verification['RetrivalRefNo'])
                ? (string) $verification['RetrivalRefNo']
                : null;
            $order->payment_details = json_encode($details, JSON_UNESCAPED_UNICODE);
            $order->save();

            session(['order_id' => $order->id]);
            $paymentDetails = json_encode([
                'provider' => 'sadad',
                'transaction_id' => $token,
                'tracking_code' => $details['tracking_code'],
                'retrieval_reference' => $details['retrieval_reference'],
            ], JSON_UNESCAPED_UNICODE);

            return app(CheckoutController::class)->checkout_done($order->id, $paymentDetails);
        } catch (Throwable $exception) {
            Log::warning('Sadad payment callback was not verified.', [
                'order_id' => $order->id,
                'message' => $exception->getMessage(),
            ]);
            flash('پرداخت بانک ملی تأیید نشد. در صورت کسر وجه، مبلغ طبق روال بانک به حساب شما بازمی‌گردد.')->error();
            return redirect()->route('checkout.payment_info');
        }
    }

    protected function callSadadApi($url, array $data)
    {
        $payload = json_encode($data, JSON_UNESCAPED_UNICODE);
        if ($payload === false) {
            throw new RuntimeException('Sadad request data could not be encoded as JSON.');
        }

        $handle = curl_init($url);
        if ($handle === false) {
            throw new RuntimeException('Could not initialize the Sadad API request.');
        }

        try {
            curl_setopt_array($handle, [
                CURLOPT_HTTPHEADER => ['Content-Type: application/json; charset=utf-8'],
                CURLOPT_POST => true,
                CURLOPT_POSTFIELDS => $payload,
                CURLOPT_RETURNTRANSFER => true,
                CURLOPT_CONNECTTIMEOUT => 10,
                CURLOPT_TIMEOUT => 30,
                CURLOPT_SSL_VERIFYPEER => true,
                CURLOPT_SSL_VERIFYHOST => 2,
            ]);

            $body = curl_exec($handle);
            if ($body === false) {
                throw new RuntimeException(
                    'Sadad API request failed (cURL '.curl_errno($handle).'): '.curl_error($handle)
                );
            }

            $status = (int) curl_getinfo($handle, CURLINFO_HTTP_CODE);
            if ($status < 200 || $status >= 300) {
                throw new RuntimeException('Sadad API returned HTTP status '.$status.'.');
            }
        } finally {
            curl_close($handle);
        }

        $response = json_decode($body, true);
        if (!is_array($response)) {
            throw new RuntimeException('Sadad API returned an invalid JSON response.');
        }

        return $response;
    }

    protected function sign($transactionKey, $value)
    {
        $key = SadadTransactionKey::decode($transactionKey);
        if ($key === false) {
            throw new RuntimeException('Sadad transaction key must be canonical Base64 and decode to at least 24 bytes.');
        }

        $signature = openssl_encrypt($value, 'DES-EDE3', $key, OPENSSL_RAW_DATA);
        if ($signature === false) {
            throw new RuntimeException('Sadad request data could not be signed.');
        }

        return base64_encode($signature);
    }

    private function gatewaySettings()
    {
        $values = [];
        foreach ([
            'merchant' => 'sadad_merchant',
            'terminalId' => 'sadad_terminal_id',
            'transactionKey' => 'sadad_transaction_key',
        ] as $configKey => $settingType) {
            $configuredValue = config('gateways.sadad.'.$configKey, '');
            if (is_string($configuredValue) && trim($configuredValue) !== '') {
                $values[$configKey] = $configuredValue;
                continue;
            }

            $encrypted = BusinessSetting::where('type', $settingType)->value('value');
            if (!$encrypted) {
                $values[$configKey] = $configuredValue;
                continue;
            }

            if ($configKey === 'transactionKey'
                && strpos($encrypted, SadadTransactionKey::PLAIN_TEXT_PREFIX) === 0) {
                $plainTextKey = config('gateways.sadad.allowPlainTextKey', false)
                    ? SadadTransactionKey::markedPlainTextValue($encrypted)
                    : false;

                if ($plainTextKey !== false) {
                    $values[$configKey] = $plainTextKey;
                } else {
                    Log::error('Stored Sadad plain-text transaction key is disabled or invalid.', [
                        'setting' => $settingType,
                    ]);
                    $values[$configKey] = '';
                }

                continue;
            }

            try {
                $decryptedValue = Crypt::decrypt($encrypted);
                if ($configKey === 'transactionKey'
                    && SadadTransactionKey::decode($decryptedValue) === false) {
                    Log::error('Stored Sadad transaction key has an invalid format.', [
                        'setting' => $settingType,
                    ]);
                    $values[$configKey] = '';
                } else {
                    $values[$configKey] = $decryptedValue;
                }
            } catch (DecryptException $exception) {
                Log::error('Stored Sadad configuration could not be decrypted.', [
                    'setting' => $settingType,
                ]);
                $values[$configKey] = '';
            }
        }

        return array_merge(config('gateways.sadad', []), $values, [
            'active' => BusinessSetting::where('type', 'sadad_payment')->value('value') == 1,
            'callback-url' => route('sadad.callback'),
        ]);
    }
}
