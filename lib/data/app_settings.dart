import 'package:king_commerce/config/dependency.dart';

class AppSettings {
  AppSettings({
    this.status,
    this.data,
    this.error,
  });

  AppSettings.fromJson(dynamic json) {
    status = json['status'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
    if (json['error'] != null) {
      error = [];
      json['error'].forEach((v) {
        error?.add(v);
      });
    }
  }
  bool? status;
  Data? data;
  List<dynamic>? error;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = status;
    if (data != null) {
      map['data'] = data?.toJson();
    }
    if (error != null) {
      map['error'] = error?.map((v) => v.toJson()).toList();
    }
    return map;
  }

  static AppSettings? getSettings() {
    try {
      return instance.get<AppSettings>();
    } catch (e) {
      return null;
    }
  }
}

class Data {
  Data({
    this.id,
    this.logo,
    this.favicon,
    this.title,
    this.colors,
    this.loader,
    this.adminLoader,
    this.isTalkto,
    this.talkto,
    this.isLanguage,
    this.isLoader,
    this.isDisqus,
    this.disqus,
    this.guestCheckout,
    this.currencyFormat,
    this.withdrawFee,
    this.withdrawCharge,
    this.shippingCost,
    this.mailDriver,
    this.mailHost,
    this.mailPort,
    this.mailEncryption,
    this.mailUser,
    this.mailPass,
    this.fromEmail,
    this.fromName,
    this.isSmtp,
    this.isComment,
    this.isCurrency,
    this.isAffilate,
    this.affilateCharge,
    this.affilateBanner,
    this.fixedCommission,
    this.percentageCommission,
    this.multipleShipping,
    this.multiplePackaging,
    this.vendorShipInfo,
    this.regVendor,
    this.footerColor,
    this.copyrightColor,
    this.copyright,
    this.isAdminLoader,
    this.isVerificationEmail,
    this.wholesell,
    this.isCapcha,
    this.capchaSecretKey,
    this.capchaSiteKey,
    this.errorBanner404,
    this.errorBanner500,
    this.isPopup,
    this.popupBackground,
    this.breadcrumbBanner,
    this.invoiceLogo,
    this.userImage,
    this.vendorColor,
    this.isSecure,
    this.isReport,
    this.footerLogo,
    this.showStock,
    this.isMaintain,
    this.headerColor,
    this.maintainText,
    this.isBuyNow,
    this.version,
    this.affilateProduct,
    this.verifyProduct,
    this.pageCount,
    this.flashCount,
    this.hotCount,
    this.newCount,
    this.saleCount,
    this.bestSellerCount,
    this.popularCount,
    this.topRatedCount,
    this.bigSaveCount,
    this.trendingCount,
    this.sellerProductCount,
    this.wishlistCount,
    this.vendorPageCount,
    this.minPrice,
    this.maxPrice,
    this.postCount,
    this.productPage,
    this.wishlistPage,
    this.isContactSeller,
    this.isDebug,
    this.decimalSeparator,
    this.thousandSeparator,
    this.isCookie,
    this.productAffilate,
    this.productAffilateBonus,
    this.isReward,
    this.rewardPoint,
    this.rewardDolar,
    this.physical,
    this.digital,
    this.license,
    this.affilite,
    this.partnerTitle,
    this.partnerText,
    this.dealTitle,
    this.dealDetails,
    this.dealTime,
    this.dealBackground,
  });

  Data.fromJson(dynamic json) {
    id = json['id']?.toString();
    logo = json['logo']?.toString();
    favicon = json['favicon']?.toString();
    title = json['title']?.toString();
    colors = json['colors']?.toString();
    loader = json['loader']?.toString();
    adminLoader = json['admin_loader']?.toString();
    isTalkto = json['is_talkto']?.toString();
    talkto = json['talkto']?.toString();
    isLanguage = json['is_language']?.toString();
    isLoader = json['is_loader']?.toString();
    isDisqus = json['is_disqus']?.toString();
    disqus = json['disqus']?.toString();
    guestCheckout = json['guest_checkout']?.toString();
    currencyFormat = json['currency_format']?.toString();
    withdrawFee = json['withdraw_fee']?.toString();
    withdrawCharge = json['withdraw_charge']?.toString();
    shippingCost = json['shipping_cost']?.toString();
    mailDriver = json['mail_driver']?.toString();
    mailHost = json['mail_host']?.toString();
    mailPort = json['mail_port']?.toString();
    mailEncryption = json['mail_encryption']?.toString();
    mailUser = json['mail_user']?.toString();
    mailPass = json['mail_pass']?.toString();
    fromEmail = json['from_email']?.toString();
    fromName = json['from_name']?.toString();
    isSmtp = json['is_smtp']?.toString();
    isComment = json['is_comment']?.toString();
    isCurrency = json['is_currency']?.toString();
    isAffilate = json['is_affilate']?.toString();
    affilateCharge = json['affilate_charge']?.toString();
    affilateBanner = json['affilate_banner']?.toString();
    fixedCommission = json['fixed_commission']?.toString();
    percentageCommission = json['percentage_commission']?.toString();
    multipleShipping = json['multiple_shipping']?.toString();
    multiplePackaging = json['multiple_packaging']?.toString();
    vendorShipInfo = json['vendor_ship_info']?.toString();
    regVendor = json['reg_vendor']?.toString();
    footerColor = json['footer_color']?.toString();
    copyrightColor = json['copyright_color']?.toString();
    copyright = json['copyright']?.toString();
    isAdminLoader = json['is_admin_loader']?.toString();
    isVerificationEmail = json['is_verification_email']?.toString();
    wholesell = json['wholesell']?.toString();
    isCapcha = json['is_capcha']?.toString();
    capchaSecretKey = json['capcha_secret_key']?.toString();
    capchaSiteKey = json['capcha_site_key']?.toString();
    errorBanner404 = json['error_banner_404']?.toString();
    errorBanner500 = json['error_banner_500']?.toString();
    isPopup = json['is_popup']?.toString();
    popupBackground = json['popup_background']?.toString();
    breadcrumbBanner = json['breadcrumb_banner']?.toString();
    invoiceLogo = json['invoice_logo']?.toString();
    userImage = json['user_image']?.toString();
    vendorColor = json['vendor_color']?.toString();
    isSecure = json['is_secure']?.toString();
    isReport = json['is_report']?.toString();
    footerLogo = json['footer_logo']?.toString();
    showStock = json['show_stock']?.toString();
    isMaintain = json['is_maintain']?.toString();
    headerColor = json['header_color']?.toString();
    maintainText = json['maintain_text']?.toString();
    isBuyNow = json['is_buy_now']?.toString();
    version = json['version']?.toString();
    affilateProduct = json['affilate_product']?.toString();
    verifyProduct = json['verify_product']?.toString();
    pageCount = json['page_count']?.toString();
    flashCount = json['flash_count']?.toString();
    hotCount = json['hot_count']?.toString();
    newCount = json['new_count']?.toString();
    saleCount = json['sale_count']?.toString();
    bestSellerCount = json['best_seller_count']?.toString();
    popularCount = json['popular_count']?.toString();
    topRatedCount = json['top_rated_count']?.toString();
    bigSaveCount = json['big_save_count']?.toString();
    trendingCount = json['trending_count']?.toString();
    sellerProductCount = json['seller_product_count']?.toString();
    wishlistCount = json['wishlist_count']?.toString();
    vendorPageCount = json['vendor_page_count']?.toString();
    minPrice = json['min_price']?.toString();
    maxPrice = json['max_price']?.toString();
    postCount = json['post_count']?.toString();
    productPage = json['product_page']?.toString();
    wishlistPage = json['wishlist_page']?.toString();
    isContactSeller = json['is_contact_seller']?.toString();
    isDebug = json['is_debug']?.toString();
    decimalSeparator = json['decimal_separator']?.toString();
    thousandSeparator = json['thousand_separator']?.toString();
    isCookie = json['is_cookie']?.toString();
    productAffilate = json['product_affilate']?.toString();
    productAffilateBonus = json['product_affilate_bonus']?.toString();
    isReward = json['is_reward']?.toString();
    rewardPoint = json['reward_point']?.toString();
    rewardDolar = json['reward_dolar']?.toString();
    physical = json['physical']?.toString();
    digital = json['digital']?.toString();
    license = json['license']?.toString();
    affilite = json['affilite']?.toString();
    partnerTitle = json['partner_title']?.toString();
    partnerText = json['partner_text']?.toString();
    dealTitle = json['deal_title']?.toString();
    dealDetails = json['deal_details']?.toString();
    dealTime = json['deal_time']?.toString();
    dealBackground = json['deal_background']?.toString();
  }
  String? id;
  String? logo;
  String? favicon;
  String? title;
  String? colors;
  String? loader;
  String? adminLoader;
  String? isTalkto;
  String? talkto;
  String? isLanguage;
  String? isLoader;
  String? isDisqus;
  String? disqus;
  String? guestCheckout;
  String? currencyFormat;
  String? withdrawFee;
  String? withdrawCharge;
  String? shippingCost;
  String? mailDriver;
  String? mailHost;
  String? mailPort;
  String? mailEncryption;
  String? mailUser;
  String? mailPass;
  String? fromEmail;
  String? fromName;
  String? isSmtp;
  String? isComment;
  String? isCurrency;
  String? isAffilate;
  String? affilateCharge;
  String? affilateBanner;
  String? fixedCommission;
  String? percentageCommission;
  String? multipleShipping;
  String? multiplePackaging;
  String? vendorShipInfo;
  String? regVendor;
  String? footerColor;
  String? copyrightColor;
  String? copyright;
  String? isAdminLoader;
  String? isVerificationEmail;
  String? wholesell;
  String? isCapcha;
  String? capchaSecretKey;
  String? capchaSiteKey;
  String? errorBanner404;
  String? errorBanner500;
  String? isPopup;
  String? popupBackground;
  String? breadcrumbBanner;
  String? invoiceLogo;
  String? userImage;
  String? vendorColor;
  String? isSecure;
  String? isReport;
  String? footerLogo;
  String? showStock;
  String? isMaintain;
  String? headerColor;
  String? maintainText;
  String? isBuyNow;
  String? version;
  String? affilateProduct;
  String? verifyProduct;
  String? pageCount;
  String? flashCount;
  String? hotCount;
  String? newCount;
  String? saleCount;
  String? bestSellerCount;
  String? popularCount;
  String? topRatedCount;
  String? bigSaveCount;
  String? trendingCount;
  String? sellerProductCount;
  String? wishlistCount;
  String? vendorPageCount;
  String? minPrice;
  String? maxPrice;
  String? postCount;
  dynamic productPage;
  String? wishlistPage;
  String? isContactSeller;
  String? isDebug;
  String? decimalSeparator;
  String? thousandSeparator;
  String? isCookie;
  String? productAffilate;
  String? productAffilateBonus;
  String? isReward;
  String? rewardPoint;
  String? rewardDolar;
  String? physical;
  String? digital;
  String? license;
  String? affilite;
  String? partnerTitle;
  String? partnerText;
  String? dealTitle;
  String? dealDetails;
  String? dealTime;
  String? dealBackground;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['logo'] = logo;
    map['favicon'] = favicon;
    map['title'] = title;
    map['colors'] = colors;
    map['loader'] = loader;
    map['admin_loader'] = adminLoader;
    map['is_talkto'] = isTalkto;
    map['talkto'] = talkto;
    map['is_language'] = isLanguage;
    map['is_loader'] = isLoader;
    map['is_disqus'] = isDisqus;
    map['disqus'] = disqus;
    map['guest_checkout'] = guestCheckout;
    map['currency_format'] = currencyFormat;
    map['withdraw_fee'] = withdrawFee;
    map['withdraw_charge'] = withdrawCharge;
    map['shipping_cost'] = shippingCost;
    map['mail_driver'] = mailDriver;
    map['mail_host'] = mailHost;
    map['mail_port'] = mailPort;
    map['mail_encryption'] = mailEncryption;
    map['mail_user'] = mailUser;
    map['mail_pass'] = mailPass;
    map['from_email'] = fromEmail;
    map['from_name'] = fromName;
    map['is_smtp'] = isSmtp;
    map['is_comment'] = isComment;
    map['is_currency'] = isCurrency;
    map['is_affilate'] = isAffilate;
    map['affilate_charge'] = affilateCharge;
    map['affilate_banner'] = affilateBanner;
    map['fixed_commission'] = fixedCommission;
    map['percentage_commission'] = percentageCommission;
    map['multiple_shipping'] = multipleShipping;
    map['multiple_packaging'] = multiplePackaging;
    map['vendor_ship_info'] = vendorShipInfo;
    map['reg_vendor'] = regVendor;
    map['footer_color'] = footerColor;
    map['copyright_color'] = copyrightColor;
    map['copyright'] = copyright;
    map['is_admin_loader'] = isAdminLoader;
    map['is_verification_email'] = isVerificationEmail;
    map['wholesell'] = wholesell;
    map['is_capcha'] = isCapcha;
    map['capcha_secret_key'] = capchaSecretKey;
    map['capcha_site_key'] = capchaSiteKey;
    map['error_banner_404'] = errorBanner404;
    map['error_banner_500'] = errorBanner500;
    map['is_popup'] = isPopup;
    map['popup_background'] = popupBackground;
    map['breadcrumb_banner'] = breadcrumbBanner;
    map['invoice_logo'] = invoiceLogo;
    map['user_image'] = userImage;
    map['vendor_color'] = vendorColor;
    map['is_secure'] = isSecure;
    map['is_report'] = isReport;
    map['footer_logo'] = footerLogo;
    map['show_stock'] = showStock;
    map['is_maintain'] = isMaintain;
    map['header_color'] = headerColor;
    map['maintain_text'] = maintainText;
    map['is_buy_now'] = isBuyNow;
    map['version'] = version;
    map['affilate_product'] = affilateProduct;
    map['verify_product'] = verifyProduct;
    map['page_count'] = pageCount;
    map['flash_count'] = flashCount;
    map['hot_count'] = hotCount;
    map['new_count'] = newCount;
    map['sale_count'] = saleCount;
    map['best_seller_count'] = bestSellerCount;
    map['popular_count'] = popularCount;
    map['top_rated_count'] = topRatedCount;
    map['big_save_count'] = bigSaveCount;
    map['trending_count'] = trendingCount;
    map['seller_product_count'] = sellerProductCount;
    map['wishlist_count'] = wishlistCount;
    map['vendor_page_count'] = vendorPageCount;
    map['min_price'] = minPrice;
    map['max_price'] = maxPrice;
    map['post_count'] = postCount;
    map['product_page'] = productPage;
    map['wishlist_page'] = wishlistPage;
    map['is_contact_seller'] = isContactSeller;
    map['is_debug'] = isDebug;
    map['decimal_separator'] = decimalSeparator;
    map['thousand_separator'] = thousandSeparator;
    map['is_cookie'] = isCookie;
    map['product_affilate'] = productAffilate;
    map['product_affilate_bonus'] = productAffilateBonus;
    map['is_reward'] = isReward;
    map['reward_point'] = rewardPoint;
    map['reward_dolar'] = rewardDolar;
    map['physical'] = physical;
    map['digital'] = digital;
    map['license'] = license;
    map['affilite'] = affilite;
    map['partner_title'] = partnerTitle;
    map['partner_text'] = partnerText;
    map['deal_title'] = dealTitle;
    map['deal_details'] = dealDetails;
    map['deal_time'] = dealTime;
    map['deal_background'] = dealBackground;
    return map;
  }
}
