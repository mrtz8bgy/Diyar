<?php

namespace Tests\Feature;

use App\User;
use Illuminate\Foundation\Testing\DatabaseTransactions;
use Illuminate\Support\Facades\DB;
use Illuminate\Http\Request;
use Tests\TestCase;

class OrderDeliveryFeesTest extends TestCase
{
    use DatabaseTransactions;

    private function createUser($type)
    {
        $user = new User();
        $user->name = 'Delivery fee test';
        $user->email = uniqid('delivery-fee-') . '@example.com';
        $user->password = bcrypt('test-password');
        $user->user_type = $type;
        $user->role = $type;
        $user->save();

        return $user;
    }

    private function createOrder($userId, array $attributes = [])
    {
        return DB::table('orders')->insertGetId(array_merge([
            'code' => uniqid('fee-test-'),
            'date' => time(),
            'user_id' => $userId,
            'payment_type' => 'request_shipping_quote',
            'payment_status' => 0,
            'payment_status_string' => 'unpaid',
            'grand_total' => 1000,
            'coupon_discount' => 0,
            'created_at' => now(),
            'updated_at' => now(),
        ], $attributes));
    }

    /** @test */
    public function admin_can_update_global_delivery_fees()
    {
        $admin = $this->createUser('admin');
        $this->actingAs($admin)->post(route('business_settings.delivery_fees.update'), [
            'packaging_fee' => 250,
            'tipax_shipping_fee' => 350,
        ])->assertRedirect();

        $this->assertSame('250', \App\BusinessSetting::where('type', 'packaging_fee')->value('value'));
        $this->assertSame('350', \App\BusinessSetting::where('type', 'tipax_shipping_fee')->value('value'));
    }

    /** @test */
    public function changing_global_fees_does_not_change_existing_order_amounts()
    {
        $admin = $this->createUser('admin');
        $orderId = $this->createOrder($this->createUser('customer')->id, [
            'packaging_fee' => 100,
            'tipax_shipping_fee' => 200,
            'grand_total' => 1300,
        ]);

        $this->actingAs($admin)->post(route('business_settings.delivery_fees.update'), [
            'packaging_fee' => 500,
            'tipax_shipping_fee' => 600,
        ])->assertRedirect();

        $order = DB::table('orders')->find($orderId);
        $this->assertEquals(1300, (float) $order->grand_total);
        $this->assertEquals(100, (float) $order->packaging_fee);
        $this->assertEquals(200, (float) $order->tipax_shipping_fee);
    }

    /** @test */
    public function customer_cannot_pay_another_customers_order()
    {
        $owner = $this->createUser('customer');
        $stranger = $this->createUser('customer');
        $orderId = $this->createOrder($owner->id, [
            'packaging_fee' => 100,
            'tipax_shipping_fee' => 200,
        ]);

        $this->actingAs($stranger)
            ->post(route('orders.pay', $orderId), ['payment_option' => 'sadad'])
            ->assertStatus(403);
    }

    /** @test */
    public function legacy_unpriced_order_receives_current_fees_once()
    {
        \App\BusinessSetting::updateOrCreate(['type' => 'packaging_fee'], ['value' => '250']);
        \App\BusinessSetting::updateOrCreate(['type' => 'tipax_shipping_fee'], ['value' => '350']);
        $orderId = $this->createOrder($this->createUser('customer')->id, ['grand_total' => 1000]);

        $order = \App\Order::findOrFail($orderId);
        $order->applyCurrentFeesToLegacyOrder();
        $order->applyCurrentFeesToLegacyOrder();

        $this->assertEquals(1600, (float) $order->fresh()->grand_total);
    }

    /** @test */
    public function payment_page_shows_delivery_fees_as_optional_and_excludes_them_from_base_total()
    {
        \App\BusinessSetting::updateOrCreate(['type' => 'packaging_fee'], ['value' => '250']);
        \App\BusinessSetting::updateOrCreate(['type' => 'tipax_shipping_fee'], ['value' => '350']);

        $request = Request::create('/checkout/payment_select', 'GET');
        $request->setLaravelSession(app('session')->driver());
        $request->session()->put('cart', [[
            'price' => 100,
            'quantity' => 2,
            'tax' => 10,
            'shipping' => 5,
        ]]);
        $request->session()->put('coupon_discount', 20);

        $view = app(\App\Http\Controllers\CheckoutController::class)->get_payment_info($request);

        $this->assertEquals(210, (float) $view->getData()['total']);
        $this->assertEquals(250, (float) $view->getData()['packagingFee']);
        $this->assertEquals(350, (float) $view->getData()['tipaxShippingFee']);
    }

    /** @test */
    public function delivery_fees_cannot_be_set_to_negative_values()
    {
        $admin = $this->createUser('admin');

        $this->actingAs($admin)
            ->from('/admin/payment-method')
            ->post(route('business_settings.delivery_fees.update'), [
                'packaging_fee' => -10,
                'tipax_shipping_fee' => 0,
            ])
            ->assertRedirect('/admin/payment-method')
            ->assertSessionHasErrors('packaging_fee');
    }
}
