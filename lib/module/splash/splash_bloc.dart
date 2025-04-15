import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:king_commerce/Widgets/default_dialog.dart';
import 'package:king_commerce/data/app_settings.dart';
import 'package:king_commerce/data/auth.dart';
import 'package:king_commerce/data/currencies.dart';
import 'package:king_commerce/data/page_settings.dart';
import 'package:king_commerce/repositories/auth_repository.dart';
import 'package:king_commerce/repositories/splash_repository.dart';
import 'package:king_commerce/repositories/user_repository.dart';
import 'package:king_commerce/routes/app_pages.dart';
import 'package:king_commerce/theme/app_color.dart';

import '../../main.dart';
import 'splash_event.dart';
import 'splash_state.dart';

class SplashBloc extends Bloc<SplashEvent, SplashState> {
  AuthRepository authRepository = AuthRepository();
  UserRepository userRepository = UserRepository();
  SplashRepository repository = SplashRepository();
  int dataLoaded = 0,needData = 4;
  AppSettings? appSettings;

  SplashBloc() : super(SplashState()){
    on<InitSplashEvent>(init);
  }

  Future<void> init(InitSplashEvent event, Emitter<SplashState> emit,) async {
    state.init();
    if(Auth.getAuth()!=null){
      needData ++;
      getAuthUser();
    }
    getAppSettings();
    getPageSettings();
    getAppCurrencies();
    getCountries();
  }

  @override
  Future<void> close() {
    repository.close();
    userRepository.close();
    authRepository.close();
    return super.close();
  }

  Future getAppSettings() async {
    await repository.getAppSettings(
        onSuccess: (AppSettings settings){
          appSettings = settings;
          dataLoaded ++;
          goNext();
          if((appSettings?.data?.isMaintain ?? '1') == '1'){
            showMaintainMessage();
          }
        },
        onError: (Map<String,dynamic> data){
        }
    );
  }
  Future getPageSettings() async {
    await repository.getPageSettings(
        onSuccess: (PageSettings settings){
          dataLoaded ++;
          goNext();
        },
        onError: (Map<String,dynamic> data){
        }
    );
  }

  Future getRefreshToken(Auth auth) async {
    await authRepository.getRefreshToken(
      auth:auth,
      onSuccess: (data){
        dataLoaded ++;
        needData ++;
        goNext();
        getAuthUser();
      },
      onError: (Map<String,dynamic> data){
        dataLoaded ++;
        goNext();
      }
    );
  }

  Future getAuthUser() async {
    await userRepository.getUser(
      enableShowError: false,
      onSuccess: (Auth auth){
        dataLoaded ++;
        goNext();
      },
      onError: (Map<String,dynamic> data){
        dataLoaded ++;
        needData ++;
        getRefreshToken(Auth.fromJson(data));
        goNext();
      }
    );
  }


  Future getAppCurrencies() async {
    await repository.getAppCurrencies(
        onSuccess: (Currencies settings){
          dataLoaded ++;
          goNext();
        },
        onError: (Map<String,dynamic> data){
        }
    );
  }

  Future getCountries() async {
    await repository.getCountries(
        onSuccess: (data){
          dataLoaded ++;
          goNext();
        },
        onError: (Map<String,dynamic> data){
          goNext();
        }
    );
  }

  void goNext(){
    if(dataLoaded>=needData && (appSettings?.data?.isMaintain ?? '1') == '0') {
      goAndRemoveAllPages(Routes.MAIN_PAGE);
    }
  }

  void showMaintainMessage(){
    showDialog<void>(
      context: appContext,
      barrierDismissible: false,
      builder: (dialogContext) {
        return DefaultDialog(
          title: appLanguage().warning,
          barrierDismissible: false,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              HtmlWidget(appSettings?.data?.maintainText ?? ""),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: (){
                    backPage();
                    if(Platform.isAndroid){
                      SystemNavigator.pop();
                    } else {
                      exit(0);
                    }
                  },
                  child: Text(appLanguage().ok,style: appTheme().textTheme.headlineLarge!.copyWith(color: AppColor.Primary),)
                ),
              )
            ],
          ),
        );
      },
    );
  }
}
