import 'package:flutter/src/widgets/framework.dart';

abstract class AllProductsEvent {}

class InitEvent extends AllProductsEvent {
  BuildContext context;
  InitEvent(this.context);
}
class RefreshData extends AllProductsEvent {}
class LoadMoreData extends AllProductsEvent {}