import 'dart:async';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:king_commerce/Widgets/show_message.dart';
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
import 'package:phone_form_field/phone_form_field.dart';

import 'sign_up_event.dart';
import 'sign_up_state.dart';

class SignUpBloc extends Bloc<SignUpEvent, SignUpState> {
  var arguments;
  AuthRepository repository = AuthRepository();

  GlobalKey<FormState> formKey = GlobalKey();
  TextEditingController name = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController address = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController phone = TextEditingController();
  PhoneController phoneController = PhoneController(initialValue: AppConstant.defaultPhoneNumber);

  MyAccountBloc? myAccountBloc;


  SignUpBloc() : super(SignUpState().init()) {
    on<InitEvent>(_init);
    on<RememberMe>(_changeRemember);
    on<SubmitData>(_submitData);
  }

  @override
  Future<void> close() {
    repository.close();
    return super.close();
  }

  void _init(InitEvent event, Emitter<SignUpState> emit) async {
    arguments = settings(event.context).arguments;
    if(arguments!=null) {
      myAccountBloc = event.context.read<MyAccountBloc>();
    }
    emit(state.clone());
  }

  Future _changeRemember(RememberMe event, Emitter<SignUpState> emit) async {
    emit(state.clone(rememberMe: event.value));
  }

  Future _submitData(SubmitData event, Emitter<SignUpState> emit) async {
    if(!formKey.currentState!.validate()) {
      return;
    } 
    emit(state.clone(state: PageState.Loading));
    log("Result: ${ state.country?.countryName }");
    await repository.postSignUp(
      body: <String,dynamic>{
        AppConstant.fullname: name.text,
        AppConstant.email: email.text,
        // AppConstant.phone : phone.text,
        AppConstant.phone: phoneController.value.international,
        AppConstant.address: address.text,
        AppConstant.password: password.text,
        AppConstant.state_id: (state.states?.id ?? 0).toString(),
        AppConstant.city_id: (state.cities?.id ?? 0).toString(),
        AppConstant.country: state.country?.countryName ?? '',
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
