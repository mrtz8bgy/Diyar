@extends('frontend.layouts.app')

@push('styles')
    <style>
        .checkout-payment-page .checkout-payment-method {
            min-width: 0;
        }

        .checkout-payment-page .checkout-payment-options > .row {
            flex-wrap: wrap !important;
        }

        .checkout-payment-page .checkout-payment-method > p {
            margin-bottom: 0;
            font-weight: 600;
        }

        .checkout-payment-page .checkout-payment-method label.payment_option {
            display: block;
            margin-bottom: 12px !important;
        }

        .checkout-payment-page .checkout-payment-method label.payment_option span {
            display: flex;
            min-height: 76px;
            align-items: center;
            justify-content: center;
            padding: 10px;
            border: 1px solid rgba(0, 0, 0, .1);
            border-radius: 12px;
            background: #fff;
        }

        .checkout-payment-page .checkout-payment-method label.payment_option span img {
            max-width: 100%;
            max-height: 54px;
            object-fit: contain;
        }

        .checkout-payment-page .checkout-payment-method label.payment_option input:checked + span {
            border-color: #b8892a;
            box-shadow: 0 0 0 2px rgba(184, 137, 42, .16);
        }

        .checkout-payment-page .checkout-payment-method pre {
            overflow-wrap: anywhere;
            white-space: pre-wrap;
            text-align: right;
            font-family: inherit;
            line-height: 1.9;
        }

        @media (max-width: 767.98px) {
            .checkout-payment-page .row.cols-xs-space {
                flex-wrap: wrap !important;
            }

            .checkout-payment-page .row.cols-xs-space > .col-lg-8,
            .checkout-payment-page .row.cols-xs-space > .col-lg-4 {
                flex: 0 0 100% !important;
                width: 100% !important;
                max-width: 100% !important;
            }

            .checkout-payment-page .row.cols-xs-space > .col-lg-8 {
                margin-bottom: 16px !important;
            }

            .checkout-payment-page #checkout-form {
                width: 100%;
                min-width: 0;
            }

            .checkout-payment-page .checkout-steps {
                display: flex;
                flex-wrap: nowrap;
                margin-right: -8px;
                margin-left: -8px;
            }

            .checkout-payment-page .checkout-steps > .col {
                min-width: 0;
                padding-right: 4px;
                padding-left: 4px;
            }

            .checkout-payment-page .checkout-steps .block-content {
                display: block !important;
            }

            .checkout-payment-page .checkout-steps .heading {
                font-size: 10px;
                line-height: 1.4;
                white-space: normal;
            }

            .checkout-payment-page .checkout-steps .block-icon i {
                font-size: 22px;
            }

            .checkout-payment-page .checkout-payment-options > .row {
                display: flex;
                row-gap: 14px;
            }

            .checkout-payment-page .checkout-payment-method {
                flex: 0 0 100%;
                max-width: 100%;
            }

            .checkout-payment-page .checkout-actions {
                display: flex;
                flex-wrap: wrap !important;
                gap: 12px;
                padding-top: 16px;
            }

            .checkout-payment-page .checkout-actions > .col-6 {
                flex: 0 0 100%;
                max-width: 100%;
                text-align: center !important;
            }

            .checkout-payment-page .checkout-actions .btn {
                display: block;
                width: 100%;
                white-space: normal;
            }

            .checkout-payment-page .sticky-top {
                position: static;
            }
        }
    </style>
@endpush

@section('content')

    <div id="page-content" class="checkout-payment-page">
        <section class="slice-xs sct-color-2 border-bottom">
            <div class="container container-sm">
                <div class="row cols-delimited justify-content-center checkout-steps">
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
                        <div class="icon-block icon-block--style-1-v5 text-center ">
                            <div class="block-icon mb-0 c-gray-light">
                                <i class="la la-truck"></i>
                            </div>
                            <div class="block-content d-none d-md-block">
                                <h3 class="heading heading-sm strong-300 c-gray-light text-capitalize">3. {{__('Delivery info')}}</h3>
                            </div>
                        </div>
                    </div>

                    <div class="col">
                        <div class="icon-block icon-block--style-1-v5 text-center active">
                            <div class="block-icon mb-0">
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
        <section class="py-3 gry-bg">
            <div class="container">
                <div class="row cols-xs-space cols-sm-space cols-md-space">
                    <div class="col-lg-8">
                        <form action="{{ route('payment.checkout') }}" class="form-default" data-toggle="validator" role="form" method="POST" id="checkout-form">
                            @csrf
                            <div class="card">
                                <div class="card-title px-4 py-3">
                                    <h3 class="heading heading-5 strong-500">
                                        بررسی مبلغ سفارش
                                    </h3>
                                </div>
                                <div class="card-body text-center">
                                    <div class="text-right mb-4">
                                        <h4 class="mb-3">نحوه ارسال</h4>
                                        <label class="d-flex align-items-center justify-content-between border rounded p-3 mb-2">
                                            <span>
                                                <input type="checkbox" name="include_packaging" value="1"
                                                    {{ old('include_packaging') == '1' ? 'checked' : '' }}>
                                               ارسال با پست(هزینه بسته بندی)
                                            </span>
                                            <strong>{{ single_price($packagingFee) }}</strong>
                                        </label>
                                        <label class="d-flex align-items-center justify-content-between border rounded p-3 mb-2">
                                            <span>
                                                <input type="checkbox" name="include_tipax" value="1"
                                                    {{ old('include_tipax') == '1' ? 'checked' : '' }}>
                                               ارسال با تیپاکس (پسکرایه)
                                            </span>
                                            <strong>{{ single_price($tipaxShippingFee) }}</strong>
                                        </label>
                                        <small class="text-muted">با انتخاب هر مورد، هزینه آن به مبلغ سفارش اضافه می‌شود.</small>
                                    </div>
                                    <div class="row">
                                        <div class="col-12 checkout-payment-options">
                                            <div class="row">
                                                
                                                @if(\App\BusinessSetting::where('type', 'cash_payment')->first()->value == 1)
                                                    @php
                                                        $digital = 0;
                                                        // ── رفع باگ ───────────────────────────
                                                        // نبودِ سبد در نشست، این foreach را به
                                                        // «Invalid argument supplied for foreach()»
                                                        // و پاسخ ۵۰۰ می‌کشاند → پیش‌فرض [].
                                                        foreach((Session::get('cart') ?? []) as $cartItem){
                                                            if(isset($cartItem['digital']) && $cartItem['digital'] == 1){
                                                                $digital = 1;
                                                            }
                                                        }
                                                    @endphp
                                                    @if($digital != 1)
                                                        <div class="col-6 checkout-payment-method">
                                                            <label class="payment_option mb-4" data-toggle="tooltip">
                                                                <input type="radio" name="payment_option" value="cash_on_delivery"
                                                                    {{ old('payment_option') === 'cash_on_delivery' ? 'checked' : '' }} required>
                                                                <span>
                                                                    <img loading="lazy"  src="{{ asset('frontend/images/icons/cards/cod.png')}}" class="img-fluid">
                                                                </span>
                                                            </label>
                                                            <pre> پرداخت کارت به کارت  </pre>
                                                            <pre>شماره کارت:5047061074397718
​به نام: حمید رضاتات
​بانک: شهر
(٠۹۳۶۵۹۲۷۴۸۲) </pre>
                                            
                                                        </div>
                                                        <!-- <div class="col-6">
                                                            <label class="payment_option mb-4" data-toggle="tooltip">
                                                                <input type="radio" id="" name="payment_option" value="zarinpal">
                                                                <span>
                                                                    <img loading="lazy"  src="{{ asset('frontend/images/icons/cards/zarinpal.jpg')}}" class="img-fluid">
                                                                </span>
                                                            </label>
                                                            <p>پرداخت اینترنتی</p>
                                                        </div> -->
                                                    @endif
                                                @endif
                                                @if(\App\BusinessSetting::where('type', 'sadad_payment')->value('value') == 1)
                                                    <div class="col-6 checkout-payment-method">
                                                        <label class="payment_option mb-4" data-toggle="tooltip" title="پرداخت آنلاین از طریق بانک ملی">
                                                            <input type="radio" name="payment_option" value="sadad"
                                                                {{ old('payment_option') === 'sadad' ? 'checked' : '' }} required>
                                                            <span>
                                                                <img loading="lazy" src="{{ asset('frontend/images/icons/cards/payment_sticker.png') }}" class="img-fluid" alt="بانک ملی">
                                                            </span>
                                                        </label>
                                                        <p>بانک ملی (سداد)</p>
                                                    </div>
                                                @endif
                                                @if(\App\BusinessSetting::where('type', 'mellat_payment')->value('value') == 1)
                                                    <div class="col-6 checkout-payment-method">
                                                        <label class="payment_option mb-4" data-toggle="tooltip" title="پرداخت آنلاین از طریق بانک ملت">
                                                            <input type="radio" name="payment_option" value="mellat"
                                                                {{ old('payment_option') === 'mellat' ? 'checked' : '' }} required>
                                                            <span>
                                                                <img loading="lazy" src="{{ asset('frontend/images/icons/cards/payment_sticker.png') }}" class="img-fluid" alt="بانک ملت">
                                                            </span>
                                                        </label>
                                                        <p>بانک ملت</p>
                                                    </div>
                                                @endif
                                                @if (Auth::check())
                                                    @if (\App\Addon::where('unique_identifier', 'offline_payment')->first() != null && \App\Addon::where('unique_identifier', 'offline_payment')->first()->activated)
                                                        @foreach(\App\ManualPaymentMethod::all() as $method)
                                                          <div class="col-6 checkout-payment-method">
                                                              <label class="payment_option mb-4" data-toggle="tooltip" data-title="{{ $method->heading }}">
                                                                  <input type="radio" id="" name="payment_option" value="{{ $method->heading }}">
                                                                  <span>
                                                                      <img loading="lazy"  src="{{ asset($method->photo)}}" class="img-fluid">
                                                                  </span>
                                                              </label>
                                                          </div>
                                                        @endforeach
                                                    @endif
                                                @endif
                                            </div>
                                        </div>
                                    </div>
                                    @if (Auth::check() && \App\BusinessSetting::where('type', 'wallet_system')->first()->value == 1)
                                        <div class="or or--1 mt-2">
                                            <span>or</span>
                                        </div>
                                        <div class="row">
                                            <div class="col-xxl-6 col-lg-8 col-md-10 mx-auto">
                                                <div class="text-center bg-gray py-4">
                                                    <i class="fa"></i>
                                                    <div class="h5 mb-4">Your wallet balance : <strong>{{ single_price(Auth::user()->balance) }}</strong></div>
                                                    @if(Auth::user()->balance < $total)
                                                        <button type="button" class="btn btn-base-2" disabled>Insufficient balance</button>
                                                    @else
                                                        <button  type="button" onclick="use_wallet()" class="btn btn-base-1">Pay with wallet</button>
                                                    @endif
                                                </div>
                                            </div>
                                        </div>
                                    @endif
                                </div>
                            </div>

                            <div class="row align-items-center pt-4 checkout-actions">
                                <div class="col-6">
                                    <a href="{{ route('home') }}" class="link link--style-3">
                                        <i class="ion-android-arrow-back"></i>
                                        {{__('Return to shop')}}
                                    </a>
                                </div>
                                <div class="col-6 text-right">
                                    <button type="submit" class="btn btn-styled btn-base-1">ثبت سفارش و ادامه به پرداخت</button>
                                </div>
                            </div>
                        </form>
                    </div>

                    <div class="col-lg-4 ml-lg-auto">
                        @include('frontend.partials.cart_summary')
                    </div>
                </div>
            </div>
        </section>
    </div>
@endsection

@section('script')
    <script>
        document.addEventListener('DOMContentLoaded', function () {
            var totalElement = document.getElementById('cart-summary-total');
            var packagingElement = document.getElementById('cart-summary-packaging-fee');
            var tipaxElement = document.getElementById('cart-summary-tipax-fee');
            if (!totalElement || !packagingElement || !tipaxElement) {
                return;
            }

            var rate = parseFloat(totalElement.getAttribute('data-conversion-rate')) || 1;
            var decimals = parseInt(totalElement.getAttribute('data-decimals'), 10) || 0;
            var symbol = totalElement.getAttribute('data-symbol') || '';
            var symbolFirst = totalElement.getAttribute('data-symbol-format') === '1';

            function formatPrice(amount) {
                var formatted = (amount * rate).toLocaleString('en-US', {
                    minimumFractionDigits: decimals,
                    maximumFractionDigits: decimals
                });
                return symbolFirst ? symbol + formatted : formatted + symbol;
            }

            function updateOrderTotal() {
                var packagingCheckbox = document.querySelector('input[name="include_packaging"]');
                var tipaxCheckbox = document.querySelector('input[name="include_tipax"]');
                var packagingFee = parseFloat(packagingElement.getAttribute('data-unit-fee')) || 0;
                var tipaxFee = parseFloat(tipaxElement.getAttribute('data-unit-fee')) || 0;
                var total = parseFloat(totalElement.getAttribute('data-base-total')) || 0;

                if (packagingCheckbox && packagingCheckbox.checked) {
                    total += packagingFee;
                    packagingElement.textContent = formatPrice(packagingFee);
                } else {
                    packagingElement.textContent = formatPrice(0);
                }

                if (tipaxCheckbox && tipaxCheckbox.checked) {
                    total += tipaxFee;
                    tipaxElement.textContent = formatPrice(tipaxFee);
                } else {
                    tipaxElement.textContent = formatPrice(0);
                }

                totalElement.textContent = formatPrice(total);
            }

            document.querySelectorAll('input[name="include_packaging"], input[name="include_tipax"]').forEach(function (checkbox) {
                checkbox.addEventListener('change', updateOrderTotal);
            });

            updateOrderTotal();
        });
    </script>
@endsection
