@extends('layouts.app')

@section('content')

@php
    $activationSettings = \App\BusinessSetting::whereIn('type', [
        'maintenance_mode',
        'vendor_system_activation',
        'wallet_system',
        'coupon_system',
        'pickup_point',
        'conversation_system',
        'guest_checkout_active',
        'category_wise_commission',
        'email_verification',
        'cash_payment',
        'facebook_login',
        'google_login',
        'twitter_login',
    ])->pluck('value', 'type');
@endphp

<h3 class="text-center">{{__('Maintenance Mode')}}</h3>
<div class="row">
    <div class="col-lg-4">
        <div class="panel">
            <div class="panel-heading">
                <h3 class="panel-title text-center">{{__('Maintenance Mode Activation')}}</h3>
            </div>
            <div class="panel-body text-center">
                <label class="switch">
                    <input type="checkbox" onchange="updateSettings(this, 'maintenance_mode')" {{ $activationSettings->get('maintenance_mode', 0) == 1 ? 'checked' : '' }}>
                    <span class="slider round"></span>
                </label>
            </div>
        </div>
    </div>
</div>

<h3 class="text-center">{{__('Business Related')}}</h3>
<div class="row">
    <div class="col-lg-4">
        <div class="panel">
            <div class="panel-heading">
                <h3 class="panel-title text-center">{{__('Vendor System Activation')}}</h3>
            </div>
            <div class="panel-body text-center">
                <label class="switch">
                    <input type="checkbox" onchange="updateSettings(this, 'vendor_system_activation')" {{ $activationSettings->get('vendor_system_activation', 0) == 1 ? 'checked' : '' }}>
                    <span class="slider round"></span>
                </label>
            </div>
        </div>
    </div>
    <div class="col-lg-4">
        <div class="panel">
            <div class="panel-heading">
                <h3 class="panel-title text-center">{{__('Wallet System Activation')}}</h3>
            </div>
            <div class="panel-body text-center">
                <label class="switch">
                    <input type="checkbox" onchange="updateSettings(this, 'wallet_system')" {{ $activationSettings->get('wallet_system', 0) == 1 ? 'checked' : '' }}>
                    <span class="slider round"></span>
                </label>
            </div>
        </div>
    </div>
    <div class="col-lg-4">
        <div class="panel">
            <div class="panel-heading">
                <h3 class="panel-title text-center">{{__('Coupon System Activation')}}</h3>
            </div>
            <div class="panel-body text-center">
                <label class="switch">
                    <input type="checkbox" onchange="updateSettings(this, 'coupon_system')" {{ $activationSettings->get('coupon_system', 0) == 1 ? 'checked' : '' }}>
                    <span class="slider round"></span>
                </label>
            </div>
        </div>
    </div>
</div>

<div class="row">
    <div class="col-lg-4">
        <div class="panel">
            <div class="panel-heading">
                <h3 class="panel-title text-center">{{__('Pickup Point Activation')}}</h3>
            </div>
            <div class="panel-body text-center">
                <label class="switch">
                    <input type="checkbox" onchange="updateSettings(this, 'pickup_point')" {{ $activationSettings->get('pickup_point', 0) == 1 ? 'checked' : '' }}>
                    <span class="slider round"></span>
                </label>
            </div>
        </div>
    </div>
    <div class="col-lg-4">
        <div class="panel">
            <div class="panel-heading">
                <h3 class="panel-title text-center">{{__('Conversation Activation')}}</h3>
            </div>
            <div class="panel-body text-center">
                <label class="switch">
                    <input type="checkbox" onchange="updateSettings(this, 'conversation_system')" {{ $activationSettings->get('conversation_system', 0) == 1 ? 'checked' : '' }}>
                    <span class="slider round"></span>
                </label>
            </div>
        </div>
    </div>
    <div class="col-lg-4">
        <div class="panel">
            <div class="panel-heading">
                <h3 class="panel-title text-center">{{__('فعال کردن خرید کاربر مهمان')}}</h3>
            </div>
            <div class="panel-body text-center">
                <label class="switch">
                    <input type="checkbox" onchange="updateSettings(this, 'guest_checkout_active')" {{ $activationSettings->get('guest_checkout_active', 0) == 1 ? 'checked' : '' }}>
                    <span class="slider round"></span>
                </label>
            </div>
        </div>
    </div>
</div>


<div class="row">
    <div class="col-lg-4">
        <div class="panel">
            <div class="panel-heading">
                <h3 class="panel-title text-center">{{__('Category-based Commission')}}</h3>
            </div>
            <div class="panel-body text-center">
                <label class="switch">
                    <input type="checkbox" onchange="updateSettings(this, 'category_wise_commission')" {{ $activationSettings->get('category_wise_commission', 0) == 1 ? 'checked' : '' }}>
                    <span class="slider round"></span>
                </label>
                <div class="alert u-color-004085-background-color-cce5ff-border-color-b8daf-294077">
                پس از فعال کردن این گزینه کمیسیون فروشنده غیرفعال می شود و شما باید برای هر گروه کمیسیون تعیین کنید در غیر اینصورت مدیر سایت هیچ کمیسیونی را دریافت نمی کند. <a href="{{ route('categories.index') }}">تعیین کمیسیون</a>
                </div>
            </div>
        </div>
    </div>
    <div class="col-lg-4">
        <div class="panel">
            <div class="panel-heading">
                <h3 class="panel-title text-center">{{__('Email Verification')}}</h3>
            </div>
            <div class="panel-body text-center">
                <label class="switch">
                    <input type="checkbox" onchange="updateSettings(this, 'email_verification')" {{ $activationSettings->get('email_verification', 0) == 1 ? 'checked' : '' }}>
                    <span class="slider round"></span>
                </label>
                <div class="alert u-color-004085-background-color-cce5ff-border-color-b8daf-294077">
                    برای فعال کردن این قسمت باید تنظیمات SMTP را انجام دهید <a href="{{ route('smtp_settings.index') }}">تنظیمات</a>
                </div>
            </div>
        </div>
    </div>
</div>

<h3 class="text-center">{{__('Payment Related')}}</h3>

<div class="row">
    <div class="col-lg-4">
        <div class="panel">
            <div class="panel-heading">
                <h3 class="panel-title text-center">{{__('Cash Payment Activation')}}</h3>
            </div>
            <div class="panel-body text-center">
                <div class="clearfix">
                    <img loading="lazy"  class="pull-left" src="{{ asset('frontend/images/icons/cards/cod.png') }}" height="30">
                    <label class="switch pull-right">
                        <input type="checkbox" onchange="updateSettings(this, 'cash_payment')" {{ $activationSettings->get('cash_payment', 0) == 1 ? 'checked' : '' }}>
                        <span class="slider round"></span>
                    </label>
                </div>
            </div>
        </div>
    </div>
</div>

<div class="row">
    <h3 class="text-center">{{__('Social Media Login')}}</h3>
    <div class="col-lg-4">
        <div class="panel">
            <div class="panel-heading">
                <h3 class="panel-title text-center">{{__('Facebook login')}}</h3>
            </div>
            <div class="panel-body text-center">
                <label class="switch">
                    <input type="checkbox" onchange="updateSettings(this, 'facebook_login')" {{ $activationSettings->get('facebook_login', 0) == 1 ? 'checked' : '' }}>
                    <span class="slider round"></span>
                </label>
                <div class="alert u-color-004085-background-color-cce5ff-border-color-b8daf-294077">
                برای فعال کردن این ویژگی ، باید Facebook Client را به درستی پیکربندی کنید. <a href="{{ route('social_login.index') }}">تنظیمات</a>
                </div>
            </div>
        </div>
    </div>
    <div class="col-lg-4">
        <div class="panel">
            <div class="panel-heading">
                <h3 class="panel-title text-center">{{__('Google login')}}</h3>
            </div>
            <div class="panel-body text-center">
                <label class="switch">
                    <input type="checkbox" onchange="updateSettings(this, 'google_login')" {{ $activationSettings->get('google_login', 0) == 1 ? 'checked' : '' }}>
                    <span class="slider round"></span>
                </label>
                <div class="alert u-color-004085-background-color-cce5ff-border-color-b8daf-294077">
                برای فعال کردن این ویژگی باید Google Client را به درستی پیکربندی کنید. <a href="{{ route('social_login.index') }}">تنظیمات</a>
                </div>
            </div>
        </div>
    </div>
    <div class="col-lg-4">
        <div class="panel">
            <div class="panel-heading">
                <h3 class="panel-title text-center">{{__('Twitter login')}}</h3>
            </div>
            <div class="panel-body text-center">
                <label class="switch">
                    <input type="checkbox" onchange="updateSettings(this, 'twitter_login')" {{ $activationSettings->get('twitter_login', 0) == 1 ? 'checked' : '' }}>
                    <span class="slider round"></span>
                </label>
                <div class="alert u-color-004085-background-color-cce5ff-border-color-b8daf-294077">
                برای فعال کردن این ویژگی ، باید Twitter Client را به درستی پیکربندی کنید. <a href="{{ route('social_login.index') }}">تنظیمات</a>
                </div>
            </div>
        </div>
    </div>
</div>

@endsection

@section('script')
    <script type="text/javascript">
        function updateSettings(el, type){
            if($(el).is(':checked')){
                var value = 1;
            }
            else{
                var value = 0;
            }
            $.post('{{ route('business_settings.update.activation') }}', {_token:'{{ csrf_token() }}', type:type, value:value}, function(data){
                if(data == '1'){
                    showAlert('success', 'تنظیمات با موفقیت بروزرسانی شد');
                }
                else{
                    showAlert('danger', 'مشکلی پیش آمده');
                }
            });
        }
    </script>
@endsection
