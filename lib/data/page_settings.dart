import 'package:king_commerce/config/dependency.dart';

class PageSettings {
  PageSettings({
    this.status,
    this.data,
    this.error,
  });

  PageSettings.fromJson(dynamic json) {
    status = json['status'];
    data = json['data'] != null ? PageData.fromJson(json['data']) : null;
    if (json['error'] != null) {
      error = [];
      json['error'].forEach((v) {
        error?.add(v);
      });
    }
  }
  bool? status;
  PageData? data;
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

  static PageSettings? getData() {
    try {
      return instance.get<PageSettings>();
    } catch (e) {
      return null;
    }
  }
}

class PageData {
  PageData({
    this.id,
    this.contactEmail,
    this.street,
    this.phone,
    this.fax,
    this.email,
    this.site,
    this.bestSellerBanner,
    this.bestSellerBannerLink,
    this.bigSaveBanner,
    this.bigSaveBannerLink,
    this.bestSellerBanner1,
    this.bestSellerBannerLink1,
    this.bigSaveBanner1,
    this.bigSaveBannerLink1,
    this.bigSaveBannerSubtitle,
    this.bigSaveBannerTitle,
    this.bigSaveBannerText,
    this.rightbanner1,
    this.rightbanner2,
    this.rightbannerlink1,
    this.rightbannerlink2,
    this.home,
    this.blog,
    this.faq,
    this.contact,
    this.category,
    this.arrivalSection,
    this.ourServices,
    this.slider,
    this.partner,
    this.topBigTrending,
    this.topBanner,
    this.largeBanner,
    this.bottomBanner,
    this.bestSelling,
    this.newsletter,
  });

  PageData.fromJson(dynamic json) {
    id = json['id']?.toString() ?? '';
    contactEmail = json['contact_email']?.toString() ?? '';
    street = json['street']?.toString() ?? '';
    phone = json['phone']?.toString() ?? '';
    fax = json['fax']?.toString() ?? '';
    email = json['email']?.toString() ?? '';
    site = json['site']?.toString() ?? '';
    bestSellerBanner = json['best_seller_banner']?.toString() ?? '';
    bestSellerBannerLink = json['best_seller_banner_link']?.toString() ?? '';
    bigSaveBanner = json['big_save_banner']?.toString() ?? '';
    bigSaveBannerLink = json['big_save_banner_link']?.toString() ?? '';
    bestSellerBanner1 = json['best_seller_banner1']?.toString() ?? '';
    bestSellerBannerLink1 = json['best_seller_banner_link1']?.toString() ?? '';
    bigSaveBanner1 = json['big_save_banner1']?.toString() ?? '';
    bigSaveBannerLink1 = json['big_save_banner_link1']?.toString() ?? '';
    bigSaveBannerSubtitle = json['big_save_banner_subtitle']?.toString() ?? '';
    bigSaveBannerTitle = json['big_save_banner_title']?.toString() ?? '';
    bigSaveBannerText = json['big_save_banner_text']?.toString() ?? '';
    rightbanner1 = json['rightbanner1']?.toString() ?? '';
    rightbanner2 = json['rightbanner2']?.toString() ?? '';
    rightbannerlink1 = json['rightbannerlink1']?.toString() ?? '';
    rightbannerlink2 = json['rightbannerlink2']?.toString() ?? '';
    home = json['home']?.toString() ?? '';
    blog = json['blog']?.toString() ?? '';
    faq = json['faq']?.toString() ?? '';
    contact = json['contact']?.toString() ?? '';
    category = json['category']?.toString() ?? '';
    arrivalSection = json['arrival_section']?.toString() ?? '';
    ourServices = json['our_services']?.toString() ?? '';
    slider = json['slider']?.toString() ?? '';
    partner = json['partner']?.toString() ?? '';
    topBigTrending = json['top_big_trending']?.toString() ?? '';
    topBanner = json['top_banner']?.toString() ?? '';
    largeBanner = json['large_banner']?.toString() ?? '';
    bottomBanner = json['bottom_banner']?.toString() ?? '';
    bestSelling = json['best_selling']?.toString() ?? '';
    newsletter = json['newsletter']?.toString() ?? '';
  }
  String? id;
  String? contactEmail;
  String? street;
  String? phone;
  String? fax;
  String? email;
  String? site;
  String? bestSellerBanner;
  String? bestSellerBannerLink;
  String? bigSaveBanner;
  String? bigSaveBannerLink;
  String? bestSellerBanner1;
  String? bestSellerBannerLink1;
  String? bigSaveBanner1;
  String? bigSaveBannerLink1;
  String? bigSaveBannerSubtitle;
  String? bigSaveBannerTitle;
  String? bigSaveBannerText;
  String? rightbanner1;
  String? rightbanner2;
  String? rightbannerlink1;
  String? rightbannerlink2;
  String? home;
  String? blog;
  String? faq;
  String? contact;
  String? category;
  String? arrivalSection;
  String? ourServices;
  String? slider;
  String? partner;
  String? topBigTrending;
  String? topBanner;
  String? largeBanner;
  String? bottomBanner;
  String? bestSelling;
  String? newsletter;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['contact_email'] = contactEmail;
    map['street'] = street;
    map['phone'] = phone;
    map['fax'] = fax;
    map['email'] = email;
    map['site'] = site;
    map['best_seller_banner'] = bestSellerBanner;
    map['best_seller_banner_link'] = bestSellerBannerLink;
    map['big_save_banner'] = bigSaveBanner;
    map['big_save_banner_link'] = bigSaveBannerLink;
    map['best_seller_banner1'] = bestSellerBanner1;
    map['best_seller_banner_link1'] = bestSellerBannerLink1;
    map['big_save_banner1'] = bigSaveBanner1;
    map['big_save_banner_link1'] = bigSaveBannerLink1;
    map['big_save_banner_subtitle'] = bigSaveBannerSubtitle;
    map['big_save_banner_title'] = bigSaveBannerTitle;
    map['big_save_banner_text'] = bigSaveBannerText;
    map['rightbanner1'] = rightbanner1;
    map['rightbanner2'] = rightbanner2;
    map['rightbannerlink1'] = rightbannerlink1;
    map['rightbannerlink2'] = rightbannerlink2;
    map['home'] = home;
    map['blog'] = blog;
    map['faq'] = faq;
    map['contact'] = contact;
    map['category'] = category;
    map['arrival_section'] = arrivalSection;
    map['our_services'] = ourServices;
    map['slider'] = slider;
    map['partner'] = partner;
    map['top_big_trending'] = topBigTrending;
    map['top_banner'] = topBanner;
    map['large_banner'] = largeBanner;
    map['bottom_banner'] = bottomBanner;
    map['best_selling'] = bestSelling;
    map['newsletter'] = newsletter;
    return map;
  }
}
