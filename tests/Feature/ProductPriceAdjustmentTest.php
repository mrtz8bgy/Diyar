<?php

namespace Tests\Feature;

use App\User;
use Illuminate\Foundation\Testing\DatabaseTransactions;
use Illuminate\Support\Facades\DB;
use Tests\TestCase;

class ProductPriceAdjustmentTest extends TestCase
{
    use DatabaseTransactions;

    public function test_admin_adjusts_all_product_and_variant_prices_by_percentage()
    {
        $admin = $this->createUser('admin');
        $seller = $this->createUser('seller');
        $adminProductId = $this->createProduct('admin', $admin->id, 100);
        $sellerProductId = $this->createProduct('seller', $seller->id, 200);
        $this->createVariant($adminProductId, 50);

        $this->actingAs($admin)
            ->post(route('products.price_adjustment.update'), [
                'direction' => 'increase',
                'percentage' => 10,
            ])
            ->assertRedirect();

        $this->assertEquals(110, (float) DB::table('products')->where('id', $adminProductId)->value('unit_price'));
        $this->assertEquals(220, (float) DB::table('products')->where('id', $sellerProductId)->value('unit_price'));
        $this->assertEquals(55, (float) DB::table('product_stocks')->where('product_id', $adminProductId)->value('price'));
    }

    public function test_product_price_decrease_cannot_exceed_one_hundred_percent()
    {
        $admin = $this->createUser('admin');

        $this->actingAs($admin)
            ->from(route('products.price_adjustment'))
            ->post(route('products.price_adjustment.update'), [
                'direction' => 'decrease',
                'percentage' => 100.01,
            ])
            ->assertRedirect(route('products.price_adjustment'))
            ->assertSessionHasErrors('percentage');
    }

    private function createUser($type)
    {
        $user = new User();
        $user->name = 'Price adjustment test';
        $user->email = uniqid('price-adjustment-') . '@example.com';
        $user->password = bcrypt('test-password');
        $user->user_type = $type;
        $user->role = $type;
        $user->save();

        return $user;
    }

    private function createProduct($addedBy, $userId, $price)
    {
        return DB::table('products')->insertGetId([
            'name' => 'Price adjustment test product',
            'added_by' => $addedBy,
            'user_id' => $userId,
            'unit_price' => $price,
            'slug' => uniqid('price-adjustment-'),
            'digital' => 0,
            'created_at' => now(),
            'updated_at' => now(),
        ]);
    }

    private function createVariant($productId, $price)
    {
        DB::table('product_stocks')->insert([
            'product_id' => $productId,
            'variant' => 'Red',
            'price' => $price,
            'qty' => 1,
            'created_at' => now(),
            'updated_at' => now(),
        ]);
    }
}
