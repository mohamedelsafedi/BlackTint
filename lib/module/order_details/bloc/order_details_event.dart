import 'package:flutter/material.dart';

abstract class OrderDetailsEvent {}

class InitEvent extends OrderDetailsEvent {
  BuildContext context;
  InitEvent(this.context);
}