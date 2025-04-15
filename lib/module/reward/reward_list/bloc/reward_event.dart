import 'package:flutter/material.dart';

abstract class RewardEvent {}

class InitEvent extends RewardEvent {
  BuildContext context;
  InitEvent(this.context);
}

class AddRewardEvent extends RewardEvent{}