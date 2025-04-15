abstract class CategoryEvent {}

class InitEvent extends CategoryEvent {}
class ChangeCategoryEvent extends CategoryEvent {
  String url;
  int index;
  ChangeCategoryEvent(this.url,this.index);
}
class ChangeSubCategoryEvent extends CategoryEvent {
  String url;
  int index;
  ChangeSubCategoryEvent(this.url,this.index);
}