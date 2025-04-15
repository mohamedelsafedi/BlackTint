
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:king_commerce/Widgets/show_message.dart';
import 'package:king_commerce/app_helper/enums.dart';
import 'package:king_commerce/data/auth.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/module/my_account/bloc/my_account_bloc.dart';
import 'package:king_commerce/module/my_account/bloc/my_account_event.dart' as MyAccount;
import 'package:king_commerce/repositories/user_repository.dart';
import 'package:king_commerce/utils/app_constant.dart';
import 'package:phone_form_field/phone_form_field.dart';

import '../../data/countries.dart';
import 'my_profile_event.dart';
import 'my_profile_state.dart';

class MyProfileBloc extends Bloc<MyProfileEvent, MyProfileState> {
  UserRepository repository = UserRepository();
  GlobalKey<FormState> formKey = GlobalKey();
  TextEditingController name = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController fax = TextEditingController();
  TextEditingController zipCode = TextEditingController();
  TextEditingController address = TextEditingController();

  PhoneController phoneController = PhoneController(initialValue: AppConstant.defaultPhoneNumber);

  MyProfileBloc() : super(MyProfileState().init()) {
    on<InitEvent>(_init);
    on<SubmitEvent>(_submitData);
  }

  @override
  Future<void> close() {
    phoneController.dispose();
    repository.close();
    return super.close();
  }

  void _init(InitEvent event, Emitter<MyProfileState> emit) async {
    name.text = state.auth!.data!.user!.fullName ?? '';
    email.text = state.auth!.data!.user!.email ?? '';
    fax.text = state.auth!.data!.user!.fax ?? '';
    zipCode.text = state.auth!.data!.user!.zipCode ?? '';
    address.text = state.auth!.data!.user!.address ?? '';
    try {
      phoneController.value = PhoneNumber.parse(state.auth!.data!.user!.phone ?? '');
      for(int i=0; i< state.countries.data!.length; i++){
         if(state.countries.data![i].countryName == state.auth!.data!.user!.country!){
           Country cou = state.countries.data![i];
           state.country = cou;
           for(int j=0; j<cou.states!.length; j++){
             if(cou.states![j].id.toString() == state.auth!.data!.user!.stateId!){
               States st = cou.states![j];
               state.states = st;
               for(int k=0; k<st.cities!.length; k++){
                 if(st.cities![k].id.toString() == state.auth!.data!.user!.cityId!){
                   state.cities = st.cities![k];
                   break;
                 }
               }
               break;
             }
           }
           break;
         }
      }
    } catch(e){}
    emit(state.clone());
  }

  Future _submitData(SubmitEvent event, Emitter<MyProfileState> emit) async {
    if(!formKey.currentState!.validate()) {
      return;
    } else if(!phoneController.value!.isValid()) {
      ErrorMessage(message: appLanguage().please_enter_valid_phone_number);
      return;
    }
    Map<String,String> body = {
      AppConstant.name: name.text,
      AppConstant.email: email.text,
      AppConstant.phone: phoneController.value!.international,
      AppConstant.fax: fax.text,
      AppConstant.zip: zipCode.text,
      AppConstant.state_id: (state.states?.id ?? 0).toString(),
      AppConstant.city_id: (state.cities?.id ?? 0).toString(),
      AppConstant.country: state.country?.countryName ?? '',
      AppConstant.address: address.text,
    };

    emit(state.clone(pageState: PageState.Loading));
    await repository.updateProfile(
      body: body,
      onSuccess: (Auth data){
        emit(state.clone(pageState: PageState.Success,auth: data));
        appContext.read<MyAccountBloc>().add(MyAccount.SetAuthData(data));
        backPage();
        SuccessMessage(message: appLanguage().profile_updated_successfully);
      },
      onError: (data){
        emit(state.clone(pageState: PageState.Error));
      }
    );

  }
}
