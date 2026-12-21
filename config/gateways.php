<?php

return [
    'table' => 'gateway_transactions',
    'soap' => [
        'attempts' => 2,
    ],
    'sadad' => [
        'name' => 'بانک ملی',
        'active' => false,
        'order' => 1,
        'merchant' => env('SADAD_MERCHANT', ''),
        'transactionKey' => env('SADAD_TRANS_KEY', ''),
        'terminalId' => env('SADAD_TERMINAL_ID', ''),
        'allowPlainTextKey' => env('SADAD_ALLOW_PLAIN_KEYS', false),
        'callback-url' => '/',
    ],
    'mellat' => [
        'name' => 'بانک ملت',
        'active' => false,
        'username' => env('MELLAT_USERNAME', ''),
        'password' => env('MELLAT_PASSWORD', ''),
        'terminalId' => env('MELLAT_TERMINAL_ID', ''),
        'wsdl' => env('MELLAT_API_WSDL', 'https://bpm.shaparak.ir/pgwchannel/services/pgw?wsdl'),
    ],
];
