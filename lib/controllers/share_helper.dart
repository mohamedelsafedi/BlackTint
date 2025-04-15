import 'dart:convert';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:king_commerce/config/dependency.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/module/cart/bloc/cart_bloc.dart';
import 'package:king_commerce/module/cart/bloc/cart_event.dart' as CartEvent;
import 'package:king_commerce/module/favourite/bloc/favourite_bloc.dart';
import 'package:king_commerce/module/favourite/bloc/favourite_event.dart';
import 'package:king_commerce/module/favourite/bloc/favourite_event.dart' as FavouriteEvent;
import 'package:king_commerce/module/my_account/bloc/my_account_bloc.dart';
import 'package:king_commerce/module/my_account/bloc/my_account_event.dart' as MyAccount;
import 'package:king_commerce/utils/app_constant.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/auth.dart';

class ShareHelper{
  static SharedPreferences? preferences;
  static Future init() async{
    await SharedPreferences.getInstance().then((pr) {
      preferences = pr;
      getAuth();
    });
  }


  static String getLanguage() {
    return preferences!.getString(AppConstant.Share_Language) ?? 'en';
  }

  static void setLanguage(String key) {
    preferences!.setString(AppConstant.Share_Language,key);
  }

  static void setAuth(Auth auth) {
    instance.registerSingleton<Auth>(auth);
    appContext.read<MyAccountBloc>().add(MyAccount.InitEvent());
    appContext.read<FavouriteBloc>().add(FavouriteEvent.InitEvent());
    appContext.read<CartBloc>().add(CartEvent.UpdateUserEvent());
    preferences!.setString(AppConstant.Share_Auth, jsonEncode(auth.toJson()));
  }

  static Auth? getAuth() {
    //preferences!.remove(AppConstant.Share_Auth);
    if(!preferences!.containsKey(AppConstant.Share_Auth)) return null;

    Auth auth = Auth.fromJson(jsonDecode(preferences!.getString(AppConstant.Share_Auth)!));
    instance.registerSingleton<Auth>(auth);
    return auth;
  }





  ShareHelper.logOut(){
    try{
      instance.unregister<Auth>();
    }catch(e){}
    appContext.read<MyAccountBloc>().add(MyAccount.InitEvent());
    appContext.read<FavouriteBloc>().add(ClearEvent());
    appContext.read<CartBloc>().add(CartEvent.UpdateUserEvent());
    preferences!.remove(AppConstant.Share_Auth);
  }

}
