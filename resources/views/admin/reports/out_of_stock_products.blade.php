@extends('layouts.app')

@section('content')

<div class="panel">
    <div class="panel-heading bord-btm clearfix pad-all">
        <h3 class="panel-title pull-left">اقلام ناموجود</h3>
        <div class="pull-right">
            <form action="{{ route('products.out_of_stock') }}" method="GET" class="form-inline">
                <input type="text" name="search" class="form-control" value="{{ request('search') }}"
                    placeholder="جستجوی نام محصول" maxlength="100">
                <button type="submit" class="btn btn-primary">جستجو</button>
                @if(request('search'))
                    <a href="{{ route('products.out_of_stock') }}" class="btn btn-default">پاک کردن</a>
                @endif
            </form>
        </div>
    </div>

    <div class="panel-body">
        <p class="text-muted">
            محصولات فیزیکی منتشرشده و تنوع‌هایی که موجودی آن‌ها صفر یا کمتر است نمایش داده می‌شوند.
        </p>

        <div class="table-responsive">
            <table class="table table-striped table-bordered">
                <thead>
                    <tr>
                        <th>#</th>
                        <th>محصول</th>
                        <th>تنوع</th>
                        <th>موجودی</th>
                        <th>دسته‌بندی</th>
                        <th>تامین‌کننده</th>
                        <th>عملیات</th>
                    </tr>
                </thead>
                <tbody>
                    @forelse($products as $key => $product)
                        <tr>
                            <td>{{ ($products->currentPage() - 1) * $products->perPage() + $key + 1 }}</td>
                            <td>
                                <a href="{{ route('product', $product->slug) }}" target="_blank" rel="noopener">
                                    <img loading="lazy" class="img-xs" src="{{ asset($product->thumbnail_img) }}"
                                        alt="" style="margin-left: 8px;">
                                    {{ __($product->name) }}
                                </a>
                            </td>
                            <td>
                                @if($product->variant_product)
                                    {{ $product->variant ?: 'تنوع ثبت نشده' }}
                                @else
                                    —
                                @endif
                            </td>
                            <td>
                                @if($product->variant_product && $product->stock_qty === null)
                                    <span class="text-danger">ثبت نشده</span>
                                @else
                                    <span class="text-danger">{{ $product->variant_product ? $product->stock_qty : $product->current_stock }}</span>
                                @endif
                            </td>
                            <td>{{ $product->category_name ? __($product->category_name) : '—' }}</td>
                            <td>{{ $product->added_by == 'seller' ? 'فروشنده' : 'فروشگاه' }}</td>
                            <td>
                                @if($product->added_by == 'seller')
                                    <a class="btn btn-sm btn-info" href="{{ route('products.seller.edit', encrypt($product->id)) }}">ویرایش موجودی</a>
                                @else
                                    <a class="btn btn-sm btn-info" href="{{ route('products.admin.edit', encrypt($product->id)) }}">ویرایش موجودی</a>
                                @endif
                            </td>
                        </tr>
                    @empty
                        <tr>
                            <td colspan="7" class="text-center">
                                @if(request('search'))
                                    محصول ناموجودی با این عبارت پیدا نشد.
                                @else
                                    در حال حاضر محصول ناموجودی وجود ندارد.
                                @endif
                            </td>
                        </tr>
                    @endforelse
                </tbody>
            </table>
        </div>

        <div class="clearfix">
            <div class="pull-right">
                {{ $products->links() }}
            </div>
        </div>
    </div>
</div>

@endsection
