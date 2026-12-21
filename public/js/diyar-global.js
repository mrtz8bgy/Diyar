(function () {
    'use strict';

    var root = document.documentElement;
    if (!root.getAttribute('lang')) root.setAttribute('lang', 'fa');
    if (!root.getAttribute('dir')) root.setAttribute('dir', 'rtl');

    var saved = window.localStorage.getItem('diyar-theme');
    var dark = window.matchMedia && window.matchMedia('(prefers-color-scheme: dark)').matches;
    if (!saved) saved = dark ? 'dark' : 'light';
    root.setAttribute('data-theme', saved);

    var labels = {
        'Home': 'خانه',
        'Search': 'جستجو',
        'Login': 'ورود',
        'Register': 'ثبت‌نام',
        'Categories': 'دسته‌بندی‌ها',
        'All Categories': 'همه دسته‌بندی‌ها',
        'Products': 'محصولات',
        'All Products': 'همه محصولات',
        'Featured': 'ویژه',
        'Featured Products': 'محصولات ویژه',
        'Latest': 'جدیدترین',
        'Cart': 'سبد خرید',
        'View cart': 'مشاهده سبد خرید',
        'Wishlist': 'لیست علاقه‌مندی‌ها',
        'Compare': 'مقایسه',
        'Checkout': 'تکمیل خرید',
        'View': 'مشاهده',
        'View All': 'مشاهده همه',
        'Add to cart': 'افزودن به سبد خرید',
        'Add to Cart': 'افزودن به سبد خرید',
        'Add to Wishlist': 'افزودن به علاقه‌مندی‌ها',
        'Add to Compare': 'افزودن به مقایسه',
        'Quick view': 'نمای سریع',
        'Buy Now': 'خرید فوری',
        'Brand': 'برند',
        'Brands': 'برندها',
        'Category': 'دسته‌بندی',
        'Price': 'قیمت',
        'Quantity': 'تعداد',
        'Stock': 'موجودی',
        'Available': 'موجود',
        'Out of stock': 'ناموجود',
        'Sold out': 'تمام‌شده',
        'New': 'جدید',
        'Contact': 'تماس',
        'Contact Us': 'تماس با ما',
        'Articles': 'مقالات',
        'Read More': 'ادامه مطلب',
        'Track Order': 'پیگیری سفارش',
        'My Account': 'حساب کاربری من',
        'Profile': 'پروفایل',
        'Dashboard': 'پیشخوان',
        'Orders': 'سفارش‌ها',
        'Logout': 'خروج',
        'Email': 'ایمیل',
        'Password': 'رمز عبور',
        'Forgot Password': 'فراموشی رمز عبور',
        'Remember Me': 'مرا به خاطر بسپار',
        'Search products': 'جستجوی محصولات',
        'Name': 'نام',
        'Address': 'آدرس',
        'Phone': 'تلفن',
        'City': 'شهر',
        'Country': 'کشور',
        'Continue': 'ادامه',
        'Cancel': 'لغو',
        'Confirm': 'تأیید',
        'Submit': 'ارسال',
        'Save': 'ذخیره',
        'Edit': 'ویرایش',
        'Delete': 'حذف',
        'Close': 'بستن',
        'Next': 'بعدی',
        'Previous': 'قبلی',
        'Loading': 'در حال بارگذاری',
        'Description': 'توضیحات',
        'Reviews': 'دیدگاه‌ها',
        'Write a review': 'ثبت دیدگاه',
        'Related Products': 'محصولات مرتبط'
    };

    function translate() {
        var walker = document.createTreeWalker(document.body, NodeFilter.SHOW_TEXT);
        var node;
        while ((node = walker.nextNode())) {
            var value = node.nodeValue.replace(/\s+/g, ' ').trim();
            if (labels[value]) {
                var leading = node.nodeValue.match(/^\s*/)[0];
                var trailing = node.nodeValue.match(/\s*$/)[0];
                node.nodeValue = leading + labels[value] + trailing;
            }
        }
        document.querySelectorAll('[placeholder], [title], [aria-label]').forEach(function (element) {
            ['placeholder', 'title', 'aria-label'].forEach(function (attribute) {
                var value = element.getAttribute(attribute);
                if (value && labels[value]) element.setAttribute(attribute, labels[value]);
            });
        });
    }

    if (document.readyState === 'loading') {
        document.addEventListener('DOMContentLoaded', function () {
            translate();
        });
    } else {
        translate();
    }

    if ('MutationObserver' in window) {
        var observer = new MutationObserver(function () {
            translate();
        });
        observer.observe(document.documentElement, { childList: true, subtree: true, characterData: true });
    }
})();
