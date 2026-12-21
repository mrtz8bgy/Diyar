<?php

use Illuminate\Support\Facades\Schema;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Database\Migrations\Migration;

class AddOrderDeliveryFees extends Migration
{
    public function up()
    {
        Schema::table('orders', function (Blueprint $table) {
            if (!Schema::hasColumn('orders', 'packaging_fee')) {
                $table->decimal('packaging_fee', 12, 2)->nullable();
            }
            if (!Schema::hasColumn('orders', 'tipax_shipping_fee')) {
                $table->decimal('tipax_shipping_fee', 12, 2)->nullable();
            }
        });
    }

    public function down()
    {
        // Preserve order pricing data if this migration is rolled back.
    }
}
