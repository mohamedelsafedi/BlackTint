import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:king_commerce/app_helper/enums.dart';
import 'package:king_commerce/data/category.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/repositories/category_repository.dart';

import 'category_event.dart';
import 'category_state.dart';

class CategoryBloc extends Bloc<CategoryEvent, CategoryState> {
  CategoryRepository repository = CategoryRepository();

  CategoryBloc() : super(CategoryState().init()) {
    on<InitEvent>(_init);
    on<ChangeCategoryEvent>(_changeCategory);
    on<ChangeSubCategoryEvent>(_changeChildCategory);
  }
  @override
  Future<void> close() {
    repository.close();
    return super.close();
  }

  void _init(InitEvent event, Emitter<CategoryState> emit) async {
    getCategory();
  }

  Future getCategory() async {
    await repository.getCategory(
        onSuccess: (Category data){
          emit(state.clone(category: data));
          getSubCategory(data.data![0].subcategories!);
        },
        onError: (data){
          emit(
            state.clone(
              state: PageState.Error,
              message: appLanguage().somethingWentWrong,
            ),
          );
        }
    );
  }

  Future getSubCategory(String url) async {
    if(state.category!.data![state.selectedCategory].subcategory!=null && state.category!.data![state.selectedCategory].subcategory!.isNotEmpty){
      emit(state.clone(selectedChildCategory: 0));
      return;
    }
    await repository.getSubCategory(
      url: url,
      onSuccess: (List<Subcategory> data){
        CategoryData cat = state.category!.data![state.selectedCategory];
        cat.subcategory = data;
        state.category!.data![state.selectedCategory] = cat;
        emit(state.clone(category: state.category));
      },
      onError: (data){
        emit(
          state.clone(
            state: PageState.Error,
            message: appLanguage().somethingWentWrong,
          ),
        );
      }
    );
  }

  Future getChildCategory(String url) async {
    if(state.category!.data![state.selectedCategory].subcategory![state.selectedChildCategory].childCategory!=null && state.category!.data![state.selectedCategory].subcategory![state.selectedChildCategory].childCategory!.isNotEmpty){
      return;
    }
    await repository.getChildCategory(
      url: url,
      onSuccess: (List<ChildCategory> data){
        CategoryData cat = state.category!.data![state.selectedCategory];
        cat.subcategory![state.selectedChildCategory].childCategory = data;
        state.category!.data![state.selectedCategory] = cat;
        emit(state.clone(category: state.category));
      },
      onError: (data){
        emit(
          state.clone(
            state: PageState.Error,
            message: appLanguage().somethingWentWrong,
          ),
        );
      }
    );
  }

  Future _changeCategory(ChangeCategoryEvent event, Emitter<CategoryState> emit) async {
    emit(state.clone(selectedCategory: event.index));
    getSubCategory(event.url);
  }

  Future _changeChildCategory(ChangeSubCategoryEvent event, Emitter<CategoryState> emit) async {
    emit(state.clone(selectedChildCategory: event.index));
    getChildCategory(event.url);
  }
}
