<?php

namespace App\Console\Commands;

use Illuminate\Console\Command;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Schema;
use Illuminate\Support\Str;

class SeedDiyarDemoData extends Command
{
    protected $signature = 'diyar:seed-demo';

    protected $description = 'Add sample bag-store data without overwriting existing records';

    public function handle()
    {
        if (!app()->environment('local', 'testing')) {
            $this->error('Demo data can only be seeded in local or testing environments.');

            return 1;
        }

        $requiredTables = [
            'users', 'currencies', 'business_settings', 'general_settings',
            'seo_settings', 'categories', 'sub_categories',
            'sub_sub_categories', 'brands', 'products', 'product_stocks',
            'colors', 'languages', 'countries',
        ];

        foreach ($requiredTables as $table) {
            if (!Schema::hasTable($table)) {
                $this->error('Required table is missing: ' . $table);

                return 1;
            }
        }

        DB::transaction(function () {
            $now = now();
            $currency = DB::table('currencies')->where('code', 'IRR')->first();

            if (!$currency) {
                $currencyId = DB::table('currencies')->insertGetId([
                    'name' => 'تومان',
                    'symbol' => 'تومان',
                    'exchange_rate' => 1,
                    'status' => 1,
                    'code' => 'IRR',
                    'created_at' => $now,
                    'updated_at' => $now,
                ]);
            } else {
                $currencyId = $currency->id;
            }

            $settings = [
                'system_default_currency' => $currencyId,
                'home_default_currency' => $currencyId,
                'symbol_format' => 0,
                'no_of_decimals' => 0,
                'vendor_system_activation' => 0,
                'cash_payment' => 0,
                'google_analytics' => 0,
                'facebook_pixel' => 0,
                'facebook_chat' => 0,
                'classified_product' => 0,
                'pickup_point' => 0,
                'conversation_system' => 0,
                'wallet_system' => 0,
                'digital_product_upload' => 0,
                'google_login' => 0,
                'facebook_login' => 0,
                'twitter_login' => 0,
                'pos_activation_for_seller' => 0,
            ];

            foreach ($settings as $type => $value) {
                if (!DB::table('business_settings')->where('type', $type)->exists()) {
                    DB::table('business_settings')->insert([
                        'type' => $type,
                        'value' => (string) $value,
                        'created_at' => $now,
                        'updated_at' => $now,
                    ]);
                }
            }

            if (!DB::table('general_settings')->exists()) {
                DB::table('general_settings')->insert([
                    'frontend_color' => 'default',
                    'logo' => 'frontend/images/logo/diyar-bag-mark.svg',
                    'favicon' => 'frontend/images/logo/diyar-bag-mark.svg',
                    'site_name' => 'گالری کیف دیار',
                    'description' => 'فروشگاه آزمایشی کیف زنانه، کیف پول، کوله‌پشتی و اکسسوری گالری کیف دیار.',
                    'created_at' => $now,
                    'updated_at' => $now,
                ]);
            }

            if (!DB::table('seo_settings')->exists()) {
                DB::table('seo_settings')->insert([
                    'meta_title' => 'گالری کیف دیار | کیف و اکسسوری',
                    'meta_description' => 'فروشگاه نمونهٔ گالری کیف دیار؛ کیف زنانه، کیف پول، کوله‌پشتی و اکسسوری.',
                    'meta_keywords' => 'گالری کیف دیار, کیف زنانه, کیف پول, کوله‌پشتی, اکسسوری کیف',
                    'og_title' => 'گالری کیف دیار',
                    'og_description' => 'فروشگاه نمونهٔ کیف و اکسسوری گالری کیف دیار.',
                    'twitter_title' => 'گالری کیف دیار',
                    'twitter_description' => 'فروشگاه نمونهٔ کیف و اکسسوری گالری کیف دیار.',
                    'keyword' => 'کیف زنانه, کیف پول, کوله‌پشتی, اکسسوری کیف',
                    'author' => 'گالری کیف دیار',
                    'description' => 'فروشگاه نمونهٔ گالری کیف دیار.',
                    'created_at' => $now,
                    'updated_at' => $now,
                ]);
            }

            if (!DB::table('languages')->where('code', 'fa')->exists()) {
                DB::table('languages')->insert([
                    'name' => 'فارسی',
                    'code' => 'fa',
                    'rtl' => 1,
                    'created_at' => $now,
                    'updated_at' => $now,
                ]);
            }

            if (!DB::table('countries')->where('code', 'IR')->exists()) {
                DB::table('countries')->insert([
                    'code' => 'IR',
                    'name' => 'ایران',
                    'status' => 1,
                    'created_at' => $now,
                    'updated_at' => $now,
                ]);
            }

            $colors = [
                ['name' => 'مشکی', 'code' => '#222222'],
                ['name' => 'قهوه‌ای', 'code' => '#795548'],
                ['name' => 'کرم', 'code' => '#e8d8c3'],
                ['name' => 'زرشکی', 'code' => '#8c3047'],
                ['name' => 'سبز زیتونی', 'code' => '#6e7651'],
            ];

            foreach ($colors as $color) {
                if (!DB::table('colors')->where('name', $color['name'])->exists()) {
                    DB::table('colors')->insert($color + [
                        'created_at' => $now,
                        'updated_at' => $now,
                    ]);
                }
            }

            $owner = DB::table('users')
                ->where('name', 'مالک سیستمی کاتالوگ دمو دیار')
                ->where('user_type', 'admin')
                ->first();

            if (!$owner) {
                $ownerId = DB::table('users')->insertGetId([
                    'name' => 'مالک سیستمی کاتالوگ دمو دیار',
                    'user_type' => 'admin',
                    'role' => 'admin',
                    'password' => Hash::make(Str::random(64)),
                    'created_at' => $now,
                    'updated_at' => $now,
                ]);
            } else {
                $ownerId = $owner->id;
            }

            $brandIds = [];
            $brands = [
                ['name' => 'دیار روزمره', 'slug' => 'diyar-everyday'],
                ['name' => 'دیار کلاسیک', 'slug' => 'diyar-classic'],
                ['name' => 'دیار سفر', 'slug' => 'diyar-travel'],
                ['name' => 'اکسسوری دیار', 'slug' => 'diyar-accessories'],
            ];

            foreach ($brands as $brand) {
                $brandIds[$brand['slug']] = $this->recordId('brands', $brand['slug'], [
                    'name' => $brand['name'],
                    'slug' => $brand['slug'],
                    'top' => 1,
                    'meta_title' => $brand['name'] . ' | گالری کیف دیار',
                    'created_at' => $now,
                    'updated_at' => $now,
                ]);
            }

            $catalog = [
                [
                    'name' => 'کیف زنانه',
                    'slug' => 'diyar-womens-bags',
                    'icon' => 'frontend/images/demo/category-womens-bag.svg',
                    'subcategories' => [
                        ['name' => 'کیف دوشی و دستی', 'slug' => 'diyar-crossbody-handbags', 'sub' => ['کیف دوشی نمونه', 'کیف دستی نمونه']],
                        ['name' => 'کیف مجلسی', 'slug' => 'diyar-evening-bags', 'sub' => ['کیف کوچک نمونه']],
                    ],
                ],
                [
                    'name' => 'کیف پول',
                    'slug' => 'diyar-wallets',
                    'icon' => 'frontend/images/demo/category-wallet.svg',
                    'subcategories' => [
                        ['name' => 'کیف پول زنانه', 'slug' => 'diyar-womens-wallets', 'sub' => ['کیف پول زیپی نمونه']],
                        ['name' => 'کیف کارت', 'slug' => 'diyar-card-holders', 'sub' => ['جاکارتی نمونه']],
                    ],
                ],
                [
                    'name' => 'کوله‌پشتی',
                    'slug' => 'diyar-backpacks',
                    'icon' => 'frontend/images/demo/category-backpack.svg',
                    'subcategories' => [
                        ['name' => 'کوله روزمره', 'slug' => 'diyar-everyday-backpacks', 'sub' => ['کوله سبک نمونه']],
                        ['name' => 'کوله سفر', 'slug' => 'diyar-travel-backpacks', 'sub' => ['کوله جادار نمونه']],
                    ],
                ],
                [
                    'name' => 'اکسسوری و لوازم جانبی کیف',
                    'slug' => 'diyar-bag-accessories',
                    'icon' => 'frontend/images/demo/category-accessories.svg',
                    'subcategories' => [
                        ['name' => 'بند و زنجیر کیف', 'slug' => 'diyar-bag-straps', 'sub' => ['بند دوشی نمونه']],
                        ['name' => 'آویز و جاکلیدی', 'slug' => 'diyar-charms-keychains', 'sub' => ['آویز کیف نمونه']],
                    ],
                ],
            ];

            $categoryIds = [];
            $subcategoryIds = [];
            $subsubcategoryIds = [];

            foreach ($catalog as $category) {
                $categoryIds[$category['slug']] = $this->recordId('categories', $category['slug'], [
                    'name' => $category['name'],
                    'slug' => $category['slug'],
                    'commision_rate' => 0,
                    'icon' => $category['icon'],
                    'featured' => 1,
                    'top' => 1,
                    'digital' => 0,
                    'meta_title' => $category['name'] . ' | گالری کیف دیار',
                    'meta_description' => 'دستهٔ نمایشی ' . $category['name'] . ' در فروشگاه نمونهٔ گالری کیف دیار.',
                    'created_at' => $now,
                    'updated_at' => $now,
                ]);

                foreach ($category['subcategories'] as $subcategory) {
                    $subcategoryIds[$subcategory['slug']] = $this->recordId('sub_categories', $subcategory['slug'], [
                        'name' => $subcategory['name'],
                        'slug' => $subcategory['slug'],
                        'category_id' => $categoryIds[$category['slug']],
                        'meta_title' => $subcategory['name'] . ' | گالری کیف دیار',
                        'created_at' => $now,
                        'updated_at' => $now,
                    ]);

                    foreach ($subcategory['sub'] as $index => $subsubcategoryName) {
                        $subsubcategorySlug = $subcategory['slug'] . '-' . ($index + 1);
                        $subsubcategoryIds[$subsubcategorySlug] = $this->recordId('sub_sub_categories', $subsubcategorySlug, [
                            'sub_category_id' => $subcategoryIds[$subcategory['slug']],
                            'name' => $subsubcategoryName,
                            'slug' => $subsubcategorySlug,
                            'meta_title' => $subsubcategoryName . ' | گالری کیف دیار',
                            'created_at' => $now,
                            'updated_at' => $now,
                        ]);
                    }
                }
            }

            $products = [
                ['name' => 'کیف دوشی چرمی روزمره', 'slug' => 'diyar-demo-womens-crossbody', 'category' => 'diyar-womens-bags', 'subcategory' => 'diyar-crossbody-handbags', 'child' => 'diyar-crossbody-handbags-1', 'brand' => 'diyar-everyday', 'image' => 'category-womens-bag.svg', 'price' => 1850000, 'stock' => 6],
                ['name' => 'کیف دستی کلاسیک', 'slug' => 'diyar-demo-classic-handbag', 'category' => 'diyar-womens-bags', 'subcategory' => 'diyar-crossbody-handbags', 'child' => 'diyar-crossbody-handbags-2', 'brand' => 'diyar-classic', 'image' => 'category-womens-bag.svg', 'price' => 2250000, 'stock' => 4],
                ['name' => 'کیف کوچک مجلسی', 'slug' => 'diyar-demo-evening-bag', 'category' => 'diyar-womens-bags', 'subcategory' => 'diyar-evening-bags', 'child' => 'diyar-evening-bags-1', 'brand' => 'diyar-classic', 'image' => 'category-womens-bag.svg', 'price' => 1450000, 'stock' => 3],
                ['name' => 'کیف پول زیپی زنانه', 'slug' => 'diyar-demo-zip-wallet', 'category' => 'diyar-wallets', 'subcategory' => 'diyar-womens-wallets', 'child' => 'diyar-womens-wallets-1', 'brand' => 'diyar-classic', 'image' => 'category-wallet.svg', 'price' => 690000, 'stock' => 8],
                ['name' => 'کیف پول جمع‌وجور', 'slug' => 'diyar-demo-compact-wallet', 'category' => 'diyar-wallets', 'subcategory' => 'diyar-womens-wallets', 'child' => 'diyar-womens-wallets-1', 'brand' => 'diyar-everyday', 'image' => 'category-wallet.svg', 'price' => 520000, 'stock' => 9],
                ['name' => 'جاکارتی مینیمال', 'slug' => 'diyar-demo-card-holder', 'category' => 'diyar-wallets', 'subcategory' => 'diyar-card-holders', 'child' => 'diyar-card-holders-1', 'brand' => 'diyar-everyday', 'image' => 'category-wallet.svg', 'price' => 350000, 'stock' => 12],
                ['name' => 'کوله‌پشتی سبک روزمره', 'slug' => 'diyar-demo-everyday-backpack', 'category' => 'diyar-backpacks', 'subcategory' => 'diyar-everyday-backpacks', 'child' => 'diyar-everyday-backpacks-1', 'brand' => 'diyar-everyday', 'image' => 'category-backpack.svg', 'price' => 1680000, 'stock' => 5],
                ['name' => 'کوله‌پشتی جادار سفر', 'slug' => 'diyar-demo-travel-backpack', 'category' => 'diyar-backpacks', 'subcategory' => 'diyar-travel-backpacks', 'child' => 'diyar-travel-backpacks-1', 'brand' => 'diyar-travel', 'image' => 'category-backpack.svg', 'price' => 2480000, 'stock' => 3],
                ['name' => 'کوله‌پشتی شهری', 'slug' => 'diyar-demo-city-backpack', 'category' => 'diyar-backpacks', 'subcategory' => 'diyar-everyday-backpacks', 'child' => 'diyar-everyday-backpacks-1', 'brand' => 'diyar-travel', 'image' => 'category-backpack.svg', 'price' => 1950000, 'stock' => 4],
                ['name' => 'بند دوشی قابل تنظیم', 'slug' => 'diyar-demo-adjustable-strap', 'category' => 'diyar-bag-accessories', 'subcategory' => 'diyar-bag-straps', 'child' => 'diyar-bag-straps-1', 'brand' => 'diyar-accessories', 'image' => 'category-accessories.svg', 'price' => 280000, 'stock' => 10],
                ['name' => 'زنجیر تزئینی کیف', 'slug' => 'diyar-demo-bag-chain', 'category' => 'diyar-bag-accessories', 'subcategory' => 'diyar-bag-straps', 'child' => 'diyar-bag-straps-1', 'brand' => 'diyar-accessories', 'image' => 'category-accessories.svg', 'price' => 320000, 'stock' => 7],
                ['name' => 'آویز و جاکلیدی کیف', 'slug' => 'diyar-demo-bag-charm', 'category' => 'diyar-bag-accessories', 'subcategory' => 'diyar-charms-keychains', 'child' => 'diyar-charms-keychains-1', 'brand' => 'diyar-accessories', 'image' => 'category-accessories.svg', 'price' => 190000, 'stock' => 15],
            ];

            foreach ($products as $index => $product) {
                $imagePath = 'frontend/images/demo/' . $product['image'];
                $productId = $this->recordId('products', $product['slug'], [
                    'name' => 'دمو | ' . $product['name'],
                    'added_by' => 'admin',
                    'user_id' => $ownerId,
                    'category_id' => $categoryIds[$product['category']],
                    'subcategory_id' => $subcategoryIds[$product['subcategory']],
                    'subsubcategory_id' => $subsubcategoryIds[$product['child']],
                    'brand_id' => $brandIds[$product['brand']],
                    'photos' => json_encode([$imagePath], JSON_UNESCAPED_UNICODE),
                    'thumbnail_img' => $imagePath,
                    'featured_img' => $imagePath,
                    'flash_deal_img' => $imagePath,
                    'tags' => 'دمو, کیف, اکسسوری, گالری کیف دیار',
                    'description' => 'این کالا و اطلاعات آن صرفاً برای نمایش و آزمایش فروشگاه درج شده‌اند. قیمت و موجودی نمونه‌اند و برای فروش واقعی باید با اطلاعات کالاهای واقعی جایگزین شوند.',
                    'unit_price' => $product['price'],
                    'purchase_price' => (int) ($product['price'] * 0.65),
                    'attributes' => '[]',
                    'choice_options' => '[]',
                    'colors' => '[]',
                    'variations' => '[]',
                    'published' => 1,
                    'featured' => $index < 4 ? 1 : 0,
                    'current_stock' => $product['stock'],
                    'unit' => 'عدد',
                    'discount' => 0,
                    'discount_type' => 'amount',
                    'tax' => 0,
                    'tax_type' => 'percent',
                    'shipping_type' => 'flat_rate',
                    'shipping_cost' => 0,
                    'num_of_sale' => 0,
                    'meta_title' => 'دمو | ' . $product['name'] . ' | گالری کیف دیار',
                    'meta_description' => 'محصول آزمایشی برای نمایش فروشگاه گالری کیف دیار.',
                    'meta_img' => $imagePath,
                    'slug' => $product['slug'],
                    'digital' => 0,
                    'created_at' => $now,
                    'updated_at' => $now,
                ]);

                if (!DB::table('product_stocks')->where('product_id', $productId)->exists()) {
                    DB::table('product_stocks')->insert([
                        'product_id' => $productId,
                        'sku' => strtoupper('DYR-' . str_replace('diyar-demo-', '', $product['slug'])),
                        'price' => $product['price'],
                        'qty' => $product['stock'],
                        'image' => $imagePath,
                        'created_at' => $now,
                        'updated_at' => $now,
                    ]);
                }
            }

            $this->seedDemoArticles($ownerId, $now);
        });

        $this->info('Demo catalog data added. Existing records were left unchanged.');
        $this->line('Categories: ' . DB::table('categories')->count());
        $this->line('Products: ' . DB::table('products')->count());

        return 0;
    }

    protected function recordId($table, $slug, array $values)
    {
        $existing = DB::table($table)->where('slug', $slug)->first();

        if ($existing) {
            return $existing->id;
        }

        return DB::table($table)->insertGetId($values);
    }

    protected function seedDemoArticles($ownerId, $now)
    {
        if (!Schema::hasTable('article_categories') || !Schema::hasTable('articles')) {
            return;
        }

        $category = DB::table('article_categories')->where('slug', 'diyar-bag-guides')->first();
        if (!$category) {
            $categoryId = DB::table('article_categories')->insertGetId([
                'name' => 'راهنمای کیف و اکسسوری',
                'slug' => 'diyar-bag-guides',
                'description' => 'مقاله‌های نمونهٔ فروشگاه گالری کیف دیار.',
                'sort_order' => 1,
                'is_active' => 1,
                'created_at' => $now,
                'updated_at' => $now,
            ]);
        } else {
            $categoryId = $category->id;
        }

        $articles = [
            ['title' => 'دمو | راهنمای انتخاب کیف روزمره', 'slug' => 'diyar-demo-everyday-bag-guide', 'excerpt' => 'مقالهٔ نمونه دربارهٔ انتخاب کیف برای استفادهٔ روزانه.', 'content' => '<p>این مقاله صرفاً محتوای آزمایشی است. هنگام انتخاب کیف روزمره، اندازهٔ موردنیاز، شیوهٔ حمل و هماهنگی رنگ با لباس‌های خود را در نظر بگیرید.</p>'],
            ['title' => 'دمو | نگهداری از کیف و اکسسوری', 'slug' => 'diyar-demo-bag-care-guide', 'excerpt' => 'چند نکتهٔ عمومی نمونه برای نگهداری کیف.', 'content' => '<p>این مقاله صرفاً محتوای آزمایشی است. برای نگهداری بهتر، راهنمای مراقبت سازندهٔ محصول را بررسی کنید و کیف را متناسب با جنس آن تمیز و نگهداری کنید.</p>'],
            ['title' => 'دمو | انتخاب کیف پول و جاکارتی', 'slug' => 'diyar-demo-wallet-guide', 'excerpt' => 'مقالهٔ نمونه برای مقایسهٔ کیف پول و جاکارتی.', 'content' => '<p>این مقاله صرفاً محتوای آزمایشی است. پیش از انتخاب کیف پول یا جاکارتی، تعداد کارت‌ها و فضای موردنیاز خود را بسنجید و اندازهٔ درج‌شده در مشخصات کالا را بررسی کنید.</p>'],
        ];

        foreach ($articles as $index => $article) {
            if (DB::table('articles')->where('slug', $article['slug'])->exists()) {
                continue;
            }

            DB::table('articles')->insert($article + [
                'category_id' => $categoryId,
                'user_id' => $ownerId,
                'author_name' => 'گالری کیف دیار',
                'keywords' => 'دمو, کیف, اکسسوری, گالری کیف دیار',
                'meta_title' => $article['title'],
                'meta_description' => $article['excerpt'],
                'status' => 'published',
                'is_featured' => $index === 0 ? 1 : 0,
                'published_by' => $ownerId,
                'published_at' => $now,
                'sort_order' => $index + 1,
                'created_at' => $now,
                'updated_at' => $now,
            ]);
        }
    }
}
