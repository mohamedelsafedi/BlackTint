import 'package:flutter/material.dart';

abstract class TicketDetailsEvent {}

class InitEvent extends TicketDetailsEvent {
  BuildContext context;

  InitEvent(this.context);
}
class SendMessageEvent extends TicketDetailsEvent {}