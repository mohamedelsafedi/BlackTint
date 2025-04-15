import 'package:king_commerce/data/product_details.dart';

abstract class CartEvent {}

class InitEvent extends CartEvent {}
class UpdateUserEvent extends CartEvent {}
class ClearAllEvent extends CartEvent {}
class RefreshEvent extends CartEvent {}
class AddToCartEvent extends CartEvent {
  ProductDetailsData product;

  AddToCartEvent(this.product);
}

class UpdateCartEvent extends CartEvent {
  int index, idx,change;

  UpdateCartEvent(this.index, this.idx, this.change);
}