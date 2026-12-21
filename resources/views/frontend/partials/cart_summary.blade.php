@php
    $cartBusinessSettings = \App\BusinessSetting::whereIn('type', [
        'shipping_type',
        'flat_rate_shipping_cost',
        'shipping_cost_admin',
        'coupon_system',
    ])->pluck('value', 'type');
    $cartShippingType = $cartBusinessSettings->get('shipping_type', '');
    $cartFlatRateShippingCost = (float) $cartBusinessSettings->get('flat_rate_shipping_cost', 0);
    $cartAdminShippingCost = (float) $cartBusinessSettings->get('shipping_cost_admin', 0);
    $cartCouponSystemEnabled = (int) $cartBusinessSettings->get('coupon_system', 0) === 1;
@endphp

<div class="card sticky-top">
    <div class="card-title py-3">
        <div class="row align-items-center">
            <div class="col-6">
                <h3 class="heading heading-3 strong-400 mb-0">
                    <span>{{__('Summary')}}</span>
                </h3>
            </div>

            <div class="col-6 text-right">
                <span class="badge badge-md badge-success">{{ count((Session::get('cart') ?? [])) }} {{__('Items')}}</span>
            </div>
        </div>
    </div>

    <div class="card-body">
        @if (\App\Addon::where('unique_identifier', 'club_point')->first() != null && \App\Addon::where('unique_identifier', 'club_point')->first()->activated)
            @php
                $total_point = 0;
            @endphp
            @foreach ((Session::get('cart') ?? []) as $key => $cartItem)
                @php
                    $product = \App\Product::find($cartItem['id']);
                    $total_point += $product->earn_point*$cartItem['quantity'];
                @endphp
            @endforeach
            <div class="club-point mb-3 bg-soft-base-1 border-light-base-1 border">
                {{ __("Total Club point") }}:
                <span class="strong-700 float-right">{{ $total_point }}</span>
            </div>
        @endif
        <table class="table-cart table-cart-review">
            <thead>
                <tr>
                    <th class="product-name">{{__('Product')}}</th>
                    <th class="product-total text-right">{{__('Total')}}</th>
                </tr>
            </thead>
            <tbody>
                @php
                    $subtotal = 0;
                    $tax = 0;
                    $shipping = 0;
                    if ($cartShippingType == 'flat_rate') {
                        $shipping = $cartFlatRateShippingCost;
                    }
                    $admin_products = array();
                    $seller_products = array();
                @endphp
                @foreach ((Session::get('cart') ?? []) as $key => $cartItem)
                    @php
                        $product = \App\Product::find($cartItem['id']);
                        if($product->added_by == 'admin'){
                            array_push($admin_products, $cartItem['id']);
                        }
                        else{
                            $product_ids = array();
                            if(array_key_exists($product->user_id, $seller_products)){
                                $product_ids = $seller_products[$product->user_id];
                            }
                            array_push($product_ids, $cartItem['id']);
                            $seller_products[$product->user_id] = $product_ids;
                        }
                        $subtotal += $cartItem['price']*$cartItem['quantity'];
                        $tax += $cartItem['tax']*$cartItem['quantity'];
                        if ($cartShippingType == 'product_wise_shipping') {
                            $shipping += $cartItem['shipping'];
                        }
                        $product_name_with_choice = $product->name;
                        if ($cartItem['variant'] != null) {
                            $product_name_with_choice = $product->name.' - '.$cartItem['variant'];
                        }
                    @endphp
                    <tr class="cart_item">
                        <td class="product-name">
                            <span class="yekan">{{ $product_name_with_choice }}</span>
                        </td>
                        <td class="product-total text-left">
                            <span class="pr-4">{{ single_price($cartItem['price']*$cartItem['quantity']) }}</span>
                        </td>
                    </tr>
                    <tr class="cart_item u-border-bottom-1px-dashed-f1f1f1">
                        <td>
                            تعداد 
                        </td>
                        <td class="product-total text-right">
                            <strong class="product-quantity"> {{ $cartItem['quantity'] }}</strong>
                        </td>
                    </tr>
                @endforeach
                @php
                    if ($cartShippingType == 'seller_wise_shipping') {
                        if(!empty($admin_products)){
                            $shipping = $cartAdminShippingCost;
                        }
                        if(!empty($seller_products)){
                            foreach ($seller_products as $key => $seller_product) {
                                $shipping += \App\Shop::where('user_id', $key)->first()->shipping_cost;
                            }
                        }
                    }
                @endphp
            </tbody>
        </table>

        <table class="table-cart table-cart-review">

            <tfoot>
                <tr class="cart-subtotal">
                    <th>{{__('Subtotal')}}</th>
                    <td class="text-right">
                        <span class="strong-600">{{ single_price($subtotal) }}</span>
                    </td>
                </tr>

                <tr class="cart-shipping">
                    <th>{{__('Tax')}}</th>
                    <td class="text-right">
                        <span class="text-italic">{{ single_price($tax) }}</span>
                    </td>
                </tr>

                <tr class="cart-shipping">
                    <th>{{__('Total Shipping')}}</th>
                    <td class="text-right">
                        <span class="text-italic">{{ single_price($shipping) }}</span>
                    </td>
                </tr>

                @if (Session::has('coupon_discount'))
                    <tr class="cart-shipping">
                        <th>{{__('Coupon Discount')}}</th>
                        <td class="text-right">
                            <span class="text-italic">{{ single_price(Session::get('coupon_discount')) }}</span>
                        </td>
                    </tr>
                @endif

                @php
                    $total = $subtotal+$tax+$shipping;
                    if(Session::has('coupon_discount')){
                        $total -= Session::get('coupon_discount');
                    }
                @endphp

                @if (isset($packagingFee, $tipaxShippingFee))
                    <tr class="cart-shipping">
                        <th>هزینه بسته‌بندی</th>
                        <td class="text-right">
                            <span id="cart-summary-packaging-fee" data-unit-fee="{{ $packagingFee }}">0</span>
                        </td>
                    </tr>
                    <tr class="cart-shipping">
                        <th>هزینه تیپاکس</th>
                        <td class="text-right">
                            <span id="cart-summary-tipax-fee" data-unit-fee="{{ $tipaxShippingFee }}">0</span>
                        </td>
                    </tr>
                @endif

                <tr class="cart-total">
                    <th><span class="strong-600">{{__('Total')}}</span></th>
                    <td class="text-right">
                        <strong>
                            <span
                                @if (isset($packagingFee, $tipaxShippingFee))
                                    id="cart-summary-total"
                                    data-base-total="{{ $total }}"
                                    data-conversion-rate="{{ convert_price(1) }}"
                                    data-decimals="{{ \App\BusinessSetting::where('type', 'no_of_decimals')->value('value') }}"
                                    data-symbol="{{ currency_symbol() }}"
                                    data-symbol-format="{{ \App\BusinessSetting::where('type', 'symbol_format')->value('value') }}"
                                @endif
                            >{{ single_price($total) }}</span>
                        </strong>
                    </td>
                </tr>
            </tfoot>
        </table>

        @if (Auth::check() && $cartCouponSystemEnabled)
            @if (Session::has('coupon_discount'))
                <div class="mt-3">
                    <form class="form-inline" action="{{ route('checkout.remove_coupon_code') }}" method="POST" enctype="multipart/form-data">
                        @csrf
                        <div class="form-group flex-grow-1">
                            <div class="form-control bg-gray w-100">{{ \App\Coupon::find(Session::get('coupon_id'))->code }}</div>
                        </div>
                        <button type="submit" class="btn btn-base-1">{{__('Change Coupon')}}</button>
                    </form>
                </div>
            @else
                <div class="mt-3">
                    <form class="form-inline" action="{{ route('checkout.apply_coupon_code') }}" method="POST" enctype="multipart/form-data">
                        @csrf
                        <div class="form-group flex-grow-1">
                            <input type="text" class="form-control w-100" name="code" placeholder="{{__('Have coupon code? Enter here')}}" required>
                        </div>
                        <button type="submit" class="btn btn-base-1">{{__('Apply')}}</button>
                    </form>
                </div>
            @endif
        @endif

    </div>
</div>
