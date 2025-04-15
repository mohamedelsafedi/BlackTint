import 'package:king_commerce/app_helper/api_client.dart';
import 'package:king_commerce/app_helper/enums.dart';
import 'package:king_commerce/app_helper/extensions.dart';
import 'package:king_commerce/data/banners.dart';
import 'package:king_commerce/data/blogs.dart';
import 'package:king_commerce/data/partner.dart';
import 'package:king_commerce/data/products.dart';
import 'package:king_commerce/module/home_page/data/Sliders.dart';
import 'package:king_commerce/module/home_page/data/arrival.dart';
import 'package:king_commerce/module/home_page/data/topic_banner.dart';
import 'package:king_commerce/module/home_page/data/deal.dart';
import 'package:king_commerce/utils/url.dart';

class HomeRepository{
  ApiClient apiClient = ApiClient();

  void close(){
    apiClient.close();
  }

  Future getSlider({required Function(Sliders) onSuccess,required Function(Map<String,dynamic>) onError}) async {
    await apiClient.Request(
      url: URL.sliders,
      withAuth: false,
      onSuccess: (Map<String,dynamic> data) {
        Sliders sliders = Sliders.fromJson(data);
        onSuccess(sliders);
      },
      onError: (Map<String,dynamic> data) {
        onError(data);
      }
    );
  }

  Future getArrival({required Function(Arrival) onSuccess,required Function(Map<String,dynamic>) onError}) async {
    await apiClient.Request(
      url: URL.arrival,
      withAuth: false,
      onSuccess: (Map<String,dynamic> data) {
        Arrival arrival = Arrival.fromJson(data);
        onSuccess(arrival);
      },
      onError: (Map<String,dynamic> data) {
        onError(data);
      }
    );
  }

  Future getDealOfTheDay({required Function(Deal) onSuccess,required Function(Map<String,dynamic>) onError}) async {
    await apiClient.Request(
      url: URL.dealOfTheDay,
      withAuth: false,
      onSuccess: (Map<String,dynamic> data) {
        Deal deal = Deal.fromJson(data);
        onSuccess(deal);
      },
      onError: (Map<String,dynamic> data) {
        onError(data);
      }
    );
  }

  Future getProducts({required ProductHighlight highlight, required Function(Products) onSuccess,required Function(Map<String,dynamic>) onError}) async {
    await apiClient.Request(
      url: URL.allProducts(highlight: highlight.getKey),
      withAuth: false,
      onSuccess: (Map<String,dynamic> data) {
        Products products = Products.fromJson(data);
        onSuccess(products);
      },
      onError: (Map<String,dynamic> data) {
        onError(data);
      }
    );
  }

  Future getBanners({required Function(Banners) onSuccess,required Function(Map<String,dynamic>) onError}) async {
    await apiClient.Request(
      url: URL.largeBanner,
      withAuth: false,
      onSuccess: (Map<String,dynamic> data) {
        Banners banners = Banners.fromJson(data);
        onSuccess(banners);
      },
      onError: (Map<String,dynamic> data) {
        onError(data);
      }
    );
  }

  Future getTopicBanners({required String url,required Function(TopicBanners) onSuccess,required Function(Map<String,dynamic>) onError}) async {
    await apiClient.Request(
      url: url,
      withAuth: false,
      onSuccess: (Map<String,dynamic> data) {
        TopicBanners banners = TopicBanners.fromJson(data);
        onSuccess(banners);
      },
      onError: (Map<String,dynamic> data) {
        onError(data);
      }
    );
  }

  Future getPartners({required Function(Partner) onSuccess,required Function(Map<String,dynamic>) onError}) async {
    await apiClient.Request(
      url: URL.partners,
      withAuth: false,
      onSuccess: (Map<String,dynamic> data) {
        Partner partners = Partner.fromJson(data);
        onSuccess(partners);
      },
      onError: (Map<String,dynamic> data) {
        onError(data);
      }
    );
  }

  Future getLatestBlogs({required Function(Blogs) onSuccess,required Function(Map<String,dynamic>) onError}) async {
    await apiClient.Request(
      url: '${URL.blogs}?type=latest',
      withAuth: false,
      onSuccess: (Map<String,dynamic> data) {
        Blogs blogs = Blogs.fromJson(data);
        onSuccess(blogs);
      },
      onError: (Map<String,dynamic> data) {
        onError(data);
      }
    );
  }
}