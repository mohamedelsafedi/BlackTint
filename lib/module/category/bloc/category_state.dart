import 'package:king_commerce/app_helper/enums.dart';
import 'package:king_commerce/data/category.dart';

class CategoryState {
  Category? category;
  PageState? state;
  String? message;
  int selectedCategory;
  int selectedChildCategory;


  CategoryState({this.category,this.state,this.message,this.selectedCategory = 0, this.selectedChildCategory=0});

  CategoryState init() {
    return CategoryState();
  }

  CategoryState clone({Category? category,PageState? state,String? message,int? selectedCategory,int? selectedChildCategory}) {
    return CategoryState(
      category: category ?? this.category,
      state: state ?? this.state,
      message: message ?? this.message,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      selectedChildCategory: selectedChildCategory ?? this.selectedChildCategory
    );
  }
}
