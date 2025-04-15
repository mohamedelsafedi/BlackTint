import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:king_commerce/app_helper/enums.dart';
import 'package:king_commerce/data/auth.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/module/my_account/bloc/my_account_bloc.dart';
import 'package:king_commerce/module/my_account/bloc/my_account_event.dart' as MyAccountEvent;
import 'package:king_commerce/module/product_details/bloc/product_details_bloc.dart';
import 'package:king_commerce/module/product_details/bloc/product_details_event.dart' as ProductDetails;
import 'package:king_commerce/repositories/auth_repository.dart';
import 'package:king_commerce/routes/app_pages.dart';
import 'package:king_commerce/utils/app_constant.dart';

import 'sign_in_event.dart';
import 'sign_in_state.dart';

class SignInBloc extends Bloc<SignInEvent, SignInState> {
  var arguments;
  AuthRepository repository = AuthRepository();

  GlobalKey<FormState> formKey = GlobalKey();
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();

  MyAccountBloc? myAccountBloc;


  SignInBloc() : super(SignInState().init()) {
    on<InitEvent>(_init);
    on<RememberMe>(_changeRemember);
    on<SubmitData>(_submitData);
  }

  @override
  Future<void> close() {
    repository.close();
    return super.close();
  }

  void _init(InitEvent event, Emitter<SignInState> emit) async {
    if (kDebugMode) {
      email.text = 'user@gmail.com';
      password.text = '1234';
    }
    arguments = settings(event.context).arguments;
    if(arguments!=null) {
      myAccountBloc = event.context.read<MyAccountBloc>();
    }
    emit(state.clone());
  }

  Future _changeRemember(RememberMe event, Emitter<SignInState> emit) async {
    emit(state.clone(rememberMe: event.value));
  }

  Future _submitData(SubmitData event, Emitter<SignInState> emit) async {
    if(!formKey.currentState!.validate()) return;
    emit(state.clone(state: PageState.Loading));
    await repository.postSignIn(
      body: <String,dynamic>{
        AppConstant.email: email.text,
        AppConstant.password: password.text,
      },
      onSuccess: (data) {
        if(arguments!=null){
          myAccountBloc!.add(MyAccountEvent.SetAuthData(data));
          checkArgumentsAfterLogin(data);
        } else {
          goAndRemoveAllPages(Routes.MAIN_PAGE);
        }
      },
      onError: (data) {
      },
    );
    emit(state.clone(state: PageState.Success));
  }

  void checkArgumentsAfterLogin(Auth data) {
    if(arguments[AppConstant.page] == appLanguage().products){
      appContext.read<Product_detailsBloc>().add(ProductDetails.LoginEvent(data));
    }
    backPage(data);
  }
}
