import 'package:country_pickers/country.dart';
import 'package:flutter/material.dart';

abstract class CheckoutEvent {}

class InitEvent extends CheckoutEvent {
  BuildContext context;

  InitEvent(this.context);
}
class ChangeTabEvent extends CheckoutEvent {
  int change;

  ChangeTabEvent(this.change);
}
class ChangeShippingTypeEvent extends CheckoutEvent {
  String type;
  ChangeShippingTypeEvent(this.type);
}
class ChangeShippingCountryEvent extends CheckoutEvent {
  Country country;
  ChangeShippingCountryEvent(this.country);
}
class ChangeShippingEvent extends CheckoutEvent {
  bool state;
  ChangeShippingEvent(this.state);
}
class ChangeHaveCouponEvent extends CheckoutEvent {}
class CheckCouponEvent extends CheckoutEvent {}
class PlaceOrderEvent extends CheckoutEvent {}