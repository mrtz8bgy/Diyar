<!DOCTYPE html>
<html lang="fa" dir="rtl">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>انتقال به درگاه بانک ملت</title>
</head>
<body>
    <p>در حال انتقال به درگاه بانک ملت...</p>
    <form id="mellat-payment-form" method="post" action="https://bpm.shaparak.ir/pgwchannel/startpay.mellat">
        <input type="hidden" name="RefId" value="{{ $refId }}">
        <button type="submit">ادامه به درگاه بانک ملت</button>
    </form>
    <script>
        document.getElementById('mellat-payment-form').submit();
    </script>
</body>
</html>
