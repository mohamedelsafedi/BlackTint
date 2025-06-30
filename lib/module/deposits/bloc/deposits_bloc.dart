import 'dart:async';
import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:king_commerce/app_helper/enums.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/repositories/deposit_repository.dart';
import 'package:king_commerce/routes/app_pages.dart';
import 'package:king_commerce/utils/app_constant.dart';

import 'deposits_event.dart';
import 'deposits_state.dart';

class DepositsBloc extends Bloc<DepositsEvent, DepositsState> {
  DepositRepository repository = DepositRepository();

  DepositsBloc() : super(DepositsState().init()) {
    on<InitEvent>(_init);
    on<AddDepositEvent>(_addDeposit);
  }

  @override
  Future<void> close() {
    repository.close();
    return super.close();
  }

  void _init(InitEvent event, Emitter<DepositsState> emit) async {
    emit(state.clone(pageState: PageState.Loading));
    await getDeposits(emit);
  }

  Future getDeposits(Emitter<DepositsState> emit) async {
    await repository.getDeposits(
        onSuccess: (data) {
          emit(state.clone(deposits: data,pageState: PageState.Success));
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

  Future _addDeposit(AddDepositEvent event, Emitter<DepositsState> emit) async {
    emit(state.clone(addDepositLoading: true));
    await repository.addDeposits(
      body: event.body,
      onSuccess: (data) async {
        emit(state.clone(addDepositLoading: false));
        backPage();
        goForPayment(data[AppConstant.data]);
      },
      onError: (data){
        emit(state.clone(addDepositLoading: false));
      }
    );
  }

  Future goForPayment(String url) async {
    log("Deposit to: ${url}");
    var response = await goToPage(Routes.PAYMENT_PAGE, arguments: {
      AppConstant.url:url, //AppConstant.url:url,
    });
    add(InitEvent());
  }
}
