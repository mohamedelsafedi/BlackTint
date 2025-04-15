import 'package:king_commerce/app_helper/enums.dart';
import 'package:king_commerce/data/banners.dart';
import 'package:king_commerce/data/blogs.dart';
import 'package:king_commerce/data/partner.dart';
import 'package:king_commerce/data/products.dart';
import 'package:king_commerce/module/home_page/data/Sliders.dart';
import 'package:king_commerce/module/home_page/data/arrival.dart';
import 'package:king_commerce/module/home_page/data/deal.dart';
import 'package:king_commerce/module/home_page/data/topic_banner.dart';

import '../../../data/category.dart';

class HomePageState {
  Sliders? sliders;
  Arrival? arrival;
  PageState? state;
  String? message;
  Products? newArrivalProducts;
  Products? trendingProducts;
  Products? bestSellingProducts;
  Products? popularProducts;
  Banners? banners;
  TopicBanners? topBanner;
  TopicBanners? bottomBanner;
  Partner? partners;
  Blogs? blogs;
  Deal? deal;
  Category? categories;

  HomePageState(
      {this.sliders,
      this.state = PageState.Loading,
      this.message,
      this.arrival,
      this.newArrivalProducts,
      this.trendingProducts,
      this.bestSellingProducts,
      this.popularProducts,
      this.banners,
      this.topBanner,
      this.bottomBanner,
      this.blogs,
      this.deal,
      this.partners,
      this.categories
      });

  HomePageState init() {
    return HomePageState();
  }

  HomePageState copyWith(
      {String? message,
      PageState? state,
      Sliders? sliders,
      Arrival? arrival,
      Products? newArrivalProducts,
      Products? trendingProducts,
      Products? bestSellingProducts,
      Products? popularProducts,
      Banners? banners,
      TopicBanners? topBanner,
        TopicBanners? bottomBanner,
      Blogs? blogs,
      Deal? deal,
      Partner? partners,
      Category? categories
      }) {
    return HomePageState(
      state: state ?? this.state,
      sliders: sliders ?? this.sliders,
      message: message ?? this.message,
      arrival: arrival ?? this.arrival,
      newArrivalProducts: newArrivalProducts ?? this.newArrivalProducts,
      trendingProducts: trendingProducts ?? this.trendingProducts,
      bestSellingProducts: bestSellingProducts ?? this.bestSellingProducts,
      popularProducts: popularProducts ?? this.popularProducts,
      banners: banners ?? this.banners,
      topBanner: topBanner ?? this.topBanner,
      bottomBanner: bottomBanner ?? this.bottomBanner,
      blogs: blogs ?? this.blogs,
      deal: deal ?? this.deal,
      partners: partners ?? this.partners,
      categories: categories ?? this.categories,
    );
  }
}
