<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Product;
use App\Seller;
use App\User;
use Illuminate\Support\Facades\DB;

class ReportController extends Controller
{
    public function out_of_stock_products(Request $request)
    {
        $validated = $request->validate([
            'search' => 'nullable|string|max:100',
        ]);

        $products = DB::table('products')
            ->leftJoin('product_stocks', function ($join) {
                $join->on('products.id', '=', 'product_stocks.product_id')
                    ->where('products.variant_product', 1);
            })
            ->leftJoin('categories', 'products.category_id', '=', 'categories.id')
            ->where('products.published', 1)
            ->where('products.digital', 0)
            ->where(function ($query) {
                $query->where(function ($query) {
                    $query->where('products.variant_product', 1)
                        ->where(function ($query) {
                            $query->where('product_stocks.qty', '<=', 0)
                                ->orWhereNull('product_stocks.id');
                        });
                })->orWhere(function ($query) {
                    $query->where('products.variant_product', 0)
                        ->where('products.current_stock', '<=', 0);
                });
            });

        if (!empty($validated['search'])) {
            $products->where('products.name', 'like', '%'.$validated['search'].'%');
        }

        $products = $products
            ->select([
                'products.id',
                'products.name',
                'products.slug',
                'products.thumbnail_img',
                'products.added_by',
                'products.variant_product',
                'products.current_stock',
                'categories.name as category_name',
                'product_stocks.variant',
                'product_stocks.qty as stock_qty',
            ])
            ->orderBy('products.name')
            ->orderBy('product_stocks.variant')
            ->paginate(25)
            ->appends($request->only('search'));

        return view('admin.reports.out_of_stock_products', compact('products'));
    }

    public function stock_report(Request $request)
    {
        if ($request->filled('category_id')) {
            $products = Product::with('stocks')
                ->where('category_id', $request->category_id)
                ->get();
        }
        else {
            $products = Product::with('stocks')->get();
        }

        return view('admin.reports.stock_report', compact('products'));
    }

    public function in_house_sale_report(Request $request)
    {
        if($request->has('category_id')){
            $products = Product::where('category_id', $request->category_id)->orderBy('num_of_sale', 'desc')->get();
        }
        else{
            $products = Product::orderBy('num_of_sale', 'desc')->get();
        }
        return view('admin.reports.in_house_sale_report', compact('products'));
    }

    public function seller_report(Request $request)
    {
        if($request->has('verification_status')){
            $sellers = Seller::where('verification_status', $request->verification_status)->get();
        }
        else{
            $sellers = Seller::all();
        }
        return view('admin.reports.seller_report', compact('sellers'));
    }

    public function seller_sale_report(Request $request)
    {
        if($request->has('verification_status')){
            $sellers = Seller::where('verification_status', $request->verification_status)->get();
        }
        else{
            $sellers = Seller::all();
        }
        return view('admin.reports.seller_sale_report', compact('sellers'));
    }

    public function wish_report(Request $request)
    {
        if($request->has('category_id')){
            $products = Product::where('category_id', $request->category_id)->get();
        }
        else{
            $products = Product::all();
        }
        return view('admin.reports.wish_report', compact('products'));
    }
}
