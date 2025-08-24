import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:king_commerce/app_helper/assets.dart';
import 'package:king_commerce/controllers/share_helper.dart';
import 'package:king_commerce/data/auth.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/module/my_account/data/option.dart';
import 'package:king_commerce/repositories/user_repository.dart';
import 'package:king_commerce/routes/app_pages.dart';
import 'package:king_commerce/utils/app_constant.dart';
import 'package:pull_to_refresh_flutter3/pull_to_refresh_flutter3.dart';

import 'my_account_event.dart';
import 'my_account_state.dart';

class MyAccountBloc extends Bloc<MyAccountEvent, MyAccountState> {
  UserRepository userRepository = UserRepository();
  RefreshController refreshController = RefreshController();

  List<Option> get options =>[
    Option(name: appLanguage().personal_details, icon: Assets.person,route: Routes.EDIT_PROFILE),
    Option(name: appLanguage().my_orders, icon: Assets.myOrder,route: Routes.ORDERS),
    Option(name: appLanguage().my_favourites, icon: Assets.favorite,route: Routes.FAVOURITE_PRODUCT),
    Option(name: appLanguage().order_tracking, icon: Assets.orderTracking,route: Routes.ORDER_TRACKING),
    Option(name: appLanguage().withdraw, icon: Assets.withdraw,route: Routes.WITHDRAW),
    Option(name: appLanguage().deposit, icon: Assets.deposit,route: Routes.DEPOSITS),
    Option(name: appLanguage().messages, icon: Assets.messages,route: Routes.MESSAGE),
    Option(name: appLanguage().transactions, icon: Assets.transaction,route: Routes.TRANSACTIONS),
    if(state.appSettings!.data!.isReward == '1')
      Option(name: appLanguage().reward, icon: Assets.reward,route: Routes.REWARD),
    Option(name: appLanguage().disputes, icon: Assets.dispute,route: Routes.DISPUTES,arguments: {AppConstant.page : Routes.DISPUTES}),
    Option(name: appLanguage().tickets, icon: Assets.tickets,route: Routes.DISPUTES,arguments: {AppConstant.page : appLanguage().tickets}),
    Option(name: appLanguage().settings, icon: Assets.settings,route: Routes.SETTINGS),
     Option(name: appLanguage().delete_account, icon: Assets.delete),
       
    Option(name: appLanguage().logout, icon: Assets.logout),
  ];
  
  MyAccountBloc() : super(MyAccountState().init()) {
    on<InitEvent>(_init);
    on<SetAuthData>(_setAuth);
    on<LogoutEvent>(_logOut);
    on<DeleteAccountEvent>(_deleteAccount); // ✅ جديد
  }

  @override
  Future<void> close() {
    userRepository.close();
    return super.close();
  }

  void _init(InitEvent event, Emitter<MyAccountState> emit) async {
    if(Auth.getAuth()!=null) await _getAuthUser();
  }

  FutureOr<void> _setAuth(SetAuthData event, Emitter<MyAccountState> emit) {
    emit(state.clone(auth: event.auth));
  }


  FutureOr<void> _logOut(LogoutEvent event, Emitter<MyAccountState> emit) {
    ShareHelper.logOut();
    emit(state.init());
  }

  Future _getAuthUser() async {
    await userRepository.getUser(
        enableShowError: false,
        onSuccess: (Auth auth){
          add(SetAuthData(auth));
        },
        onError: (Map<String,dynamic> data){
        }
    );
    refreshController.refreshCompleted();
  }

  Future<void> _deleteAccount(
      DeleteAccountEvent event, Emitter<MyAccountState> emit) async {
         ShareHelper.logOut();
        emit(state.init());
    // await userRepository.deleteAccount(
    //   onSuccess: (data) {
    //     ShareHelper.logOut();
    //     emit(state.init());
    //   },
    //   onError: (error) {
    //     // اعرض Snackbar أو Toast بالخطأ
    //   },
    // );
  }
}
