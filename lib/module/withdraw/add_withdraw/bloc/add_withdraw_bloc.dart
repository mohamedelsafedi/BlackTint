import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:king_commerce/app_helper/enums.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/module/my_account/bloc/my_account_bloc.dart';
import 'package:king_commerce/module/my_account/bloc/my_account_event.dart' as Account;
import 'package:king_commerce/repositories/withdraw_repository.dart';
import 'package:king_commerce/utils/app_constant.dart';

import 'add_withdraw_event.dart';
import 'add_withdraw_state.dart';

class AddWithdrawBloc extends Bloc<AddWithdrawEvent, AddWithdrawState> {
  WithdrawRepository repository = WithdrawRepository();
  MyAccountBloc? myAccountBloc;

  List<TextEditingController> fields= [];
  GlobalKey<FormState> formKey=GlobalKey();

  AddWithdrawBloc() : super(AddWithdrawState().init()) {
    on<InitEvent>(_init);
    on<SetGatewayEvent>(_setGateway);
    on<SubmitWithdrawEvent>(_submitWithdraw);
  }

  @override
  Future<void> close() {
    repository.close();
    return super.close();
  }

  void _init(InitEvent event, Emitter<AddWithdrawState> emit) async {
    myAccountBloc = event.context.read<MyAccountBloc>();
    await getGateways(emit);
  }

  Future getGateways(Emitter<AddWithdrawState> emit) async {
    await repository.getPaymentGateways(
        onSuccess: (data) {
          emit(state.clone(gateways: data,pageState: PageState.Success));
        },
        onError: (data){
          emit(
            state.clone(
              pageState: PageState.Error,
            ),
          );
        }
    );
  }

  void _setGateway(SetGatewayEvent event, Emitter<AddWithdrawState> emit) {
    fields.clear();
    event.data.data!.map((e) => fields.add(TextEditingController())).toList();
    emit(state.clone(
      selectedGateway: event.data,
    ));
  }

  Future _submitWithdraw(SubmitWithdrawEvent event, Emitter<AddWithdrawState> emit) async {
    if(!formKey.currentState!.validate()) return;

    emit(state.clone(submitLoading: true));
    Map<String, String> body={};
    body[AppConstant.methods]=state.selectedGateway!.name!;
    for(int i=0;i<state.selectedGateway!.data!.length;i++){
      body[state.selectedGateway!.data![i].key!]=fields[i].text??'';
    }

    await repository.submitWithdraw(
        body: body,
        onSuccess: (data){
          myAccountBloc!.add(Account.InitEvent());
          backPage(data[AppConstant.data]);
        },
        onError: (data){
        }
    );
    emit(state.clone(submitLoading: false));
  }
}
