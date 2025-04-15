import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:king_commerce/Widgets/app_background.dart';
import 'package:king_commerce/app_helper/assets.dart';

import 'splash_bloc.dart';
import 'splash_event.dart';

class SplashPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => SplashBloc()..add(InitSplashEvent()),
      child: Builder(builder: (context) => _buildPage(context)),
    );
  }

  Widget _buildPage(BuildContext context) {
    final bloc = BlocProvider.of<SplashBloc>(context);

    return Scaffold(
      //backgroundColor: AppColor.Primary,
      body: AppBackground(
        child: Center(
          child: Image.asset(Assets.appLogo,height: 0.7.sw,width: 0.7.sw,),
        ),
      ),
    );
  }
}

