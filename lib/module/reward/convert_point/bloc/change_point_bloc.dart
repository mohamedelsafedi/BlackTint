import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:king_commerce/Widgets/show_message.dart';
import 'package:king_commerce/app_helper/extensions.dart';
import 'package:king_commerce/config/dependency.dart';
import 'package:king_commerce/data/auth.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/repositories/reward_repository.dart';
import 'package:king_commerce/utils/app_constant.dart';

import 'change_point_event.dart';
import 'change_point_state.dart';

class ChangePointBloc extends Bloc<ChangePointEvent, ChangePointState> {
  RewardRepository repository = RewardRepository();
  TextEditingController point = TextEditingController();
  TextEditingController amount = TextEditingController(text: '\$0');

  GlobalKey<FormState> formKey=GlobalKey();

  ChangePointBloc() : super(ChangePointState().init()) {
    on<InitEvent>(_init);
    on<SubmitPointEvent>(_submitWithdraw);
  }

  @override
  Future<void> close() {
    repository.close();
    return super.close();
  }

  void _init(InitEvent event, Emitter<ChangePointState> emit) async {
    double ratio = state.appSettings!.data!.rewardDolar!.toDouble / state.appSettings!.data!.rewardPoint!.toDouble;
    point.addListener(() {
      if(point.text.isNotEmpty && state.appSettings!.data!.rewardPoint!.toDouble <= point.text.toDouble){
        amount.text = '\$${point.text.toDouble * ratio}';
      } else {
        amount.text = '\$0';
      }
    });
  }


  FutureOr<void> _submitWithdraw(SubmitPointEvent event, Emitter<ChangePointState> emit) async {
    if(!formKey.currentState!.validate()) return;

    emit(state.clone(submitLoading: true));
    Map<String, String> body={};
    body[AppConstant.reward_point]=point.text;

    await repository.convertPoint(
        body: body,
        onSuccess: (data){
          state.auth!.data!.user!.reword = (state.auth!.data!.user!.reword!.toDouble - point.text.toDouble).toString();
          instance.registerSingleton<Auth>(state.auth!);
          backPage();
          SuccessMessage(message: data[AppConstant.data]);
        },
        onError: (data){
        }
    );
    emit(state.clone(submitLoading: false));
  }

}
