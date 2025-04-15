import 'package:king_commerce/app_helper/enums.dart';
import 'package:king_commerce/module/reward/reward_list/data/rewards.dart';

class RewardState {
  Rewards? rewards;
  PageState? pageState;
  bool newDataDialogLoading;


  RewardState({this.rewards, this.pageState = PageState.Loading,this.newDataDialogLoading = false});

  RewardState init() {
    return RewardState();
  }

  RewardState clone({Rewards? rewards,PageState? pageState,bool? newDataDialogLoading}) {
    return RewardState(
      rewards: rewards ?? this.rewards,
      pageState: pageState ?? this.pageState,
      newDataDialogLoading: newDataDialogLoading ?? this.newDataDialogLoading
    );
  }
}
