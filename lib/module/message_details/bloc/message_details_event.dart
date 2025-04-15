import 'package:flutter/material.dart';

abstract class MessageDetailsEvent {}

class InitEvent extends MessageDetailsEvent {
  BuildContext context;

  InitEvent(this.context);
}
class SendMessageEvent extends MessageDetailsEvent {}