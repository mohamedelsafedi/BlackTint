import 'package:flutter/src/widgets/framework.dart';

abstract class SearchProductsEvent {}

class InitEvent extends SearchProductsEvent {
  BuildContext context;
  InitEvent(this.context);
}

class SearchEvent extends SearchProductsEvent {}