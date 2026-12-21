@extends('layouts.app')

@section('content')
    <div class="panel">
        <div class="panel-heading">
            <h3 class="panel-title">تغییر درصدی قیمت محصولات</h3>
        </div>
        <div class="panel-body">
            <div class="alert alert-warning">
                این عملیات قیمت پایهٔ همهٔ محصولات فروشگاه و قیمت تمام تنوع‌ها را به‌صورت دائمی تغییر می‌دهد؛
                محصولات فروشندگان نیز شامل می‌شوند. درصد تخفیف محصولات و پیشنهادهای شگفت‌انگیز تغییر نمی‌کند.
                عملیات برگشت خودکار ندارد.
            </div>

            <p>
                محصولات قابل تغییر: <strong>{{ number_format($productCount) }}</strong>
                <span class="mx-2">|</span>
                قیمت تنوع‌ها: <strong>{{ number_format($variantCount) }}</strong>
            </p>

            <form method="POST" action="{{ route('products.price_adjustment.update') }}"
                onsubmit="return confirm('این تغییر قیمت دائمی است و همه محصولات و تنوع‌ها را شامل می‌شود. ادامه می‌دهید؟');">
                @csrf
                <div class="form-group">
                    <label for="direction">نوع تغییر</label>
                    <select class="form-control" id="direction" name="direction" required>
                        <option value="increase" {{ old('direction') === 'increase' ? 'selected' : '' }}>افزایش قیمت</option>
                        <option value="decrease" {{ old('direction') === 'decrease' ? 'selected' : '' }}>کاهش قیمت</option>
                    </select>
                </div>
                <div class="form-group">
                    <label for="percentage">درصد تغییر</label>
                    <div class="input-group">
                        <input class="form-control" id="percentage" name="percentage" type="number"
                            min="0.01" max="1000" step="0.01" value="{{ old('percentage') }}" required>
                        <span class="input-group-addon">٪</span>
                    </div>
                    <small class="text-muted">درصد افزایش حداکثر ۱۰۰۰ و درصد کاهش حداکثر ۱۰۰ است.</small>
                </div>
                <button class="btn btn-warning" type="submit">اعمال تغییر قیمت</button>
            </form>
        </div>
    </div>
@endsection
