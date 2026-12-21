@extends('frontend.layouts.app')

@section('content')

    <div id="page-content">
        <section class="slice-xs sct-color-2 border-bottom kp-cart-steps">
            <div class="container container-sm">
                <div class="row cols-delimited justify-content-center">
                    <div class="col">
                        <div class="icon-block icon-block--style-1-v5 text-center ">
                            <div class="block-icon c-gray-light mb-0">
                                <i class="la la-shopping-cart"></i>
                            </div>
                            <div class="block-content d-none d-md-block">
                                <h3 class="heading heading-sm strong-300 c-gray-light text-capitalize">1. {{__('My Cart')}}</h3>
                            </div>
                        </div>
                    </div>

                    <div class="col">
                        <div class="icon-block icon-block--style-1-v5 text-center ">
                            <div class="block-icon mb-0 c-gray-light">
                                <i class="la la-map-o"></i>
                            </div>
                            <div class="block-content d-none d-md-block">
                                <h3 class="heading heading-sm strong-300 c-gray-light text-capitalize">2. {{__('Shipping info')}}</h3>
                            </div>
                        </div>
                    </div>

                    <div class="col">
                        <div class="icon-block icon-block--style-1-v5 text-center active" aria-current="step">
                            <div class="block-icon mb-0">
                                <i class="la la-truck"></i>
                            </div>
                            <div class="block-content d-none d-md-block">
                                <h3 class="heading heading-sm strong-300 c-gray-light text-capitalize">3. {{__('Delivery info')}}</h3>
                            </div>
                        </div>
                    </div>

                    <div class="col">
                        <div class="icon-block icon-block--style-1-v5 text-center">
                            <div class="block-icon c-gray-light mb-0">
                                <i class="la la-credit-card"></i>
                            </div>
                            <div class="block-content d-none d-md-block">
                                <h3 class="heading heading-sm strong-300 c-gray-light text-capitalize">4. {{__('Payment')}}</h3>
                            </div>
                        </div>
                    </div>

                    <div class="col">
                        <div class="icon-block icon-block--style-1-v5 text-center">
                            <div class="block-icon c-gray-light mb-0">
                                <i class="la la-check-circle"></i>
                            </div>
                            <div class="block-content d-none d-md-block">
                                <h3 class="heading heading-sm strong-300 c-gray-light text-capitalize">5. {{__('Confirmation')}}</h3>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <section class="py-4 gry-bg kp-delivery-page">
            <div class="container kp-delivery-container">
                <div class="row cols-xs-space cols-sm-space cols-md-space">
                    <div class="col-lg-8">
                        <form class="form-default kp-delivery-form" data-toggle="validator" action="{{ route('checkout.store_delivery_info') }}" role="form" method="POST">
                            @csrf
                            @php
                                $admin_products = array();
                                $seller_products = array();
                                $pickupPointEnabled = (int) \App\BusinessSetting::where('type', 'pickup_point')->value('value') === 1;
                                // ── رفع باگ ─────────────────────────────────────
                                // ۱) نبودِ سبد در نشست باعث «Invalid argument supplied
                                //    for foreach()» و پاسخ ۵۰۰ می‌شد → پیش‌فرض [].
                                // ۲) اگر محصولی از سبد حذف شده باشد find() تهی می‌دهد و
                                //    دسترسی به ->added_by خطا می‌دهد → بررسی null-safe.
                                foreach ((Session::get('cart') ?? []) as $key => $cartItem){
                                    $cartProduct = \App\Product::find(isset($cartItem['id']) ? $cartItem['id'] : null);

                                    if ($cartProduct === null) {
                                        continue;
                                    }

                                    if($cartProduct->added_by == 'admin'){
                                        array_push($admin_products, $cartItem['id']);
                                    }
                                    else{
                                        $product_ids = array();
                                        if(array_key_exists($cartProduct->user_id, $seller_products)){
                                            $product_ids = $seller_products[$cartProduct->user_id];
                                        }
                                        array_push($product_ids, $cartItem['id']);
                                        $seller_products[$cartProduct->user_id] = $product_ids;
                                    }
                                }
                            @endphp

                            @if (!empty($admin_products))
                            <div class="card mb-3 kp-delivery-card">
                                <div class="card-header bg-white py-3 kp-delivery-card__header">
                                    <h5 class="heading-6 mb-0 kp-delivery-card__title"><i class="la la-store" aria-hidden="true"></i> محصولات {{ \App\GeneralSetting::first()->site_name }}</h5>
                                </div>
                                <div class="card-body kp-delivery-card__body">
                                    <div class="row align-items-center kp-delivery-card__content">
                                        <div class="col-md-6 kp-delivery-products">
                                            <table class="table-cart kp-delivery-products__table">
                                                <tbody>
                                                    @foreach ($admin_products as $key => $id)
                                                    <tr class="cart-item">
                                                        <td class="product-image kp-delivery-product__image" width="25%">
                                                            <a href="{{ route('product', \App\Product::find($id)->slug) }}" target="_blank">
                                                                <img loading="lazy"  src="{{ asset(\App\Product::find($id)->thumbnail_img) }}">
                                                            </a>
                                                        </td>
                                                        <td class="product-name yekan strong-600 kp-delivery-product__name">
                                                            <a href="{{ route('product', \App\Product::find($id)->slug) }}" target="_blank" class="d-block c-base-2">
                                                                {{ \App\Product::find($id)->name }}
                                                            </a>
                                                        </td>
                                                    </tr>
                                                    @endforeach
                                                </tbody>
                                            </table>
                                        </div>
                                        <div class="col-md-6 kp-delivery-methods">
                                            <div class="row kp-shipping-methods">
                                                <div class="col-12">
                                                    <label class="kp-shipping-choice is-selected">
                                                        <input type="radio" name="shipping_type_admin" value="home_delivery" checked class="kp-shipping-choice__input" onchange="show_pickup_point(this)" data-target=".pickup_point_id_admin">
                                                        <span class="kp-shipping-choice__content">
                                                            <span class="kp-shipping-choice__icon"><i class="la la-truck" aria-hidden="true"></i></span>
                                                            <span class="kp-shipping-choice__text">
                                                                <strong>{{ __('Home Delivery') }}</strong>
                                                                <small>ارسال به نشانی ثبت‌شده</small>
                                                            </span>
                                                            <span class="kp-shipping-choice__indicator" aria-hidden="true"></span>
                                                        </span>
                                                    </label>
                                                </div>
                                                @if ($pickupPointEnabled)
                                                    <div class="col-12">
                                                        <label class="kp-shipping-choice">
                                                            <input type="radio" name="shipping_type_admin" value="pickup_point" class="kp-shipping-choice__input" onchange="show_pickup_point(this)" data-target=".pickup_point_id_admin">
                                                            <span class="kp-shipping-choice__content">
                                                                <span class="kp-shipping-choice__icon"><i class="la la-map-marker" aria-hidden="true"></i></span>
                                                                <span class="kp-shipping-choice__text">
                                                                    <strong>{{ __('دریافت حضوری') }}</strong>
                                                                    <small>تحویل سفارش از محل منتخب</small>
                                                                </span>
                                                                <span class="kp-shipping-choice__indicator" aria-hidden="true"></span>
                                                            </span>
                                                        </label>
                                                    </div>
                                                @endif
                                            </div>

                                            @if ($pickupPointEnabled)
                                                <div class="mt-3 pickup_point_id_admin d-none kp-pickup-field">
                                                    <select class="pickup-select form-control-lg w-100 kp-pickup-select" name="pickup_point_id_admin" data-placeholder="Select a pickup point">
                                                            <option>{{__('Select your nearest pickup point')}}</option>
                                                        @foreach (\App\PickupPoint::where('pick_up_status',1)->get() as $key => $pick_up_point)
                                                            <option value="{{ $pick_up_point->id }}" data-address="{{ $pick_up_point->address }}" data-phone="{{ $pick_up_point->phone }}">
                                                                {{ $pick_up_point->name }}
                                                            </option>
                                                        @endforeach
                                                    </select>
                                                </div>
                                            @endif

                                        </div>
                                    </div>
                                </div>
                            </div>
                            @endif
                            @if (!empty($seller_products))
                                @foreach ($seller_products as $key => $seller_product)
                                    <div class="card mb-3 kp-delivery-card">
                                        <div class="card-header bg-white py-3 kp-delivery-card__header">
                                            <h5 class="heading-6 mb-0 kp-delivery-card__title"><i class="la la-store" aria-hidden="true"></i> محصولات {{ \App\Shop::where('user_id', $key)->first()->name }}</h5>
                                        </div>
                                        <div class="card-body kp-delivery-card__body">
                                            <div class="row align-items-center kp-delivery-card__content">
                                                <div class="col-md-6 kp-delivery-products">
                                                    <table class="table-cart kp-delivery-products__table">
                                                        <tbody>
                                                            @foreach ($seller_product as $id)
                                                            <tr class="cart-item">
                                                                <td class="product-image kp-delivery-product__image" width="25%">
                                                                    <a href="{{ route('product', \App\Product::find($id)->slug) }}" target="_blank">
                                                                        <img loading="lazy"  src="{{ asset(\App\Product::find($id)->thumbnail_img) }}">
                                                                    </a>
                                                                </td>
                                                                <td class="product-name strong-600 kp-delivery-product__name">
                                                                    <a href="{{ route('product', \App\Product::find($id)->slug) }}" target="_blank" class="d-block c-base-2">
                                                                        {{ \App\Product::find($id)->name }}
                                                                    </a>
                                                                </td>
                                                            </tr>
                                                            @endforeach
                                                        </tbody>
                                                    </table>
                                                </div>
                                                <div class="col-md-6 kp-delivery-methods">
                                                    <div class="row kp-shipping-methods">
                                                        <div class="col-12">
                                                            <label class="kp-shipping-choice is-selected">
                                                                <input type="radio" name="shipping_type_{{ $key }}" value="home_delivery" checked class="kp-shipping-choice__input" onchange="show_pickup_point(this)" data-target=".pickup_point_id_{{ $key }}">
                                                                <span class="kp-shipping-choice__content">
                                                                    <span class="kp-shipping-choice__icon"><i class="la la-truck" aria-hidden="true"></i></span>
                                                                    <span class="kp-shipping-choice__text">
                                                                        <strong>{{ __('Home Delivery') }}</strong>
                                                                        <small>ارسال به نشانی ثبت‌شده</small>
                                                                    </span>
                                                                    <span class="kp-shipping-choice__indicator" aria-hidden="true"></span>
                                                                </span>
                                                            </label>
                                                        </div>
                                                        @if ($pickupPointEnabled)
                                                            @if (is_array(json_decode(\App\Shop::where('user_id', $key)->first()->pick_up_point_id)))
                                                                <div class="col-12">
                                                                    <label class="kp-shipping-choice">
                                                                        <input type="radio" name="shipping_type_{{ $key }}" value="pickup_point" class="kp-shipping-choice__input" onchange="show_pickup_point(this)" data-target=".pickup_point_id_{{ $key }}">
                                                                        <span class="kp-shipping-choice__content">
                                                                            <span class="kp-shipping-choice__icon"><i class="la la-map-marker" aria-hidden="true"></i></span>
                                                                            <span class="kp-shipping-choice__text">
                                                                                <strong>{{ __('دریافت حضوری') }}</strong>
                                                                                <small>تحویل سفارش از محل منتخب</small>
                                                                            </span>
                                                                            <span class="kp-shipping-choice__indicator" aria-hidden="true"></span>
                                                                        </span>
                                                                    </label>
                                                                </div>
                                                            @endif
                                                        @endif
                                                    </div>
                                                    
                                                    @if ($pickupPointEnabled)
                                                        @if (is_array(json_decode(\App\Shop::where('user_id', $key)->first()->pick_up_point_id)))
                                                            <div class="mt-3 pickup_point_id_{{ $key }} d-none kp-pickup-field">
                                                                <select class="pickup-select form-control-lg w-100 kp-pickup-select" name="pickup_point_id_{{ $key }}" data-placeholder="Select a pickup point">
                                                                    <option>{{__('Select your nearest pickup point')}}</option>
                                                                    @foreach (json_decode(\App\Shop::where('user_id', $key)->first()->pick_up_point_id) as $pick_up_point)
                                                                        @if (\App\PickupPoint::find($pick_up_point) != null)
                                                                            <option value="{{ \App\PickupPoint::find($pick_up_point)->id }}" data-address="{{ \App\PickupPoint::find($pick_up_point)->address }}" data-phone="{{ \App\PickupPoint::find($pick_up_point)->phone }}">
                                                                                {{ \App\PickupPoint::find($pick_up_point)->name }}
                                                                            </option>
                                                                        @endif
                                                                    @endforeach
                                                                </select>
                                                            </div>
                                                        @endif
                                                    @endif
                                                    
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                @endforeach
                            @endif
                            <div class="row align-items-center pt-4 kp-delivery-actions">
                                <div class="col-md-6">
                                    <a href="{{ route('home') }}" class="link link--style-3">
                                        <i class="ion-android-arrow-back"></i>
                                        {{__('Return to shop')}}
                                    </a>
                                </div>
                                <div class="col-md-6 text-right">
                                    <button type="submit" class="btn btn-styled btn-base-1">{{__('انتخاب شیوه پرداخت')}}</button>
                                </div>
                            </div>
                        </form>
                    </div>
                    <div class="col-lg-4 ml-lg-auto kp-delivery-summary">
                        @include('frontend.partials.cart_summary')
                    </div>
                </div>
            </div>
        </section>
    </div>

@endsection

@section('script')
    <script type="text/javascript">
        function display_option(key){

        }
        function show_pickup_point(el) {
        	var value = $(el).val();
        	var target = $(el).data('target');

            $(el).closest('.kp-shipping-methods').find('.kp-shipping-choice').removeClass('is-selected');
            $(el).closest('.kp-shipping-choice').addClass('is-selected');

        	if(value == 'home_delivery'){
                if(!$(target).hasClass('d-none')){
                    $(target).addClass('d-none');
                }
        	}else{
        		$(target).removeClass('d-none');
        	}
        }

    </script>
@endsection
