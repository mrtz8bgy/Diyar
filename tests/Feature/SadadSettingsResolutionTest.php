<?php

namespace Tests\Feature;

use App\BusinessSetting;
use App\Http\Controllers\SadadPaymentController;
use Illuminate\Support\Facades\Config;
use Illuminate\Support\Facades\Crypt;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;
use Tests\TestCase;

class SadadSettingsResolutionTest extends TestCase
{
    protected function setUp(): void
    {
        parent::setUp();

        Config::set('database.default', 'sqlite');
        Config::set('database.connections.sqlite.database', ':memory:');
        DB::purge('sqlite');

        Schema::create('business_settings', function ($table) {
            $table->increments('id');
            $table->string('type')->unique();
            $table->text('value')->nullable();
            $table->timestamps();
        });
    }

    public function test_configured_credentials_take_priority_over_bad_database_values()
    {
        Config::set('gateways.sadad.merchant', 'configured-merchant');
        Config::set('gateways.sadad.terminalId', 'configured-terminal');
        Config::set('gateways.sadad.transactionKey', base64_encode(str_repeat('k', 24)));
        BusinessSetting::create(['type' => 'sadad_payment', 'value' => '1']);
        BusinessSetting::create([
            'type' => 'sadad_transaction_key',
            'value' => Crypt::encrypt('invalid key value'),
        ]);

        $settings = $this->resolveSettings();

        $this->assertSame('configured-merchant', $settings['merchant']);
        $this->assertSame('configured-terminal', $settings['terminalId']);
        $this->assertSame(base64_encode(str_repeat('k', 24)), $settings['transactionKey']);
    }

    public function test_encrypted_database_credentials_remain_a_supported_fallback()
    {
        $key = base64_encode(str_repeat('d', 24));
        Config::set('gateways.sadad.merchant', '');
        Config::set('gateways.sadad.terminalId', '');
        Config::set('gateways.sadad.transactionKey', '');
        BusinessSetting::create(['type' => 'sadad_payment', 'value' => '1']);
        BusinessSetting::create(['type' => 'sadad_merchant', 'value' => Crypt::encrypt('db-merchant')]);
        BusinessSetting::create(['type' => 'sadad_terminal_id', 'value' => Crypt::encrypt('db-terminal')]);
        BusinessSetting::create(['type' => 'sadad_transaction_key', 'value' => Crypt::encrypt($key)]);

        $settings = $this->resolveSettings();

        $this->assertSame('db-merchant', $settings['merchant']);
        $this->assertSame('db-terminal', $settings['terminalId']);
        $this->assertSame($key, $settings['transactionKey']);
    }

    public function test_marked_plain_text_key_is_rejected_by_default()
    {
        $key = base64_encode(str_repeat('p', 24));
        Config::set('gateways.sadad.merchant', 'configured-merchant');
        Config::set('gateways.sadad.terminalId', 'configured-terminal');
        Config::set('gateways.sadad.transactionKey', '');
        Config::set('gateways.sadad.allowPlainTextKey', false);
        BusinessSetting::create(['type' => 'sadad_payment', 'value' => '1']);
        BusinessSetting::create(['type' => 'sadad_transaction_key', 'value' => 'plain:'.$key]);

        $settings = $this->resolveSettings();

        $this->assertSame('', $settings['transactionKey']);
    }

    public function test_valid_marked_plain_text_key_can_be_enabled_explicitly()
    {
        $key = base64_encode(str_repeat('p', 24));
        Config::set('gateways.sadad.merchant', 'configured-merchant');
        Config::set('gateways.sadad.terminalId', 'configured-terminal');
        Config::set('gateways.sadad.transactionKey', '');
        Config::set('gateways.sadad.allowPlainTextKey', true);
        BusinessSetting::create(['type' => 'sadad_payment', 'value' => '1']);
        BusinessSetting::create(['type' => 'sadad_transaction_key', 'value' => 'plain:'.$key]);

        $settings = $this->resolveSettings();

        $this->assertSame($key, $settings['transactionKey']);
    }

    public function test_gateway_is_ready_with_active_setting_and_valid_credentials()
    {
        Config::set('gateways.sadad.merchant', 'configured-merchant');
        Config::set('gateways.sadad.terminalId', 'configured-terminal');
        Config::set('gateways.sadad.transactionKey', base64_encode(str_repeat('k', 24)));
        BusinessSetting::create(['type' => 'sadad_payment', 'value' => '1']);

        $this->assertTrue((new SadadPaymentController())->isReady());
    }

    private function resolveSettings()
    {
        $controller = new SadadPaymentController();
        $method = new \ReflectionMethod($controller, 'gatewaySettings');
        $method->setAccessible(true);

        return $method->invoke($controller);
    }
}
