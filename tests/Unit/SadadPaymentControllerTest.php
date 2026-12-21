<?php

namespace Tests\Unit;

use App\Http\Controllers\SadadPaymentController;
use App\Support\SadadTransactionKey;
use PHPUnit\Framework\TestCase;
use ReflectionMethod;
use RuntimeException;

class SadadPaymentControllerTest extends TestCase
{
    public function test_sign_matches_the_sadad_des_ede3_signature_format()
    {
        $key = '0123456789abcdefghijklmn';
        $value = '123;456;7890';
        $controller = new SadadPaymentController();
        $sign = new ReflectionMethod($controller, 'sign');
        $sign->setAccessible(true);

        $actual = $sign->invoke($controller, base64_encode($key), $value);
        $expected = base64_encode(openssl_encrypt($value, 'DES-EDE3', $key, OPENSSL_RAW_DATA));

        $this->assertSame($expected, $actual);
    }

    public function test_sign_matches_the_sadad_sample_for_a_longer_decoded_key()
    {
        $key = str_repeat('a', 32);
        $value = '123;456;7890';
        $controller = new SadadPaymentController();
        $sign = new ReflectionMethod($controller, 'sign');
        $sign->setAccessible(true);

        $actual = $sign->invoke($controller, base64_encode($key), $value);
        $expected = base64_encode(openssl_encrypt($value, 'DES-EDE3', $key, OPENSSL_RAW_DATA));

        $this->assertSame($expected, $actual);
    }

    public function test_sign_rejects_a_malformed_transaction_key()
    {
        $controller = new SadadPaymentController();
        $sign = new ReflectionMethod($controller, 'sign');
        $sign->setAccessible(true);

        $this->expectException(RuntimeException::class);
        $sign->invoke($controller, 'not-a-base64-key', '123;456;7890');
    }

    public function test_sign_rejects_a_key_that_decodes_to_fewer_than_24_bytes()
    {
        $controller = new SadadPaymentController();
        $sign = new ReflectionMethod($controller, 'sign');
        $sign->setAccessible(true);

        $this->expectException(RuntimeException::class);
        $sign->invoke($controller, base64_encode('too-short'), '123;456;7890');
    }

    public function test_transaction_key_decoder_rejects_non_base64_characters()
    {
        $this->assertFalse(SadadTransactionKey::decode('YWJjZGVmZ2hpamtsbW5vcHFyc3R1dnc=۵'));
    }

    public function test_marked_plain_text_key_must_be_valid_base64()
    {
        $key = base64_encode(str_repeat('a', 24));

        $this->assertSame($key, SadadTransactionKey::markedPlainTextValue('plain:'.$key));
        $this->assertFalse(SadadTransactionKey::markedPlainTextValue('plain:not-a-key'));
        $this->assertFalse(SadadTransactionKey::markedPlainTextValue($key));
    }
}
