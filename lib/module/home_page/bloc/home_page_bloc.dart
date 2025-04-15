import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:king_commerce/app_helper/enums.dart';
import 'package:king_commerce/data/partner.dart';
import 'package:king_commerce/data/products.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/repositories/category_repository.dart';
import 'package:king_commerce/repositories/home_repository.dart';
import 'package:pull_to_refresh_flutter3/pull_to_refresh_flutter3.dart';

import '../../../utils/url.dart';
import 'home_page_event.dart';
import 'home_page_state.dart';

class HomePageBloc extends Bloc<HomePageEvent, HomePageState> {
  HomeRepository repository = HomeRepository();
  CategoryRepository categoryRepository = CategoryRepository();
  RefreshController refreshController = RefreshController();

  HomePageBloc() : super(HomePageState()) {
    on<InitHomeEvent>(_init);
  }

  @override
  Future<void> close() async{
    repository.close();
    categoryRepository.close();
    refreshController.dispose();
    super.close();
  }

  void _init(InitHomeEvent event, Emitter<HomePageState> emit) async {
    getAllKindsOfProducts();
  }



  Future getSlider() async {
    await repository.getSlider(
      onSuccess: (data) {
        emit(state.copyWith(sliders: data));
      },
      onError: (data){
        emit(
          state.copyWith(
            state: PageState.Error,
            message: appLanguage().somethingWentWrong
          ),
        );
      }
    );
  }

  Future getArrival() async {
    await repository.getArrival(
      onSuccess: (data) {
        emit(state.copyWith(arrival: data));
      },
      onError: (data){
        emit(
          state.copyWith(
            state: PageState.Error,
            message: appLanguage().somethingWentWrong
          ),
        );
      }
    );
  }

  Future getDeal() async {
    await repository.getDealOfTheDay(
      onSuccess: (data) {
        emit(state.copyWith(deal: data));
      },
      onError: (data){
        emit(
          state.copyWith(
            state: PageState.Error,
            message: appLanguage().somethingWentWrong
          ),
        );
      }
    );
  }

  Future getAllKindsOfProducts() async {
    getSlider();
    getArrival();
    getProducts(
      highlight: ProductHighlight.newArrival,
      onSuccess: (data){
        emit(state.copyWith(newArrivalProducts: data));
      }
    );
    getProducts(
        highlight: ProductHighlight.trending,
        onSuccess: (data){
          emit(state.copyWith(trendingProducts: data));
        }
    );
    getProducts(
        highlight: ProductHighlight.bestSelling,
        onSuccess: (data){
          emit(state.copyWith(bestSellingProducts: data));
        }
    );
    getProducts(
        highlight: ProductHighlight.popular,
        onSuccess: (data){
          emit(state.copyWith(popularProducts: data));
        }
    );
    getBanners();
    getCategories();
    getDeal();
    //getTopBanners();
    //getBottomBanners();
    await getPartners();
    await getLatestBlogs();
    refreshController.refreshCompleted();
    refreshController.loadComplete();
  }

  Future getProducts({required ProductHighlight highlight,required Function(Products) onSuccess}) async {
    await repository.getProducts(
      highlight: highlight,
      onSuccess: onSuccess,
      onError: (data){
        emit(
          state.copyWith(
            state: PageState.Error,
            message: appLanguage().somethingWentWrong
          ),
        );
      }
    );
  }

  Future getBanners() async {
    await repository.getBanners(
      onSuccess: (data){
        emit(state.copyWith(banners: data));
      },
      onError: (data){
        emit(
          state.copyWith(
            state: PageState.Error,
            message: appLanguage().somethingWentWrong
          ),
        );
      }
    );
  }


  Future getTopBanners() async {
    await repository.getTopicBanners(
      url: URL.topBanner,
      onSuccess: (data){
        emit(state.copyWith(topBanner: data));
      },
      onError: (data){
        emit(
          state.copyWith(
            state: PageState.Error,
            message: appLanguage().somethingWentWrong
          ),
        );
      }
    );
  }

  Future getBottomBanners() async {
    await repository.getTopicBanners(
      url: URL.bottomBanner,
      onSuccess: (data){
        emit(state.copyWith(bottomBanner: data));
      },
      onError: (data){
        emit(
          state.copyWith(
            state: PageState.Error,
            message: appLanguage().somethingWentWrong
          ),
        );
      }
    );
  }


  Future getCategories() async {
    await categoryRepository.getCategory(
      onSuccess: (data){
        emit(state.copyWith(categories: data));
      },
      onError: (data){
        emit(
          state.copyWith(
            state: PageState.Error,
            message: appLanguage().somethingWentWrong
          ),
        );
      }
    );
  }

  Future getPartners() async {
    await repository.getPartners(
      onSuccess: (Partner data){
        emit(state.copyWith(partners: data));
      },
      onError: (data){
        emit(
          state.copyWith(
            state: PageState.Error,
            message: appLanguage().somethingWentWrong,
          ),
        );
      }
    );
  }

  Future getLatestBlogs() async {
    await repository.getLatestBlogs(
      onSuccess: (data){
        emit(state.copyWith(blogs: data));
      },
      onError: (data){
        emit(
          state.copyWith(
            state: PageState.Error,
            message: appLanguage().somethingWentWrong,
          ),
        );
      }
    );
  }


}
