import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:king_commerce/Widgets/default_button.dart';
import 'package:king_commerce/Widgets/default_dialog.dart';
import 'package:king_commerce/Widgets/network_image.dart';
import 'package:king_commerce/Widgets/rectangle_shape.dart';
import 'package:king_commerce/Widgets/swipe_refresh.dart';
import 'package:king_commerce/app_helper/assets.dart';
import 'package:king_commerce/app_helper/extensions.dart';
import 'package:king_commerce/app_helper/helper.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/routes/app_pages.dart';
import 'package:king_commerce/theme/app_color.dart';
import 'package:king_commerce/utils/app_constant.dart';
import 'package:king_commerce/utils/design_component.dart';
import 'package:king_commerce/utils/dimension.dart';

import '../bloc/my_account_bloc.dart';
import '../bloc/my_account_event.dart';
import '../bloc/my_account_state.dart';

class MyAccountPage extends StatefulWidget {
  @override
  State<MyAccountPage> createState() => _MyAccountPageState();
}

class _MyAccountPageState extends State<MyAccountPage> with AutomaticKeepAliveClientMixin{
  MyAccountBloc? bloc;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MyAccountBloc,MyAccountState>(builder: (context,state) => _buildPage(context,state));
  }

  Widget _buildPage(BuildContext context, MyAccountState state) {
    bloc ??= BlocProvider.of<MyAccountBloc>(context)..add(InitEvent());

    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Card(
                  shape: DesignComponent.cardShape(),
                  margin: EdgeInsets.all(16.r),
                  elevation: 20,
                  child: Container(
                    padding: EdgeInsets.all(10.r),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10.r),
                          child: CachedImage(
                            imageUrl: state.auth?.data?.user?.propic ?? '',
                            height: 60.r,
                            width: 60.r,
                            isProfileImage: true,
                          ),
                        ),
                        10.horizontalSpace,
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: state.auth == null ? [
                              RectangleShape(width: 0.3.sw,height: 14.r),
                              5.verticalSpace,
                              RectangleShape(width: 0.5.sw,height: 12.r),
                            ] : [
                              Text(state.auth?.data?.user?.fullName ?? '',style: appTheme(context).textTheme.headlineLarge!.copyWith(fontSize: 18.spMin),),
                              2.verticalSpace,
                              Text(state.auth?.data?.user?.email ?? '',style: appTheme(context).textTheme.bodyLarge!.copyWith(color: AppColor.Grey,fontWeight: Dimension.textMedium),),
                            ],
                          )
                        ),
                        IconButton(
                          onPressed: ()=> goToPage(Routes.EDIT_PROFILE),
                          icon: SvgPicture.asset(Assets.editProfile,height: 24.r,width: 24.r,color: AppColor.Primary,)
                        )
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    margin: EdgeInsets.all(16.r).copyWith(top: 10.r),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20.r),
                      border: Border.all(width: 2,color: AppColor.Grey.withOpacity(0.5))
                    ),
                    padding: EdgeInsets.only(bottom: 10.r),
                    clipBehavior: Clip.antiAlias,
                    child: SwipeRefresh(
                      controller: bloc!.refreshController,
                      onRefresh: ()=> bloc!.add(InitEvent()),
                      child: ListView(
                        shrinkWrap: true,
                        padding: REdgeInsets.only(top: 10),
                        children: [
                          Container(
                            margin: EdgeInsets.symmetric(horizontal: 16.r),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                RichText(
                                    text: TextSpan(
                                        text: "${appLanguage(context).wallet_balance}: ",
                                        style: appTheme(context).textTheme.headlineMedium,
                                        children:[
                                          TextSpan(
                                            text: (state.auth?.data?.user?.balance ?? "0").priceWith2Decimal,
                                            style: appTheme(context).textTheme.headlineMedium!.copyWith(color: AppColor.Primary),
                                          )
                                        ]
                                    )
                                ),
                                10.verticalSpace,
                                RichText(
                                    text: TextSpan(
                                        text: "${appLanguage(context).affiliate_balance}: ",
                                        style: appTheme(context).textTheme.headlineMedium,
                                        children:[
                                          TextSpan(
                                            text: (state.auth?.data?.user?.affilateIncome ?? "0").priceWith2Decimal,
                                            style: appTheme(context).textTheme.headlineMedium!.copyWith(color: AppColor.Primary),
                                          )
                                        ]
                                    )
                                ),
                                4.verticalSpace,
                                Container(
                                  decoration: BoxDecoration(
                                    color: AppColor.Grey_Med.withOpacity(0.4),
                                    borderRadius: BorderRadius.circular(8.r),
                                  ),
                                  padding: REdgeInsets.all(8),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        appLanguage(context).affiliate_link,
                                        style: appTheme(context).textTheme.bodyMedium,
                                      ),
                                      4.verticalSpace,
                                      Row(
                                        children: [
                                          Expanded(
                                            child: Text(
                                              state.auth?.data?.user?.affilateLink ?? '',
                                              style: appTheme(context).textTheme.bodyLarge!.copyWith(
                                                color: AppColor.Blue,
                                              ),
                                              maxLines: 2,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                          8.horizontalSpace,
                                          InkWell(
                                            onTap: ()=> Helper.copyText(state.auth?.data?.user?.affilateLink ?? ''),
                                            child: Icon(Icons.copy, color: AppColor.Primary,),
                                          )
                                        ],
                                      ),
                                    ],
                                  ),
                                )
                              ],
                            ),
                          ),
                          10.verticalSpace,
                          ListView.builder(
                            shrinkWrap: true,
                            padding: EdgeInsets.zero,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: bloc!.options.length,
                            itemBuilder: (listContext,index){
                              return ListTile(
                                onTap: (){
                                    if (bloc!.options[index].name ==
                                      appLanguage().delete_account) {
                                    deleteAccount(); // ✅ function
                                  } else if (index ==
                                      bloc!.options.length - 1) {
                                    logOut();
                                  } else if (bloc!.options[index].route !=
                                      null) {
                                    goToPage(bloc!.options[index].route!,
                                        arguments:
                                            bloc!.options[index].arguments);
                                  }
                                },
                                leading: Container(
                                  decoration: DesignComponent.emptyDecoration(
                                    color: AppColor.Grey.withOpacity(0.4)
                                  ),
                                  padding: EdgeInsets.all(8.r),
                                  child: SvgPicture.asset(bloc!.options[index].icon,color: AppColor.Text_Color,height: 24.r,width: 24.r,),
                                ),
                                title: Text(bloc!.options[index].name,style: appTheme(context).textTheme.headlineLarge,),
                                trailing: Icon(Icons.keyboard_arrow_left,color: AppColor.Grey,),
                              );
                            }
                          ),
                        ],
                      ),
                    ),
                  )
                )
              ],
            ),
          ),
          if(state.auth==null)
            Container(
              width: 1.sw,
              height: 1.sh,
              color: AppColor.Text_Color.withOpacity(0.7),
              alignment: Alignment.center,
              padding: EdgeInsets.all(16.r),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  DefaultButton(
                    onTap: () {
                      goToPage(Routes.SIGN_IN,arguments: {
                        AppConstant.page: appLanguage(context).account
                      });
                    },
                    child: Text(
                      appLanguage().sign_in,
                      style: appTheme().textTheme.headlineLarge!.copyWith(color: AppColor.White,fontSize: 18.spMin),
                    ),
                  ),
                  30.verticalSpace,
                  DefaultButton(
                    backgroundColor: AppColor.Background,
                    borderColor: AppColor.White,
                    buttonType: ButtonType.BORDER,
                    onTap: () {
                      goToPage(Routes.SIGN_UP,arguments: {
                        AppConstant.page: appLanguage(context).account
                      });
                    },
                    child: Text(
                      appLanguage().register_now,
                      style: appTheme().textTheme.headlineLarge!.copyWith(color: AppColor.White,fontSize: 18.spMin),
                    ),
                  ),
                ],
              ),
            )
        ],
      ),
    );
  }

  @override
  // TODO: implement wantKeepAlive
  bool get wantKeepAlive => true;

  void logOut() {
    showDialog(
      context: context,
      builder:(context) {
        return DefaultDialog(
          title: appLanguage().logout,
          child: Text(appLanguage().are_you_sure_you_want_to_logout, style: appTheme().textTheme.bodyLarge,),
          onButtonClick: (state) {
            Navigator.pop(context);
            if (state) {
              bloc!.add(LogoutEvent());
            }
          },
        );
      },
    );
  }

  void deleteAccount() {
    showDialog(
      context: context,
      builder: (context) {
        return DefaultDialog(
          title: appLanguage().delete_account,
          child: Text(
            appLanguage().are_you_sure_you_want_to_delete_account,
            style: appTheme().textTheme.bodyLarge,
          ),
          onButtonClick: (state) {
            Navigator.pop(context);
            if (state) {
              bloc!.add(DeleteAccountEvent()); // ✅
            }
          },
        );
      },
    );
  }
}

