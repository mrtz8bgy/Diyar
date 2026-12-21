<?php

namespace App\Support;

class SadadTransactionKey
{
    const PLAIN_TEXT_PREFIX = 'plain:';

    public static function decode($value)
    {
        if (!is_string($value)
            || !preg_match('/\A[A-Za-z0-9+\/]+={0,2}\z/', $value)) {
            return false;
        }

        $decoded = base64_decode($value, true);
        if ($decoded === false || strlen($decoded) < 24 || base64_encode($decoded) !== $value) {
            return false;
        }

        return $decoded;
    }

    public static function markedPlainTextValue($storedValue)
    {
        if (!is_string($storedValue)
            || strpos($storedValue, self::PLAIN_TEXT_PREFIX) !== 0) {
            return false;
        }

        $value = substr($storedValue, strlen(self::PLAIN_TEXT_PREFIX));

        return self::decode($value) === false ? false : $value;
    }
}
