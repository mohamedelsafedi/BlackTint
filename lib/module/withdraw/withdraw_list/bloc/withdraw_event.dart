import 'package:flutter/material.dart';

abstract class WithdrawEvent {}

class InitEvent extends WithdrawEvent {
  BuildContext context;
  InitEvent(this.context);
}

class AddWithdrawEvent extends WithdrawEvent{}