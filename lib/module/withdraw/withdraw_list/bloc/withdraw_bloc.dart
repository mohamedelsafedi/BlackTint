import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:king_commerce/app_helper/enums.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/module/withdraw/withdraw_list/data/withdraw.dart';
import 'package:king_commerce/repositories/withdraw_repository.dart';
import 'package:king_commerce/routes/app_pages.dart';

import 'withdraw_event.dart';
import 'withdraw_state.dart';

class WithdrawBloc extends Bloc<WithdrawEvent, WithdrawState> {
  WithdrawRepository repository = WithdrawRepository();

  WithdrawBloc() : super(WithdrawState().init()) {
    on<InitEvent>(_init);
    on<AddWithdrawEvent>(_addWithdraw);
  }

  @override
  Future<void> close() {
    repository.close();
    return super.close();
  }

  void _init(InitEvent event, Emitter<WithdrawState> emit) async {
    await getWithdraws(emit);
  }

  Future getWithdraws(Emitter<WithdrawState> emit) async {
    await repository.getWithdraws(
        onSuccess: (data) {
          emit(state.clone(withdraw: data,pageState: PageState.Success));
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

  FutureOr<void> _addWithdraw(AddWithdrawEvent event, Emitter<WithdrawState> emit) async {
    var data = await goToPage(Routes.ADD_WITHDRAW);
    if(data!=null){
      try{
        state.withdraw!.data = [WithdrawData.fromJson(data), ...state.withdraw!.data!];
        emit(state.clone());
      } catch(e) {}
    }
  }
}
