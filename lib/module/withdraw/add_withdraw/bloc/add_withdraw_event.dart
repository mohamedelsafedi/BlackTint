import 'package:flutter/material.dart';
import 'package:king_commerce/module/withdraw/add_withdraw/data/gateways.dart';

abstract class AddWithdrawEvent {}

class InitEvent extends AddWithdrawEvent {
  BuildContext context;
  InitEvent(this.context);
}
class SubmitWithdrawEvent extends AddWithdrawEvent {}

class SetGatewayEvent extends AddWithdrawEvent {
  GatewayData data;

  SetGatewayEvent(this.data);
}