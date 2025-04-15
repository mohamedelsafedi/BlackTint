import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:king_commerce/Widgets/default_appbar.dart';
import 'package:king_commerce/Widgets/default_button.dart';
import 'package:king_commerce/Widgets/default_textfield.dart';
import 'package:king_commerce/app_helper/enums.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/theme/app_color.dart';
import 'package:king_commerce/utils/dimension.dart';

import 'contact_us_bloc.dart';
import 'contact_us_event.dart';
import 'contact_us_state.dart';

class ContactUsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => ContactUsBloc()..add(InitEvent()),
      child: BlocBuilder<ContactUsBloc,ContactUsState>(builder: (context,state) => _buildPage(context,state)),
    );
  }

  Widget _buildPage(BuildContext context, ContactUsState state) {
    final bloc = BlocProvider.of<ContactUsBloc>(context);

    return Scaffold(
      appBar: DefaultAppbar(title: appLanguage(context).contact_us),
      body: Form(
        key: bloc.fromKey,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            16.verticalSpace,
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.r),
              child: DefaultTextField(
                controller: bloc.name,
                label: appLanguage().name,
                isRequired:true,
                prefixIcon: const Icon(Icons.person_outline)
              ),
            ),
            Padding(
              padding: EdgeInsets.only(left:16.r,right: 16.r,top: 16.r),
              child: DefaultTextField(
                  controller: bloc.phone,
                  label: appLanguage().phone_number,
                  isRequired: true,
                  prefixIcon: const Icon(Icons.phone),
                  textInputType: TextInputType.phone,
              ),
            ),
            Padding(
              padding: EdgeInsets.only(left:16.r,right: 16.r,top: 16.r),
              child: DefaultTextField(
                  controller: bloc.email,
                  label: appLanguage().email,
                  textInputType: TextInputType.emailAddress,
                  isRequired: true,
                  prefixIcon: const Icon(Icons.mail_outline)
              ),
            ),
            Padding(
              padding: EdgeInsets.only(left:16.r,right: 16.r,top: 16.r),
              child: DefaultTextField(
                  controller: bloc.message,
                  label: appLanguage().your_message,
                  isRequired: true,
                  maxLine: 5
              ),
            ),
            Padding(
              padding: EdgeInsets.all(16.r),
              child: DefaultButton(
                isLoading: state.pageState == PageState.Loading,
                onTap: ()=> bloc.add(SubmitMessageEvent()),
                child: Container(
                    width: 140,
                    alignment: Alignment.center,
                    child: Text(appLanguage().send_message,style: appTheme(context).textTheme.headlineLarge!.copyWith(color: AppColor.White),)
                ),
              ),
            ),
            infoSection(
                icon: Icons.email,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(state.pageSettings!.data!.site!,style: appTheme(context).textTheme.bodyLarge,),
                    Padding(
                      padding: EdgeInsets.only(top: 5.r),
                      child: Text(state.pageSettings!.data!.email!,style: appTheme(context).textTheme.bodyLarge,),
                    ),
                  ],
                )
            ),
            infoSection(
                icon: Icons.location_on,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.r),
                  child: Text(state.pageSettings!.data!.street!,style: appTheme(context).textTheme.bodyLarge,),
                )
            ),
            infoSection(
                icon: Icons.phone_android,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(state.pageSettings!.data!.phone!,style: appTheme(context).textTheme.bodyLarge,),
                    Padding(
                      padding: EdgeInsets.only(top: 5.r),
                      child: Text(state.pageSettings!.data!.fax!,style: appTheme(context).textTheme.bodyLarge,),
                    ),
                  ],
                )
            ),
            Dimension.bottomSpace,
          ],
        ),
      ),
    );
  }

  Widget infoSection({required Widget child,required IconData icon}){
    return Card(
      margin: EdgeInsets.only(left:16.r,right: 16.r,bottom: 16.r),
      elevation: Dimension.cardElevation,
      clipBehavior: Clip.antiAlias,
      color: AppColor.White,
      child: Container(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              height: 100,
              width: 100,
              margin: EdgeInsets.symmetric(vertical: 16.r),
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColor.Primary
              ),
              child: Icon(icon,color: AppColor.White,size: 40,),
            ),
            child,
            Container(
              margin: EdgeInsets.only(top: 16.r),
              height: 5,
              color: AppColor.Primary,
            )
          ],
        ),
      ),
    );
  }
}

