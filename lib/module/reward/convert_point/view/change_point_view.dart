import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:king_commerce/Widgets/default_appbar.dart';
import 'package:king_commerce/Widgets/default_button.dart';
import 'package:king_commerce/Widgets/default_textfield.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/theme/app_color.dart';

import '../bloc/change_point_bloc.dart';
import '../bloc/change_point_event.dart';
import '../bloc/change_point_state.dart';

class ChangePointPage extends StatelessWidget {
  ChangePointBloc? bloc;
  
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => ChangePointBloc()..add(InitEvent()),
      child: BlocBuilder<ChangePointBloc,ChangePointState>(builder: (context,state) => _buildPage(context)),
    );
  }

  Widget _buildPage(BuildContext context) {
    bloc ??= BlocProvider.of<ChangePointBloc>(context);

    return Scaffold(
      appBar: DefaultAppbar(title: appLanguage(context).add_withdraw),
      body: Form(
        key: bloc!.formKey,
        child: mainView(context)
      ),
    );
  }

  Widget mainView(BuildContext context) {
    return ListView(
      shrinkWrap: true,
      padding: EdgeInsets.only(left: 10.r,right: 10.r),
      children: [
        Container(
          padding: EdgeInsets.symmetric(vertical:16.r),
          child: RichText(
            text: TextSpan(
                style: Theme.of(context).textTheme.headlineLarge,
                text: '${appLanguage(context).current_point} : ',
                children: [
                  TextSpan(
                      style: appTheme(context).textTheme.headlineLarge!.copyWith(color: AppColor.Green),
                      text: bloc!.state.auth?.data?.user?.reword ?? ''
                  )
                ]
            ),
          ),
        ),
        Text(appLanguage(context).convert_point_message.replaceAll('@', bloc!.state.appSettings!.data!.rewardPoint!).replaceAll('#', bloc!.state.appSettings!.data!.rewardDolar!),style: appTheme(context).textTheme.headlineLarge!.copyWith(color: AppColor.Grey),textAlign: TextAlign.center,),
        16.verticalSpace,
        DefaultTextField(
          controller: bloc!.amount,
          enable: false,
          label: appLanguage().amount,
          enableValidation: false,
        ),
        16.verticalSpace,
        DefaultTextField(
          controller: bloc!.point,
          textInputType: const TextInputType.numberWithOptions(decimal: true,),
          inputFormatters: [
            FilteringTextInputFormatter.digitsOnly,
          ],
          label: appLanguage().point,
          autofocus: true,
        ),
        16.verticalSpace,
        DefaultButton(
          isLoading: bloc!.state.submitLoading,
          onTap: ()=> bloc!.add(SubmitPointEvent()),
          child: Text(appLanguage(context).convert,style: appTheme(context).textTheme.headlineLarge!.copyWith(color: AppColor.White),)
        ),
        0.1.verticalSpace
      ],
    );
  }
}

