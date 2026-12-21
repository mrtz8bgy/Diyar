<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Auth;
use App\Category;
use App\Http\Controllers\SadadPaymentController;
use App\Http\Controllers\MellatPaymentController;
use App\Http\Controllers\ClubPointController;
use App\Http\Controllers\OrderController;
use App\Http\Controllers\AffiliateController;
use App\Order;
use App\BusinessSetting;
use App\Coupon;
use App\CouponUsage;
use App\User;
use App\Address;
use Session;

class CheckoutController extends Controller
{

    public function __construct()
    {
        //
    }

    //check the selected payment gateway and redirect to that controller accordingly
    public function checkout(Request $request)
    {
        if ($request->isMethod('get')) {
            return redirect()->route('home');
        }

        if ($request->payment_option != null) {
            if (!$this->hasCartItems($request->session()->get('cart'))) {
                flash('سبد خرید شما خالی است؛ ابتدا کالا به سبد خرید اضافه کنید.')->warning();
                return redirect()->route('cart');
            }

            $shippingInfo = $request->session()->get('shipping_info');
            if (!$this->hasValidShippingInfo($shippingInfo)) {
                flash('لطفاً ابتدا اطلاعات نشانی و گیرنده را ثبت کنید.')->warning();
                return redirect()->route('checkout.shipping_info');
            }

            $paymentOption = $request->validate([
                'payment_option' => 'required|in:request_shipping_quote,sadad,mellat,cash_on_delivery',
                'include_packaging' => 'sometimes|boolean',
                'include_tipax' => 'sometimes|boolean',
            ])['payment_option'];

            $paymentSettings = [
                'sadad' => 'sadad_payment',
                'mellat' => 'mellat_payment',
                'cash_on_delivery' => 'cash_payment',
            ];
            if ($paymentOption !== 'request_shipping_quote'
                && \App\BusinessSetting::where('type', $paymentSettings[$paymentOption])->value('value') != 1) {
                flash('روش پرداخت انتخاب‌شده در حال حاضر فعال نیست.')->error();
                return redirect()->route('checkout.payment_info');
            }

            if ($paymentOption === 'sadad' && !app(SadadPaymentController::class)->isReady()) {
                flash('تنظیمات اتصال درگاه بانک ملی کامل نیست یا افزونه‌های لازم روی سرور فعال نیستند.')->error();
                return redirect()->route('checkout.payment_info');
            }
            if ($paymentOption === 'mellat' && !app(MellatPaymentController::class)->isReady()) {
                flash('تنظیمات اتصال درگاه بانک ملت کامل نیست یا افزونه SOAP روی سرور فعال نیست.')->error();
                return redirect()->route('checkout.payment_info');
            }

            $orderController = app(OrderController::class);
            $orderController->store($request);

            if ($paymentOption === 'sadad') {
                return app(SadadPaymentController::class)->checkout();
            }
            if ($paymentOption === 'mellat') {
                return app(MellatPaymentController::class)->checkout();
            }

            $request->session()->put('cart', collect([]));
            $request->session()->forget('delivery_info');
            $request->session()->forget('coupon_id');
            $request->session()->forget('coupon_discount');

            flash('سفارش با مبلغ نهایی ثبت شد.')->success();
            return redirect()->route('order_confirmed');
        }else {
            flash(__('گزینه پرداخت را انتخاب کنید.'))->success();
            return back();
        }
    }

    //redirects to this method after a successfull checkout
    public function checkout_done($order_id, $payment)
    {
        $order = Order::findOrFail($order_id);
        $order->payment_status = 'paid';
        $order->payment_status_string = 'paid';
        $order->payment_details = $payment;
        $order->save();

        if (\App\Addon::where('unique_identifier', 'affiliate_system')->first() != null && \App\Addon::where('unique_identifier', 'affiliate_system')->first()->activated) {
            $affiliateController = new AffiliateController;
            $affiliateController->processAffiliatePoints($order);
        }

        if (\App\Addon::where('unique_identifier', 'club_point')->first() != null && \App\Addon::where('unique_identifier', 'club_point')->first()->activated) {
            $clubpointController = new ClubPointController;
            $clubpointController->processClubPoints($order);
        }

        if(\App\Addon::where('unique_identifier', 'seller_subscription')->first() == null || !\App\Addon::where('unique_identifier', 'seller_subscription')->first()->activated){
            if (BusinessSetting::where('type', 'category_wise_commission')->first()->value != 1) {
                $commission_percentage = BusinessSetting::where('type', 'vendor_commission')->first()->value;
                foreach ($order->orderDetails as $key => $orderDetail) {
                    $orderDetail->payment_status = 'paid';
                    $orderDetail->save();
                    if($orderDetail->product->user->user_type == 'seller'){
                        $seller = $orderDetail->product->user->seller;
                        $seller->admin_to_pay = $seller->admin_to_pay + ($orderDetail->price*(100-$commission_percentage))/100 + $orderDetail->tax + $orderDetail->shipping_cost;
                        $seller->save();
                    }
                }
            }
            else{
                foreach ($order->orderDetails as $key => $orderDetail) {
                    $orderDetail->payment_status = 'paid';
                    $orderDetail->save();
                    if($orderDetail->product->user->user_type == 'seller'){
                        $commission_percentage = $orderDetail->product->category->commision_rate;
                        $seller = $orderDetail->product->user->seller;
                        $seller->admin_to_pay = $seller->admin_to_pay + ($orderDetail->price*(100-$commission_percentage))/100  + $orderDetail->tax + $orderDetail->shipping_cost;
                        $seller->save();
                    }
                }
            }
        }
        else {
            foreach ($order->orderDetails as $key => $orderDetail) {
                $orderDetail->payment_status = 'paid';
                $orderDetail->save();
                if($orderDetail->product->user->user_type == 'seller'){
																							 
                    $seller = $orderDetail->product->user->seller;
                    $seller->admin_to_pay = $seller->admin_to_pay + $orderDetail->price + $orderDetail->tax + $orderDetail->shipping_cost;
                    $seller->save();
                }
            }
        }

        $order->commission_calculated = 1;
        $order->save();

        Session::put('cart', collect([]));
        // Session::forget('order_id');
        Session::forget('payment_type');
        Session::forget('delivery_info');
        Session::forget('coupon_id');
        Session::forget('coupon_discount');

        flash(__('Payment completed'))->success();
        return redirect()->route('order_confirmed');
    }

    public function pay_existing_order(Request $request, $id)
    {
        $order = Order::findOrFail($id);
        $isOwner = Auth::check() && $order->user_id == Auth::id();
        $isGuestSessionOrder = $order->user_id == null && (int) Session::get('order_id') === (int) $order->id;

        abort_unless($isOwner || $isGuestSessionOrder, 403);

        if ($order->isPaid()) {
            flash('این سفارش قبلاً پرداخت شده است.')->warning();
            return redirect()->route('order_confirmed');
        }
        $order->applyCurrentFeesToLegacyOrder();

        $request->validate([
            'payment_option' => 'required|in:sadad,mellat,cash_on_delivery',
        ]);

        $order->payment_type = $request->payment_option;
        $order->save();
        Session::put('order_id', $order->id);
        Session::put('payment_type', 'cart_payment');

        if ($request->payment_option === 'sadad') {
            if (\App\BusinessSetting::where('type', 'sadad_payment')->value('value') != 1) {
                abort(403);
            }
            return app(SadadPaymentController::class)->checkout();
        }
        if ($request->payment_option === 'mellat') {
            if (\App\BusinessSetting::where('type', 'mellat_payment')->value('value') != 1) {
                abort(403);
            }
            return app(MellatPaymentController::class)->checkout();
        }

        if (\App\BusinessSetting::where('type', 'cash_payment')->value('value') != 1) {
            abort(403);
        }
        flash('سفارش شما با موفقیت ثبت شد و مبلغ نهایی هنگام تحویل دریافت می‌شود.')->success();
        return redirect()->route('order_confirmed');
    }

    public function get_shipping_info(Request $request)
    {
        if($this->hasCartItems($request->session()->get('cart'))){
            $categories = Category::all();
            return view('frontend.shipping_info', compact('categories'));
        }
        flash(__('Your cart is empty'))->success();
        return back();
    }

    public function store_shipping_info(Request $request)
    {
        if (!$this->hasCartItems($request->session()->get('cart'))) {
            flash('سبد خرید شما خالی است؛ ابتدا کالا به سبد خرید اضافه کنید.')->warning();
            return redirect()->route('cart');
        }

        if (Auth::check()) {
            if($request->address_id == null){
                flash("لطفاً یک آدرس برای دریافت مرسوله اضافه کنید")->warning();
                return back();
            }
            $address = Address::findOrFail($request->address_id);
            $data['name'] = Auth::user()->name;
            $data['email'] = Auth::user()->email;
            $data['address'] = $address->address;
            $data['country'] = $address->country;
            $data['city'] = $address->city;
            $data['postal_code'] = $address->postal_code;
            $data['phone'] = $address->phone;
            $data['checkout_type'] = $request->checkout_type;
        }
        else {
            $data['name'] = $request->name;
            $data['email'] = $request->email;
            $data['address'] = $request->address;
            $data['country'] = $request->country;
            $data['city'] = $request->city;
            $data['postal_code'] = $request->postal_code;
            $data['phone'] = $request->phone;
            $data['checkout_type'] = $request->checkout_type;
        }

        $shipping_info = $data;
        $request->session()->put('shipping_info', $shipping_info);

        $subtotal = 0;
        $tax = 0;
        $shipping = 0;
        foreach ((Session::get('cart') ?? []) as $key => $cartItem){
            $subtotal += $cartItem['price']*$cartItem['quantity'];
            $tax += $cartItem['tax']*$cartItem['quantity'];
            $shipping += $cartItem['shipping']*$cartItem['quantity'];
        }

        $total = $subtotal + $tax + $shipping;

        if(Session::has('coupon_discount')){
                $total -= Session::get('coupon_discount');
        }

        return view('frontend.delivery_info');
        // return view('frontend.payment_select', compact('total'));
    }

    public function store_delivery_info(Request $request)
    {
        if($this->hasCartItems($request->session()->get('cart'))){
            $cart = $request->session()->get('cart', collect([]));
            $cart = $cart->map(function ($object, $key) use ($request) {
                if(\App\Product::find($object['id'])->added_by == 'admin'){
                    if($request['shipping_type_admin'] == 'home_delivery'){
                        $object['shipping_type'] = 'home_delivery';
                        $object['shipping'] = \App\Product::find($object['id'])->shipping_cost;
                    }
                    else{
                        $object['shipping_type'] = 'pickup_point';
                        $object['pickup_point'] = $request->pickup_point_id_admin;
                        $object['shipping'] = 0;
                    }
                }
                else{
                    if($request['shipping_type_'.\App\Product::find($object['id'])->user_id] == 'home_delivery'){
                        $object['shipping_type'] = 'home_delivery';
                        $object['shipping'] = \App\Product::find($object['id'])->shipping_cost;
                    }
                    else{
                        $object['shipping_type'] = 'pickup_point';
                        $object['pickup_point'] = $request['pickup_point_id_'.\App\Product::find($object['id'])->user_id];
                        $object['shipping'] = 0;
                    }
                }
                return $object;
            });

            $request->session()->put('cart', $cart);

            $subtotal = 0;
            $tax = 0;
            $shipping = 0;
            foreach ((Session::get('cart') ?? []) as $key => $cartItem){
                $subtotal += $cartItem['price']*$cartItem['quantity'];
                $tax += $cartItem['tax']*$cartItem['quantity'];
                $shipping += $cartItem['shipping']*$cartItem['quantity'];
            }

            $total = $subtotal + $tax + $shipping;

            if(Session::has('coupon_discount')){
                    $total -= Session::get('coupon_discount');
            }

            //dd($total);

            $packagingFee = (float) (BusinessSetting::where('type', 'packaging_fee')->value('value') ?? 0);
            $tipaxShippingFee = (float) (BusinessSetting::where('type', 'tipax_shipping_fee')->value('value') ?? 0);

            return view('frontend.payment_select', compact('total', 'packagingFee', 'tipaxShippingFee'));
        }
        else {
            flash('سبد خرید شما خالی است')->warning();
            return redirect()->route('home');
        }
    }

    public function get_payment_info(Request $request)
    {
        if (!$this->hasCartItems($request->session()->get('cart'))) {
            flash('سبد خرید شما خالی است؛ ابتدا کالا به سبد خرید اضافه کنید.')->warning();
            return redirect()->route('cart');
        }

        $subtotal = 0;
        $tax = 0;
        $shipping = 0;
        foreach ((Session::get('cart') ?? []) as $key => $cartItem){
            $subtotal += $cartItem['price']*$cartItem['quantity'];
            $tax += $cartItem['tax']*$cartItem['quantity'];
            $shipping += $cartItem['shipping']*$cartItem['quantity'];
        }

        $total = $subtotal + $tax + $shipping;
        if(Session::has('coupon_discount')){
                $total -= Session::get('coupon_discount');
        }

        $packagingFee = (float) (BusinessSetting::where('type', 'packaging_fee')->value('value') ?? 0);
        $tipaxShippingFee = (float) (BusinessSetting::where('type', 'tipax_shipping_fee')->value('value') ?? 0);

        return view('frontend.payment_select', compact('total', 'packagingFee', 'tipaxShippingFee'));
    }

    private function hasValidShippingInfo($shippingInfo)
    {
        if (!is_array($shippingInfo)) {
            return false;
        }

        foreach (['name', 'address', 'city'] as $field) {
            if (!isset($shippingInfo[$field]) || trim((string) $shippingInfo[$field]) === '') {
                return false;
            }
        }

        return true;
    }

    private function hasCartItems($cart)
    {
        return (is_array($cart) || $cart instanceof \Countable) && count($cart) > 0;
    }

    public function apply_coupon_code(Request $request){
        //dd($request->all());
        $coupon = Coupon::where('code', $request->code)->first();

        if($coupon != null){
            if(strtotime(date('d-m-Y')) >= $coupon->start_date && strtotime(date('d-m-Y')) <= $coupon->end_date){
                if(CouponUsage::where('user_id', Auth::user()->id)->where('coupon_id', $coupon->id)->first() == null){
                    $coupon_details = json_decode($coupon->details);

                    if ($coupon->type == 'cart_base')
                    {
                        $subtotal = 0;
                        $tax = 0;
                        $shipping = 0;
                        foreach ((Session::get('cart') ?? []) as $key => $cartItem)
                        {
                            $subtotal += $cartItem['price']*$cartItem['quantity'];
                            $tax += $cartItem['tax']*$cartItem['quantity'];
                            $shipping += $cartItem['shipping']*$cartItem['quantity'];
                        }
                        $sum = $subtotal+$tax+$shipping;

                        if ($sum > $coupon_details->min_buy) {
                            if ($coupon->discount_type == 'percent') {
                                $coupon_discount =  ($sum * $coupon->discount)/100;
                                if ($coupon_discount > $coupon_details->max_discount) {
                                    $coupon_discount = $coupon_details->max_discount;
                                }
                            }
                            elseif ($coupon->discount_type == 'amount') {
                                $coupon_discount = $coupon->discount;
                            }
                            $request->session()->put('coupon_id', $coupon->id);
                            $request->session()->put('coupon_discount', $coupon_discount);
                            flash('کد تخفیف اعمال شد')->success();
                        }
                    }
                    elseif ($coupon->type == 'product_base')
                    {
                        $coupon_discount = 0;
                        foreach ((Session::get('cart') ?? []) as $key => $cartItem){
                            foreach ($coupon_details as $key => $coupon_detail) {
                                if($coupon_detail->product_id == $cartItem['id']){
                                    if ($coupon->discount_type == 'percent') {
                                        $coupon_discount += $cartItem['price']*$coupon->discount/100;
                                    }
                                    elseif ($coupon->discount_type == 'amount') {
                                        $coupon_discount += $coupon->discount;
                                    }
                                }
                            }
                        }
                        $request->session()->put('coupon_id', $coupon->id);
                        $request->session()->put('coupon_discount', $coupon_discount);
                        flash('کد تخفیف اعمال شد')->success();
                    }
                }
                else{
                    flash('قبلاً از این کد استفاده کرده‌اید')->warning();
                }
            }
            else{
                flash('کد تخفیف منقضی شده است')->warning();
            }
        }
        else {
            flash('کد تخفیف معتبر نیست')->warning();
        }
        return back();
    }

    public function remove_coupon_code(Request $request){
        $request->session()->forget('coupon_id');
        $request->session()->forget('coupon_discount');
        return back();
    }

    public function order_confirmed(){
        $order = Order::findOrFail(Session::get('order_id'));
        abort_unless(
            (Auth::check() && $order->user_id == Auth::id())
            || ($order->user_id == null && (int) Session::get('order_id') === (int) $order->id),
            403
        );
        if (!$order->isPaid()) {
            $order->applyCurrentFeesToLegacyOrder();
        }
        return view('frontend.order_confirmed', compact('order'));
    }
}
