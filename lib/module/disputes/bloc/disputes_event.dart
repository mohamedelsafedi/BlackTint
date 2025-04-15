import 'package:flutter/material.dart';

abstract class DisputesEvent {}

class InitEvent extends DisputesEvent {
  BuildContext context;
  InitEvent(this.context);
}

class DeleteEvent extends DisputesEvent {
  int index;
  DeleteEvent(this.index);
}

class SendNewDataEvent extends DisputesEvent {
  Map<String,String> body;

  SendNewDataEvent(this.body);
}