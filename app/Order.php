<?php

namespace App;

use Illuminate\Database\Eloquent\Model;

class Order extends Model
{
    public function isPaid()
    {
        return in_array((string) $this->payment_status, ['paid', '1'], true)
            || $this->payment_status_string === 'paid';
    }

    public function applyCurrentFeesToLegacyOrder()
    {
        $updated = false;
        foreach ([
            'packaging_fee' => 'packaging_fee',
            'tipax_shipping_fee' => 'tipax_shipping_fee',
        ] as $column => $settingType) {
            if ($this->{$column} === null) {
                $fee = (float) (\App\BusinessSetting::where('type', $settingType)->value('value') ?? 0);
                $this->{$column} = $fee;
                $this->grand_total = (float) $this->grand_total + $fee;
                $updated = true;
            }
        }

        if ($updated) {
            $this->save();
        }
    }

    public function orderDetails()
    {
        return $this->hasMany(OrderDetail::class);
    }

    public function refund_requests()
    {
        return $this->hasMany(RefundRequest::class);
    }

    public function user()
    {
        return $this->belongsTo(User::class);
    }

    public function pickup_point()
    {
        return $this->belongsTo(PickupPoint::class);
    }
}
