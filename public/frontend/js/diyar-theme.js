(function () {
    var buttons = document.querySelectorAll('[data-theme-toggle]');
    var persianLabels = {
        "Home": "خانه",
        "Search": "جستجو",
        "Login": "ورود",
        "Register": "ثبت‌نام",
        "Create Account": "ایجاد حساب کاربری",
        "Categories": "دسته‌بندی‌ها",
        "All Categories": "همه دسته‌بندی‌ها",
        "Products": "محصولات",
        "All Products": "همه محصولات",
        "Featured": "ویژه",
        "Featured Products": "محصولات ویژه",
        "Latest": "جدیدترین",
        "Latest Products": "جدیدترین محصولات",
        "Discount": "تخفیف",
        "Cart": "سبد خرید",
        "View cart": "مشاهده سبد خرید",
        "Wishlist": "لیست علاقه‌مندی‌ها",
        "Compare": "مقایسه",
        "Checkout": "تکمیل خرید",
        "View": "مشاهده",
        "View All": "مشاهده همه",
        "View All Categories": "مشاهده همه دسته‌بندی‌ها",
        "Add to cart": "افزودن به سبد خرید",
        "Add to Cart": "افزودن به سبد خرید",
        "Add to Wishlist": "افزودن به علاقه‌مندی‌ها",
        "Add to Compare": "افزودن به مقایسه",
        "Quick view": "نمای سریع",
        "Add to wishlist": "افزودن به علاقه‌مندی‌ها",
        "Add to compare": "افزودن به مقایسه",
        "Buy Now": "خرید فوری",
        "Brand": "برند",
        "Brands": "برندها",
        "Category": "دسته‌بندی",
        "Subcategory": "زیردسته",
        "Subcategories": "زیردسته‌ها",
        "Price": "قیمت",
        "Quantity": "تعداد",
        "Stock": "موجودی",
        "Available": "موجود",
        "Out of stock": "ناموجود",
        "Sold out": "تمام‌شده",
        "New": "جدید",
        "Sale": "فروش ویژه",
        "Contact": "تماس",
        "Contact Us": "تماس با ما",
        "Articles": "مقالات",
        "Blog": "وبلاگ",
        "Read More": "ادامه مطلب",
        "Track Order": "پیگیری سفارش",
        "My Account": "حساب کاربری من",
        "Profile": "پروفایل",
        "Dashboard": "پیشخوان",
        "Orders": "سفارش‌ها",
        "Wishlist": "علاقه‌مندی‌ها",
        "Logout": "خروج",
        "Email": "ایمیل",
        "Password": "رمز عبور",
        "Forgot Password": "فراموشی رمز عبور",
        "Remember Me": "مرا به خاطر بسپار",
        "Search products": "جستجوی محصولات",
        "Search product": "جستجوی محصول",
        "Name": "نام",
        "Address": "آدرس",
        "Phone": "تلفن",
        "City": "شهر",
        "Country": "کشور",
        "Continue": "ادامه",
        "Cancel": "لغو",
        "Confirm": "تأیید",
        "Submit": "ارسال",
        "Save": "ذخیره",
        "Edit": "ویرایش",
        "Delete": "حذف",
        "Close": "بستن",
        "Next": "بعدی",
        "Previous": "قبلی",
        "Loading": "در حال بارگذاری",
        "Free Shipping": "ارسال رایگان",
        "Support": "پشتیبانی",
        "Description": "توضیحات",
        "Reviews": "دیدگاه‌ها",
        "Write a review": "ثبت دیدگاه",
        "Related Products": "محصولات مرتبط"
    };

    function translateTextNodes(root) {
        if (!root) return;
        var walker = document.createTreeWalker(root, NodeFilter.SHOW_TEXT);
        var node;
        while ((node = walker.nextNode())) {
            var value = node.nodeValue.replace(/\s+/g, ' ').trim();
            if (persianLabels[value]) {
                var leading = node.nodeValue.match(/^\s*/)[0];
                var trailing = node.nodeValue.match(/\s*$/)[0];
                node.nodeValue = leading + persianLabels[value] + trailing;
            }
        }
    }

    function translateAttributes() {
        document.querySelectorAll('[placeholder], [title], [aria-label]').forEach(function (element) {
            ['placeholder', 'title', 'aria-label'].forEach(function (attribute) {
                var value = element.getAttribute(attribute);
                if (value && persianLabels[value]) element.setAttribute(attribute, persianLabels[value]);
            });
        });
    }

    translateTextNodes(document.body);
    translateAttributes();

    if ('MutationObserver' in window) {
        var observer = new MutationObserver(function () {
            translateTextNodes(document.body);
            translateAttributes();
        });
        observer.observe(document.body, { childList: true, subtree: true, characterData: true });
    }

    function updateButtons(theme) {
        buttons.forEach(function (button) {
            var dark = theme === 'dark';
            var icon = button.querySelector('i');
            button.setAttribute('aria-pressed', dark ? 'true' : 'false');
            button.setAttribute('aria-label', dark ? 'فعال‌سازی تم روشن' : 'فعال‌سازی تم تاریک');
            button.setAttribute('title', dark ? 'تم روشن' : 'تم تاریک');
            if (icon) {
                icon.className = dark ? 'la la-sun-o' : 'la la-moon-o';
            }
        });
    }

    function applyDarkDesign(theme) {
        var dark = theme === 'dark';
        var structuralSelectors = [
            '.d-topbar',
            '.d-mainbar',
            '.d-nav',
            '.lux-mega-section',
            '.lux-mega-list',
            '.kp-home-categories',
            '.categories-section',
            '.d-services',
            '.d-categories',
            '.d-articles',
            '.d-faq',
            '.d-footer',
            '.kp-page',
            '.card',
            '.panel',
            '.modal-content'
        ];

        structuralSelectors.forEach(function (selector) {
            document.querySelectorAll(selector).forEach(function (element) {
                element.style.visibility = 'visible';
                element.style.opacity = '1';
                if (dark) {
                    element.style.backgroundColor = selector.indexOf('topbar') !== -1 ||
                        selector.indexOf('mainbar') !== -1 ||
                        selector.indexOf('nav') !== -1 ||
                        selector.indexOf('mega') !== -1
                        ? '#21150F'
                        : '#251A14';
                    element.style.borderColor = 'rgba(212, 175, 55, .16)';
                } else {
                    element.style.backgroundColor = '';
                    element.style.borderColor = '';
                }
            });
        });

        document.querySelectorAll('body, .body-wrap, main, .kp-homepage, .gry-bg').forEach(function (element) {
            element.style.visibility = 'visible';
            element.style.opacity = '1';
            element.style.backgroundColor = dark ? '#17110D' : '';
            element.style.color = dark ? '#FFF8ED' : '';
        });

        document.querySelectorAll('.d-mainbar *, .d-nav *, .fullwidth-slider-section *, .kp-homepage *').forEach(function (element) {
            element.style.visibility = 'visible';
            element.style.opacity = '1';
        });

        document.querySelectorAll('.d-mainbar a, .d-nav a, .lux-mega-section a, .d-mainbar small, .d-brand-wordmark small').forEach(function (element) {
            element.style.color = dark ? '#E5D6C3' : '';
            element.style.background = '';
            element.style.webkitBackgroundClip = '';
            element.style.webkitTextFillColor = '';
        });

        document.querySelectorAll('.d-brand-wordmark strong').forEach(function (element) {
            if (dark) {
                element.style.background = 'linear-gradient(90deg, #C99A32 0%, #F5D77A 48%, #D4AF37 100%)';
                element.style.webkitBackgroundClip = 'text';
                element.style.backgroundClip = 'text';
                element.style.webkitTextFillColor = 'transparent';
                element.style.color = 'transparent';
            } else {
                element.style.background = '';
                element.style.webkitBackgroundClip = '';
                element.style.backgroundClip = '';
                element.style.webkitTextFillColor = '';
                element.style.color = '';
            }
        });

        document.querySelectorAll('h1, h2, h3, h4, h5, h6, .lux-mega-name, .lux-sub-cat-title, .lux-mega-banner strong, .category-name, .category-name-horizontal, .product-title, .d-service-card h5, .d-faq-q, .d-hero-stat strong').forEach(function (element) {
            if (dark) {
                element.style.background = 'linear-gradient(90deg, #C99A32 0%, #F5D77A 48%, #D4AF37 100%)';
                element.style.webkitBackgroundClip = 'text';
                element.style.backgroundClip = 'text';
                element.style.webkitTextFillColor = 'transparent';
                element.style.color = 'transparent';
            } else {
                element.style.background = '';
                element.style.webkitBackgroundClip = '';
                element.style.backgroundClip = '';
                element.style.webkitTextFillColor = '';
                element.style.color = '';
            }
        });

        document.querySelectorAll('.d-mainbar i, .d-nav i, .d-header-icons i, .lux-mega-section i').forEach(function (element) {
            element.style.color = dark ? '#D4AF37' : '';
        });

        document.querySelectorAll('.d-hero, .fullwidth-slider-section, .fullwidth-slider-section .slick-carousel, .fullwidth-slider-section .slick-list, .fullwidth-slider-section .slick-track').forEach(function (element) {
            element.style.visibility = 'visible';
            element.style.opacity = '1';
            element.style.backgroundColor = dark ? '#17110D' : '';
        });

        document.querySelectorAll('.fullwidth-slider-section .slick-slide, .fullwidth-slider-section img').forEach(function (element) {
            element.style.visibility = 'visible';
            element.style.opacity = '1';
            element.style.objectFit = 'cover';
        });

        if (window.matchMedia('(max-width: 767.98px)').matches) {
            var slider = document.querySelector('.kp-homepage .fullwidth-slider-section');
            if (slider) {
                slider.style.position = 'relative';
                slider.style.zIndex = '10';
                slider.style.background = dark ? '#17110D' : '';
                slider.style.marginInline = '0';
                slider.style.height = '235px';
                slider.style.minHeight = '235px';
                slider.style.overflow = 'visible';
            }

            document.querySelectorAll('.kp-homepage .fullwidth-slider-section .slick-carousel, .kp-homepage .fullwidth-slider-section .slick-list, .kp-homepage .fullwidth-slider-section .slick-track').forEach(function (element) {
                element.style.position = 'relative';
                element.style.width = '100%';
                element.style.maxWidth = '100%';
                element.style.overflow = 'hidden';
                element.style.background = dark ? '#17110D' : '';
            });

            var mobileTrack = document.querySelector('.kp-homepage .fullwidth-slider-section .slick-track');
            if (mobileTrack) {
                mobileTrack.style.left = '0';
                mobileTrack.style.right = 'auto';
                mobileTrack.style.transform = 'none';
                mobileTrack.style.width = '100%';
            }

            document.querySelectorAll('.kp-homepage .fullwidth-slider-section .slick-slide').forEach(function (element) {
                if (!element.classList.contains('slick-current')) {
                    element.style.display = 'none';
                } else {
                    element.style.display = 'block';
                    element.style.left = '0';
                    element.style.right = 'auto';
                    element.style.float = 'none';
                    element.style.margin = '0 auto';
                }
            });

            document.querySelectorAll('.kp-homepage .fullwidth-slider-section .slick-current, .kp-homepage .fullwidth-slider-section .slick-active').forEach(function (element) {
                element.style.position = 'relative';
                element.style.left = 'auto';
                element.style.right = 'auto';
                element.style.width = '100%';
                element.style.maxWidth = '100%';
                element.style.visibility = 'visible';
                element.style.opacity = '1';
                element.style.zIndex = '2';
                element.style.background = dark ? '#17110D' : '';
            });

            document.querySelectorAll('.kp-homepage .fullwidth-slider-section .slick-slide img').forEach(function (element) {
                element.style.display = 'block';
                element.style.visibility = 'visible';
                element.style.opacity = '1';
                element.style.width = '100%';
                element.style.height = '235px';
                element.style.objectFit = 'cover';
                element.style.borderRadius = '14px';
                element.style.position = 'absolute';
                element.style.inset = '0 0 auto 0';
                element.style.zIndex = '20';
            });

            document.querySelectorAll('.kp-homepage .fullwidth-slider-section .slide-content-overlay').forEach(function (element) {
                element.style.position = 'absolute';
                element.style.inset = '0';
                element.style.zIndex = '30';
                element.style.top = '0';
                element.style.left = '0';
                element.style.right = '0';
                element.style.bottom = '0';
            });

            document.querySelectorAll('.kp-homepage .fullwidth-slider-section .slick-current').forEach(function (element) {
                var image = element.querySelector('img');
                if (image && image.currentSrc) {
                    element.style.backgroundImage = 'url("' + image.currentSrc + '")';
                    element.style.backgroundSize = 'cover';
                    element.style.backgroundPosition = 'center';
                    element.style.backgroundRepeat = 'no-repeat';
                }
            });

            var mobileList = document.querySelector('.kp-homepage .fullwidth-slider-section .slick-list');
            if (mobileList) {
                mobileList.style.opacity = '0';
                mobileList.style.pointerEvents = 'none';
                mobileList.style.position = 'absolute';
                mobileList.style.inset = '0';
                mobileList.style.zIndex = '1';
                mobileList.style.display = 'none';
            }

            if (slider) {
                slider.style.height = '235px';
                slider.style.minHeight = '235px';
                slider.style.marginBottom = '18px';
            }
        }
    }

    buttons.forEach(function (button) {
        button.addEventListener('click', function () {
            var current = document.documentElement.getAttribute('data-theme');
            var next = current === 'dark' ? 'light' : 'dark';
            document.documentElement.setAttribute('data-theme', next);
            window.localStorage.setItem('diyar-theme', next);
            updateButtons(next);
            applyDarkDesign(next);
        });
    });

    var initialTheme = document.documentElement.getAttribute('data-theme') || 'light';
    updateButtons(initialTheme);
    applyDarkDesign(initialTheme);

    window.setTimeout(function () {
        applyDarkDesign(document.documentElement.getAttribute('data-theme') || 'light');
    }, 300);

    window.addEventListener('resize', function () {
        applyDarkDesign(document.documentElement.getAttribute('data-theme') || 'light');
    });

    if ('MutationObserver' in window) {
        var sliderObserver = new MutationObserver(function () {
            if (window.matchMedia('(max-width: 767.98px)').matches) {
                applyDarkDesign(document.documentElement.getAttribute('data-theme') || 'light');
            }
        });
        var sliderRoot = document.querySelector('.fullwidth-slider-section');
        if (sliderRoot) {
            sliderObserver.observe(sliderRoot, { attributes: true, attributeFilter: ['class'], subtree: true });
        }
    }
})();
