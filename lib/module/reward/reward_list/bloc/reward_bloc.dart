import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:king_commerce/app_helper/enums.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/repositories/reward_repository.dart';
import 'package:king_commerce/routes/app_pages.dart';

import 'reward_event.dart';
import 'reward_state.dart';

class RewardBloc extends Bloc<RewardEvent, RewardState> {
  RewardRepository repository = RewardRepository();

  RewardBloc() : super(RewardState().init()) {
    on<InitEvent>(_init);
    on<AddRewardEvent>(_addWithdraw);
  }

  @override
  Future<void> close() {
    repository.close();
    return super.close();
  }

  void _init(InitEvent event, Emitter<RewardState> emit) async {
    await getWithdraws(emit);
  }

  Future getWithdraws(Emitter<RewardState> emit) async {
    await repository.getRewards(
        onSuccess: (data) {
          emit(state.clone(rewards: data,pageState: PageState.Success));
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

  FutureOr<void> _addWithdraw(AddRewardEvent event, Emitter<RewardState> emit) async {
    goToPage(Routes.CONVERT_POINT);
  }
}
