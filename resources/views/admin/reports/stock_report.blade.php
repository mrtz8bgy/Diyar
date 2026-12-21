@extends('layouts.app')

@section('content')

    <div class="pad-all text-center">
        <form class="" action="{{ route('stock_report.index') }}" method="GET">
            <div class="box-inline mar-btm pad-rgt">
                 فیلتر بر اساس دسته‌بندی:
                 <div class="select">
                     <select id="demo-ease" class="demo-select2" name="category_id">
                         <option value="" {{ request()->filled('category_id') ? '' : 'selected' }}>همه دسته‌بندی‌ها</option>
                         @foreach (\App\Category::all() as $key => $category)
                             <option value="{{ $category->id }}" {{ (string) request('category_id') === (string) $category->id ? 'selected' : '' }}>
                                 {{ __($category->name) }}
                             </option>
                         @endforeach
                     </select>
                 </div>
            </div>
            <button class="btn btn-default" type="submit">فیلتر</button>
            <a href="{{ route('stock_report.index') }}" class="btn btn-default">نمایش همه</a>
            <a href="{{ route('products.out_of_stock') }}" class="btn btn-warning">مشاهده اقلام ناموجود</a>
        </form>
    </div>


    <div class="col-md-offset-2 col-md-8">
        <div class="panel">
            <!--Panel heading-->
            <div class="panel-heading">
                <h3 class="panel-title">لیست محصولات انبار</h3>
            </div>

            <!--Panel body-->
            <div class="panel-body">
                <div class="table-responsive">
                    <table class="table table-striped mar-no demo-dt-basic">
                        <thead>
                            <tr>
                                <th>نام محصول</th>
                                <th>موجودی</th>
                            </tr>
                        </thead>
                        <tbody>
                            @forelse ($products as $key => $product)
                                @php
                                    $qty = 0;
                                    if ($product->variant_product) {
                                        foreach ($product->stocks as $key => $stock) {
                                            $qty += $stock->qty;
                                        }
                                    }
                                    else {
                                        $qty = $product->current_stock;
                                    }
                                @endphp
                                <tr>
                                    <td class="yekan">{{ __($product->name) }}</td>
                                    <td>{{ $qty }}</td>
                                </tr>
                            @empty
                                <tr>
                                    <td class="text-center">
                                        محصولی در این دسته‌بندی ثبت نشده است.
                                        <a href="{{ route('products.out_of_stock') }}">فهرست اقلام ناموجود را ببینید</a>
                                        یا دسته‌بندی دیگری انتخاب کنید.
                                    </td>
                                    <td></td>
                                </tr>
                            @endforelse
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>

@endsection
