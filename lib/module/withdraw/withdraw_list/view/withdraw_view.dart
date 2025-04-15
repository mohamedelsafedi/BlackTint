import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:king_commerce/Widgets/circular_progress.dart';
import 'package:king_commerce/Widgets/default_appbar.dart';
import 'package:king_commerce/Widgets/divider_list.dart';
import 'package:king_commerce/Widgets/empty_page.dart';
import 'package:king_commerce/Widgets/list_animation.dart';
import 'package:king_commerce/app_helper/assets.dart';
import 'package:king_commerce/app_helper/enums.dart';
import 'package:king_commerce/app_helper/extensions.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/module/withdraw/withdraw_list/data/withdraw.dart';
import 'package:king_commerce/theme/app_color.dart';
import 'package:king_commerce/utils/app_constant.dart';
import 'package:king_commerce/utils/dimension.dart';

import '../bloc/withdraw_bloc.dart';
import '../bloc/withdraw_event.dart';
import '../bloc/withdraw_state.dart';

class WithdrawPage extends StatelessWidget {
  WithdrawBloc? bloc;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => WithdrawBloc()..add(InitEvent(context)),
      child: BlocBuilder<WithdrawBloc,WithdrawState>(builder: (context,state) => _buildPage(context,state)),
    );
  }

  Widget _buildPage(BuildContext context, WithdrawState state) {
    bloc ??= BlocProvider.of<WithdrawBloc>(context);

    return Scaffold(
      appBar: DefaultAppbar(title: appLanguage(context).withdraw),
      body: state.withdraw==null || state.pageState==PageState.Loading ? CircularProgress(
          height: 1.sh
      ) : state.withdraw!.data!.isEmpty ? EmptyPage(
        message: appLanguage().no_data_found.replaceAll('@', appLanguage(context).withdraw.toLowerCase()),
        image: Assets.transactions,
      ) : ListView.builder(
        padding: EdgeInsets.zero,
        itemCount: state.withdraw!.data!.length,
        itemBuilder: (BuildContext context, int index){
          return ListAnimation(
              index: index,
              child: singleWithdraw(state.withdraw!.data![index],index)
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
          onPressed: ()=> bloc!.add(AddWithdrawEvent()),
          backgroundColor: AppColor.Primary,
          label: Text(appLanguage(context).add_withdraw,style: appTheme(context).textTheme.headlineLarge!.copyWith(color: AppColor.White),)
      ),
    );
  }

  Widget singleWithdraw(WithdrawData data, int index) {
    return Card(
      elevation: Dimension.cardElevation,
      clipBehavior: Clip.antiAlias,
      margin: EdgeInsets.all(16.r).copyWith(top: index == 0 ? 16.r : 0),
      color: AppColor.White,
      child: ExpansionTile(
        tilePadding: EdgeInsets.only(right: 16.r),
        title: IntrinsicHeight(
          child: SizedBox(
            height: 30.h,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  width: 5.r,
                  margin: EdgeInsets.symmetric(horizontal: 10.r),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4.r),
                    color: getStatusColor(data.status!)
                  ),
                ),
                Expanded(
                  child: RichText(
                    text: TextSpan(
                        text: data.method,
                        style: appTheme().textTheme.bodyLarge!.copyWith(fontStyle: FontStyle.italic),
                        children: [
                          if((data.status ?? '').isNotEmpty)
                            TextSpan(
                              text: '  (${data.status})',
                              style: appTheme().textTheme.bodyLarge!.copyWith(fontStyle: FontStyle.normal,color: AppColor.Grey),
                            )
                        ]
                    ),
                  ),
                ),
                Text(data.amount!.price,style: appTheme().textTheme.bodyLarge!.copyWith(fontWeight: Dimension.textMedium),),
              ],
            ),
          ),
        ),
        children: [
          if(data.accEmail!=null)
            singleRow(appLanguage().account, data.accEmail ?? '',showDivider: data.iban!=null),
          if(data.iban!=null)
            singleRow(appLanguage().iBan, data.iban ?? '',showDivider: data.country!=null),
          if(data.country!=null)
            singleRow(appLanguage().country, data.country ?? '',showDivider: data.accName!=null),
          if(data.accName!=null)
            singleRow(appLanguage().account_name, data.accName ?? '',showDivider: data.address!=null),
          if(data.address!=null)
            singleRow(appLanguage().address, data.address ?? '',showDivider: data.swift!=null),
          if(data.swift!=null)
            singleRow(appLanguage().swift, data.swift ?? '',showDivider: data.reference!=null),
          if(data.reference!=null)
            singleRow(appLanguage().reference, data.reference ?? '',showDivider: false),
        ],
      ),
    );
  }

  Color getStatusColor(String status){
    if(status.toLowerCase() == AppConstant.Pending.toLowerCase()) {
      return Colors.amberAccent;
    } else if(status.toLowerCase() == AppConstant.Success.toLowerCase()) {
      return Colors.teal;
    } else {
      return Colors.redAccent;
    }
  }

  Widget singleRow(String key,String value,{bool showDivider=true}){
    return DividerList(
      showDivider: showDivider,
      child: Padding(
        padding: EdgeInsets.only(top: 5.r,bottom: 5.r,left: 16.r,right: 10.r),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Text('$key : ',style: appTheme().textTheme.bodyMedium!.copyWith(fontWeight: Dimension.textBold),),
            ),
            Expanded(
              child: Text(value,style: appTheme().textTheme.bodyMedium,textAlign: TextAlign.right,),
            ),
          ],
        ),
      ),
    );
  }

}

