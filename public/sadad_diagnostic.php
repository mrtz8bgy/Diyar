<?php
/**
 * اسکریپت تشخیصی اتصال به درگاه بانک ملی (سداد)
 * نسخه کامل: تست API + خواندن مستقیم دیتابیس با PDO
 * ⚠️ بعد از استفاده حتماً حذف کنید
 */

// ============================================
// ⚠️ بخش ۱: مقادیر واقعی سداد را اینجا وارد کنید
// ============================================
$CONFIG = [
    'merchantId'     => '000000140349728',        // شماره پذیرنده
    'terminalId'     => '24116040',               // شماره ترمینال
    'transactionKey' => '79CtObp/SjIMFJAg1NrO5QSkdr/t5cOn',    // ⚠️ کلید Base64 از پنل سداد
    'amountRial'     => 10000,                      // مبلغ تست (۱۰۰۰ تومان = ۱۰۰۰۰ ریال)
    'orderId'        => (string) time(),            // فقط عدد
    'returnUrl'      => 'https://kharaziperansa.ir/p/public/sadad_diagnostic.php?callback=1',
];

// ============================================
// ⚠️ بخش ۲: اطلاعات اتصال به دیتابیس را اینجا وارد کنید
// ============================================
$DB_CONFIG = [
    'host'     => 'localhost',              // معمولاً localhost
    'database' => 'sxtfrqft_kharazi',         // ⚠️ مثال: sxtfrqft_kharazi
    'username' => 'sxtfrqft_root',      // ⚠️ مثال: sxtfrqft_kharazi
    'password' => 'Admin@123!',        // ⚠️ رمز واقعی
    'charset'  => 'utf8mb4',
];
// ============================================
// ============================================
// بخش ۰: رمزگشایی کلیدها با لاراول و مقایسه با کلید فایل
// ============================================
echo '<div class="box">';
echo '<h2>۰. مقایسه کلید رمزگشایی‌شده دیتابیس با کلید فایل</h2>';

// ============================================
// ⚠️ مسیر ریشه پروژه لاراول (جایی که vendor و bootstrap هست)
// ============================================
$LARAVEL_ROOT = __DIR__ . '/..';   // چون فایل در public است
// اگر ساختار پوشه‌ها فرق دارد، مسیر را تنظیم کنید. مثال‌ها:
// $LARAVEL_ROOT = __DIR__ . '/../..';
// $LARAVEL_ROOT = '/home/sxtfrqft/public_html/p';
// ============================================

$laravelLoaded = false;
$laravelError = null;
$dbKeys = [];

$autoloadPath = $LARAVEL_ROOT . '/vendor/autoload.php';
$bootstrapPath = $LARAVEL_ROOT . '/bootstrap/app.php';

if (!file_exists($autoloadPath)) {
    $laravelError = "فایل vendor/autoload.php پیدا نشد در: $autoloadPath";
} elseif (!file_exists($bootstrapPath)) {
    $laravelError = "فایل bootstrap/app.php پیدا نشد در: $bootstrapPath";
} else {
    try {
        require_once $autoloadPath;
        $app = require_once $bootstrapPath;
        $kernel = $app->make(Illuminate\Contracts\Console\Kernel::class);
        $kernel->bootstrap();

        $laravelLoaded = true;

        $types = [
            'sadad_merchant'        => 'شماره پذیرنده',
            'sadad_terminal_id'     => 'شماره ترمینال',
            'sadad_transaction_key' => 'کلید تراکنش',
        ];

        foreach ($types as $type => $label) {
            $encrypted = \App\BusinessSetting::where('type', $type)->value('value');
            if (!$encrypted) {
                $dbKeys[$type] = ['label' => $label, 'status' => 'missing'];
                continue;
            }
            try {
                $decrypted = \Illuminate\Support\Facades\Crypt::decrypt($encrypted);
                $dbKeys[$type] = [
                    'label' => $label,
                    'status' => 'ok',
                    'value' => $decrypted,
                    'length' => strlen($decrypted),
                    'encrypted_length' => strlen($encrypted),
                ];
            } catch (\Throwable $e) {
                $dbKeys[$type] = [
                    'label' => $label,
                    'status' => 'decrypt_failed',
                    'error' => $e->getMessage(),
                ];
            }
        }
    } catch (\Throwable $e) {
        $laravelError = $e->getMessage();
    }
}

if (!$laravelLoaded) {
    echo '<p><span class="fail">❌ لاراول بارگذاری نشد.</span></p>';
    if ($laravelError) {
        echo '<p>خطا: ' . htmlspecialchars($laravelError) . '</p>';
    }
    echo '<p>مسیر <code>$LARAVEL_ROOT</code> را در بالای این بخش بررسی کنید. مسیر باید جایی باشد که پوشه‌های <code>vendor</code> و <code>bootstrap</code> در آن قرار دارند.</p>';
} else {
    echo '<p><span class="ok">✅ لاراول بارگذاری شد و اتصال به دیتابیس برقرار است.</span></p>';

    echo '<table>';
    echo '<tr>
            <th>کلید</th>
            <th>وضعیت</th>
            <th>مقدار رمزگشایی‌شده (دیتابیس)</th>
            <th>مقدار فایل ($CONFIG)</th>
            <th>مقایسه</th>
          </tr>';

    foreach ($dbKeys as $type => $info) {
        echo '<tr>';
        echo '<td><strong>' . htmlspecialchars($info['label']) . '</strong><br><small>' . $type . '</small></td>';

        if ($info['status'] === 'missing') {
            echo '<td><span class="fail">❌ وجود ندارد</span></td>';
            echo '<td>—</td>';
            echo '<td>—</td>';
            echo '<td>—</td>';
        } elseif ($info['status'] === 'decrypt_failed') {
            echo '<td><span class="fail">❌ رمزگشایی شکست خورد</span><br><small>' . htmlspecialchars($info['error']) . '</small></td>';
            echo '<td>—</td>';
            echo '<td>—</td>';
            echo '<td>—</td>';
        } else {
            echo '<td><span class="ok">✅ رمزگشایی شد</span><br><small>طول: ' . $info['length'] . ' / رمزنگاری‌شده: ' . $info['encrypted_length'] . '</small></td>';
            echo '<td><code>' . htmlspecialchars($info['value']) . '</code></td>';

            $fileValue = null;
            if ($type === 'sadad_merchant') $fileValue = $CONFIG['merchantId'];
            elseif ($type === 'sadad_terminal_id') $fileValue = $CONFIG['terminalId'];
            elseif ($type === 'sadad_transaction_key') $fileValue = $CONFIG['transactionKey'];

            if ($fileValue === null || $fileValue === 'کلید_تراکنش_واقعی_شما' || $fileValue === 'محل کلید اصلی بانک') {
                echo '<td><span class="warn">⚠️ تنظیم نشده</span></td>';
                echo '<td><span class="warn">⚠️ قابل مقایسه نیست</span></td>';
            } else {
                echo '<td><code>' . htmlspecialchars($fileValue) . '</code><br><small>طول: ' . strlen($fileValue) . '</small></td>';

                if ((string)$fileValue === (string)$info['value']) {
                    echo '<td><span class="ok">✅ یکسان</span></td>';
                } else {
                    echo '<td><span class="fail">❌ متفاوت</span></td>';
                }
            }
        }
        echo '</tr>';
    }
    echo '</table>';

    echo '<p style="margin-top:16px;"><strong>نکته:</strong> اگر مقدار دیتابیس با مقدار فایل یکسان نبود، یعنی کلیدی که در فایل تست گذاشته‌اید با کلیدی که لاراول استفاده می‌کند فرق دارد.</p>';
}
echo '</div>';


// اگر در حالت callback هستیم
if (isset($_GET['callback'])) {
    header('Content-Type: text/html; charset=utf-8');
    echo "<h2>🔙 بازگشت از درگاه</h2>";
    echo "<pre>";
    echo "GET: " . htmlspecialchars(print_r($_GET, true)) . "\n\n";
    echo "POST: " . htmlspecialchars(print_r($_POST, true)) . "\n";
    echo "</pre>";
    exit;
}

header('Content-Type: text/html; charset=utf-8');
?>
<!DOCTYPE html>
<html lang="fa" dir="rtl">
<head>
    <meta charset="UTF-8">
    <title>تشخیص اتصال سداد</title>
    <style>
        body { font-family: Tahoma, sans-serif; background: #f5f5f5; padding: 20px; line-height: 1.8; }
        .box { background: #fff; border-radius: 8px; padding: 20px; margin-bottom: 20px; box-shadow: 0 2px 4px rgba(0,0,0,.1); }
        .ok { color: #28a745; font-weight: bold; }
        .fail { color: #dc3545; font-weight: bold; }
        .warn { color: #ff9800; font-weight: bold; }
        pre { background: #f8f9fa; padding: 12px; border-radius: 4px; overflow-x: auto; direction: ltr; text-align: left; }
        h1 { color: #333; }
        h2 { color: #555; border-bottom: 2px solid #ddd; padding-bottom: 8px; }
        .label { font-weight: bold; display: inline-block; min-width: 180px; }
        table { width: 100%; border-collapse: collapse; margin-top: 10px; }
        th, td { padding: 8px; border: 1px solid #ddd; text-align: right; }
        th { background: #f0f0f0; }
        code { background: #eef; padding: 2px 6px; border-radius: 3px; }
    </style>
</head>
<body>
<h1>🔍 ابزار تشخیص اتصال به درگاه سداد</h1>

<?php

// ============================================
// بخش ۰: خواندن مستقیم از دیتابیس با PDO
// ============================================
echo '<div class="box">';
echo '<h2>۰. خواندن کلیدها از دیتابیس (مستقیم با PDO)</h2>';

$dbConnected = false;
$dbError = null;
$dbKeys = [];

try {
    $dsn = "mysql:host={$DB_CONFIG['host']};dbname={$DB_CONFIG['database']};charset={$DB_CONFIG['charset']}";
    $pdo = new PDO($dsn, $DB_CONFIG['username'], $DB_CONFIG['password'], [
        PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
        PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
    ]);
    $dbConnected = true;

    $stmt = $pdo->prepare("
        SELECT id, type, value, CHAR_LENGTH(value) AS value_length, created_at, updated_at
        FROM business_settings
        WHERE type IN ('sadad_payment', 'sadad_merchant', 'sadad_terminal_id', 'sadad_transaction_key')
        ORDER BY type
    ");
    $stmt->execute();
    $rows = $stmt->fetchAll();

    foreach ($rows as $row) {
        $dbKeys[$row['type']] = $row;
    }
} catch (\Throwable $e) {
    $dbError = $e->getMessage();
}

if (!$dbConnected) {
    echo '<p><span class="fail">❌ اتصال به دیتابیس برقرار نشد.</span></p>';
    echo '<p>خطا: ' . htmlspecialchars($dbError) . '</p>';
    echo '<p>اطلاعات <code>$DB_CONFIG</code> را در بالای فایل بررسی کنید.</p>';
} else {
    echo '<p><span class="ok">✅ اتصال به دیتابیس برقرار شد.</span></p>';

    echo '<table>';
    echo '<tr>
            <th>type</th>
            <th>id</th>
            <th>طول مقدار</th>
            <th>پیشوند مقدار</th>
            <th>رمزنگاری لاراول؟</th>
            <th>updated_at</th>
          </tr>';

    $expectedTypes = ['sadad_payment', 'sadad_merchant', 'sadad_terminal_id', 'sadad_transaction_key'];

    foreach ($expectedTypes as $type) {
        echo '<tr>';
        if (!isset($dbKeys[$type])) {
            echo '<td><strong>' . $type . '</strong></td>';
            echo '<td colspan="5"><span class="fail">❌ رکورد وجود ندارد</span></td>';
        } else {
            $row = $dbKeys[$type];
            echo '<td><strong>' . htmlspecialchars($row['type']) . '</strong></td>';
            echo '<td>' . htmlspecialchars($row['id']) . '</td>';
            echo '<td>' . htmlspecialchars($row['value_length']) . '</td>';
            echo '<td><code>' . htmlspecialchars(substr($row['value'], 0, 30)) . '...</code></td>';

            $isLaravelEncrypted = (strpos($row['value'], 'eyJpdiI6') === 0);
            if ($isLaravelEncrypted) {
                echo '<td><span class="ok">✅ بله</span></td>';
            } else {
                echo '<td><span class="warn">⚠️ خیر (ممکن است plain text باشد)</span></td>';
            }

            echo '<td>' . htmlspecialchars($row['updated_at'] ?? '—') . '</td>';
        }
        echo '</tr>';
    }
    echo '</table>';

    echo '<p style="margin-top:16px;"><strong>نکته:</strong> این بخش فقط وجود و فرمت رکوردها را نشان می‌دهد. برای دیدن مقدار <em>رمزگشایی‌شده</em>، باید از اسکریپت لاراولی <code>show_decrypted_key.php</code> استفاده کنید (چون رمزگشایی به <code>APP_KEY</code> نیاز دارد).</p>';

    if (isset($dbKeys['sadad_transaction_key'])) {
        $dbEncryptedLength = $dbKeys['sadad_transaction_key']['value_length'];
        echo '<p><strong>مقایسه تقریبی:</strong> طول مقدار رمزنگاری‌شده کلید تراکنش در دیتابیس: <strong>' . $dbEncryptedLength . '</strong> کاراکتر.</p>';
        echo '<p>اگر کلید واقعی شما ۴۴ کاراکتر است، مقدار رمزنگاری‌شده معمولاً بین ۱۵۰ تا ۲۵۰ کاراکتر است. اگر عدد بسیار کمتر (مثلاً ۴۴) بود، یعنی مقدار <strong>رمزنگاری نشده</strong> و به صورت plain text ذخیره شده است.</p>';
    }
}
echo '</div>';

// ============================================
// بخش ۱: اطلاعات محیط
// ============================================
echo '<div class="box">';
echo '<h2>۱. اطلاعات محیط سرور</h2>';

$ip = null;
$services = ['https://api.ipify.org', 'https://icanhazip.com', 'https://ifconfig.me/ip'];
foreach ($services as $service) {
    $ch = curl_init($service);
    curl_setopt_array($ch, [
        CURLOPT_RETURNTRANSFER => true,
        CURLOPT_TIMEOUT => 5,
        CURLOPT_SSL_VERIFYPEER => true,
    ]);
    $result = curl_exec($ch);
    $httpCode = curl_getinfo($ch, CURLINFO_HTTP_CODE);
    curl_close($ch);
    if ($result !== false && $httpCode == 200) {
        $ip = trim($result);
        break;
    }
}

echo '<p><span class="label">IP عمومی سرور:</span> <strong>' . ($ip ?: 'نامشخص') . '</strong></p>';
echo '<p><span class="label">PHP Version:</span> ' . PHP_VERSION . '</p>';
echo '<p><span class="label">cURL فعال:</span> ' . (function_exists('curl_init') ? '<span class="ok">✅ بله</span>' : '<span class="fail">❌ خیر</span>') . '</p>';
echo '<p><span class="label">OpenSSL فعال:</span> ' . (function_exists('openssl_encrypt') ? '<span class="ok">✅ بله</span>' : '<span class="fail">❌ خیر</span>') . '</p>';
echo '</div>';

// ============================================
// بخش ۲: اعتبارسنجی کلیدهای فایل
// ============================================
echo '<div class="box">';
echo '<h2>۲. اعتبارسنجی کلیدهای فایل</h2>';

$errors = [];

// MerchantId
echo '<h3>شماره پذیرنده (MerchantId)</h3>';
echo '<p><span class="label">مقدار:</span> <code>' . htmlspecialchars($CONFIG['merchantId']) . '</code></p>';
echo '<p><span class="label">طول:</span> ' . strlen($CONFIG['merchantId']) . '</p>';
if (!ctype_digit($CONFIG['merchantId'])) {
    $nonDigits = preg_replace('/[0-9]/', '', $CONFIG['merchantId']);
    echo '<p><span class="fail">❌ فقط عدد نیست. کاراکترهای غیرمجاز: [' . htmlspecialchars($nonDigits) . ']</span></p>';
    $errors[] = 'merchantId غیرعدد';
} else {
    echo '<p><span class="ok">✅ فقط عدد است</span></p>';
}

// TerminalId
echo '<h3>شماره ترمینال (TerminalId)</h3>';
echo '<p><span class="label">مقدار:</span> <code>' . htmlspecialchars($CONFIG['terminalId']) . '</code></p>';
echo '<p><span class="label">طول:</span> ' . strlen($CONFIG['terminalId']) . '</p>';
if (!ctype_digit($CONFIG['terminalId'])) {
    $nonDigits = preg_replace('/[0-9]/', '', $CONFIG['terminalId']);
    echo '<p><span class="fail">❌ فقط عدد نیست. کاراکترهای غیرمجاز: [' . htmlspecialchars($nonDigits) . ']</span></p>';
    $errors[] = 'terminalId غیرعدد';
} else {
    echo '<p><span class="ok">✅ فقط عدد است</span></p>';
}

// TransactionKey
echo '<h3>کلید تراکنش (TransactionKey)</h3>';
echo '<p><span class="label">طول رشته:</span> ' . strlen($CONFIG['transactionKey']) . '</p>';

if (empty($CONFIG['transactionKey']) || $CONFIG['transactionKey'] === 'کلید_تراکنش_واقعی_شما' || $CONFIG['transactionKey'] === 'محل کلید اصلی بانک') {
    echo '<p><span class="fail">❌ کلید تراکنش پر نشده است! فایل را ویرایش کنید و مقدار واقعی را جایگزین کنید.</span></p>';
    $errors[] = 'transactionKey خالی';
} else {
    $invalidChars = preg_replace('/[A-Za-z0-9+\/=]/', '', $CONFIG['transactionKey']);
    if (!empty($invalidChars)) {
        echo '<p><span class="fail">❌ کاراکترهای غیرمجاز Base64: [' . htmlspecialchars($invalidChars) . ']</span></p>';
        $errors[] = 'transactionKey کاراکتر غیرمجاز دارد';
    } else {
        echo '<p><span class="ok">✅ فقط کاراکترهای مجاز Base64</span></p>';
    }

    $decoded = base64_decode($CONFIG['transactionKey'], true);
    if ($decoded === false) {
        echo '<p><span class="fail">❌ Base64 معتبر نیست</span></p>';
        $errors[] = 'transactionKey Base64 نامعتبر';
    } else {
        echo '<p><span class="ok">✅ Base64 معتبر است</span></p>';
        echo '<p><span class="label">طول پس از decode:</span> ' . strlen($decoded) . ' بایت</p>';
        if (strlen($decoded) < 24) {
            echo '<p><span class="fail">❌ طول کمتر از ۲۴ بایت</span></p>';
            $errors[] = 'transactionKey کوتاه';
        } else {
            echo '<p><span class="ok">✅ طول کافی برای TripleDES</span></p>';
        }
    }
}

// OrderId
echo '<h3>شماره سفارش (OrderId)</h3>';
echo '<p><span class="label">مقدار:</span> <code>' . htmlspecialchars($CONFIG['orderId']) . '</code></p>';
if (!ctype_digit($CONFIG['orderId'])) {
    echo '<p><span class="fail">❌ فقط عدد نیست! سداد فقط عدد می‌پذیرد.</span></p>';
    $errors[] = 'orderId غیرعدد';
} else {
    echo '<p><span class="ok">✅ فقط عدد است (صحیح)</span></p>';
}

echo '</div>';

// ============================================
// بخش ۳: تست اتصال شبکه
// ============================================
echo '<div class="box">';
echo '<h2>۳. تست اتصال شبکه به سرور سداد</h2>';

$host = 'sadad.shaparak.ir';
$port = 443;

$dns = @gethostbyname($host);
if ($dns === $host) {
    echo '<p><span class="fail">❌ DNS resolve نشد: ' . $host . '</span></p>';
    $errors[] = 'DNS sadad';
} else {
    echo '<p><span class="ok">✅ DNS resolve شد: ' . $dns . '</span></p>';
}

$fp = @fsockopen('ssl://' . $host, $port, $errno, $errstr, 10);
if ($fp === false) {
    echo '<p><span class="fail">❌ اتصال TCP/SSL برقرار نشد: ' . $errstr . ' (' . $errno . ')</span></p>';
    $errors[] = 'اتصال TCP به سداد';
} else {
    echo '<p><span class="ok">✅ اتصال TCP/SSL برقرار شد</span></p>';
    fclose($fp);
}

echo '</div>';

// ============================================
// بخش ۴: محاسبه SignData
// ============================================
echo '<div class="box">';
echo '<h2>۴. محاسبه SignData</h2>';

if (empty($errors)) {
    $signString = $CONFIG['terminalId'] . ';' . $CONFIG['orderId'] . ';' . $CONFIG['amountRial'];
    echo '<p><span class="label">رشته امضا:</span> <code>' . htmlspecialchars($signString) . '</code></p>';
    
    $key = base64_decode($CONFIG['transactionKey'], true);
    $signature = openssl_encrypt($signString, 'DES-EDE3', $key, OPENSSL_RAW_DATA);
    
    if ($signature === false) {
        echo '<p><span class="fail">❌ محاسبه SignData شکست خورد: ' . openssl_error_string() . '</span></p>';
        $errors[] = 'sign محاسبه نشد';
    } else {
        $signData = base64_encode($signature);
        echo '<p><span class="ok">✅ SignData محاسبه شد</span></p>';
        echo '<p><span class="label">SignData:</span></p>';
        echo '<pre>' . htmlspecialchars($signData) . '</pre>';
        $CONFIG['signData'] = $signData;
    }
} else {
    echo '<p><span class="warn">⚠️ به دلیل خطاهای بالا، SignData محاسبه نشد.</span></p>';
}

echo '</div>';

// ============================================
// بخش ۵: ارسال درخواست واقعی
// ============================================
echo '<div class="box">';
echo '<h2>۵. ارسال درخواست PaymentRequest به سداد</h2>';

if (!empty($errors)) {
    echo '<p><span class="fail">❌ به دلیل خطاهای بخش‌های قبل، درخواستی ارسال نشد.</span></p>';
    echo '<p>ابتدا خطاها را رفع کنید:</p><ul>';
    foreach ($errors as $e) echo '<li>' . htmlspecialchars($e) . '</li>';
    echo '</ul>';
} else {
    $payload = [
        'TerminalId'    => $CONFIG['terminalId'],
        'MerchantId'    => $CONFIG['merchantId'],
        'Amount'        => (int) $CONFIG['amountRial'],
        'SignData'      => $CONFIG['signData'],
        'ReturnUrl'     => $CONFIG['returnUrl'],
        'LocalDateTime' => date('m/d/Y g:i:s a'),
        'OrderId'       => $CONFIG['orderId'],
    ];
    
    echo '<p><span class="label">Payload ارسالی:</span></p>';
    $safePayload = $payload;
    $safePayload['SignData'] = substr($safePayload['SignData'], 0, 20) . '...';
    echo '<pre>' . htmlspecialchars(json_encode($safePayload, JSON_UNESCAPED_UNICODE | JSON_PRETTY_PRINT)) . '</pre>';
    
    $url = 'https://sadad.shaparak.ir/vpg/api/v0/Request/PaymentRequest';
    $ch = curl_init($url);
    curl_setopt_array($ch, [
        CURLOPT_HTTPHEADER => ['Content-Type: application/json; charset=utf-8'],
        CURLOPT_POST => true,
        CURLOPT_POSTFIELDS => json_encode($payload),
        CURLOPT_RETURNTRANSFER => true,
        CURLOPT_CONNECTTIMEOUT => 15,
        CURLOPT_TIMEOUT => 30,
        CURLOPT_SSL_VERIFYPEER => true,
        CURLOPT_SSL_VERIFYHOST => 2,
    ]);
    
    $body = curl_exec($ch);
    $httpCode = curl_getinfo($ch, CURLINFO_HTTP_CODE);
    $curlErrno = curl_errno($ch);
    $curlError = curl_error($ch);
    curl_close($ch);
    
    echo '<p><span class="label">HTTP Status:</span> <strong>' . $httpCode . '</strong></p>';
    
    if ($curlErrno !== 0) {
        echo '<p><span class="fail">❌ خطای cURL (کد ' . $curlErrno . '): ' . htmlspecialchars($curlError) . '</span></p>';
        echo '<p><strong>تفسیر:</strong></p><ul>';
        switch ($curlErrno) {
            case 6:  echo '<li>DNS resolve نشد → مشکل DNS سرور</li>'; break;
            case 7:  echo '<li>اتصال برقرار نشد → فایروال سرور یا بانک مانع است</li>'; break;
            case 28: echo '<li>Timeout → فایروال یا شبکه کند است</li>'; break;
            case 35: echo '<li>خطای SSL handshake</li>'; break;
            case 60: echo '<li>گواهی SSL نامعتبر</li>'; break;
            default: echo '<li>خطای شبکه</li>';
        }
        echo '</ul>';
    } else {
        echo '<p><span class="ok">✅ درخواست ارسال شد و پاسخ دریافت شد</span></p>';
        echo '<p><span class="label">پاسخ خام سداد:</span></p>';
        echo '<pre>' . htmlspecialchars($body) . '</pre>';
        
        $json = json_decode($body, true);
        if (is_array($json)) {
            echo '<p><span class="label">ResCode:</span> <strong>' . (isset($json['ResCode']) ? htmlspecialchars($json['ResCode']) : '?') . '</strong></p>';
            echo '<p><span class="label">Description:</span> <strong>' . (isset($json['Description']) ? htmlspecialchars($json['Description']) : '?') . '</strong></p>';
            
            if (isset($json['ResCode']) && (string)$json['ResCode'] === '0') {
                echo '<p><span class="ok">🎉 موفق! توکن دریافت شد.</span></p>';
                if (!empty($json['Token'])) {
                    $purchaseUrl = 'https://sadad.shaparak.ir/VPG/Purchase?Token=' . urlencode($json['Token']);
                    echo '<p><span class="label">لینک پرداخت:</span></p>';
                    echo '<p><a href="' . htmlspecialchars($purchaseUrl) . '" target="_blank">' . htmlspecialchars($purchaseUrl) . '</a></p>';
                }
            } else {
                echo '<p><span class="fail">❌ بانک درخواست را رد کرد.</span></p>';
                $desc = isset($json['Description']) ? $json['Description'] : '';
                echo '<p><strong>تفسیر:</strong></p><ul>';
                if (stripos($desc, 'IP') !== false || stripos($desc, 'آی پی') !== false) {
                    echo '<li>🔴 IP سرور در پنل سداد ثبت نشده است.</li>';
                } elseif (stripos($desc, 'امضا') !== false || stripos($desc, 'Sign') !== false) {
                    echo '<li>🔴 کلید تراکنش یا SignData اشتباه است.</li>';
                } elseif (stripos($desc, 'ترمینال') !== false || stripos($desc, 'Terminal') !== false) {
                    echo '<li>🔴 TerminalId اشتباه است.</li>';
                } elseif (stripos($desc, 'پذیرنده') !== false || stripos($desc, 'Merchant') !== false) {
                    echo '<li>🔴 MerchantId اشتباه است.</li>';
                } elseif (stripos($desc, 'سفارش') !== false || stripos($desc, 'Order') !== false) {
                    echo '<li>🔴 OrderId مشکل دارد.</li>';
                } elseif (stripos($desc, 'مبلغ') !== false) {
                    echo '<li>🔴 مبلغ نامعتبر است.</li>';
                } else {
                    echo '<li>⚠️ Description دقیق را بخوانید (بالا نمایش داده شد).</li>';
                }
                echo '</ul>';
            }
        } else {
            echo '<p><span class="fail">❌ پاسخ JSON معتبر نیست (احتمالاً HTML خطای بانک یا فایروال)</span></p>';
        }
    }
}
echo '</div>';

// ============================================
// بخش ۶: خلاصه
// ============================================
echo '<div class="box">';
echo '<h2>۶. خلاصه</h2>';
if (empty($errors)) {
    echo '<p><span class="ok">✅ هیچ خطای محلی شناسایی نشد. اگر باز هم خطا دارید، پاسخ بانک در بخش ۵ را ببینید.</span></p>';
} else {
    echo '<p><span class="fail">❌ خطاهای محلی:</span></p><ul>';
    foreach ($errors as $e) echo '<li>' . htmlspecialchars($e) . '</li>';
    echo '</ul>';
}
echo '</div>';
?>

<p style="text-align:center;color:#999;">⚠️ بعد از استفاده این فایل را حذف کنید.</p>
</body>
</html>