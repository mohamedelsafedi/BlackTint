import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:king_commerce/Widgets/circular_progress.dart';
import 'package:king_commerce/Widgets/default_appbar.dart';
import 'package:king_commerce/Widgets/empty_page.dart';
import 'package:king_commerce/Widgets/list_animation.dart';
import 'package:king_commerce/app_helper/assets.dart';
import 'package:king_commerce/app_helper/enums.dart';
import 'package:king_commerce/app_helper/helper.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/module/reward/reward_list/data/rewards.dart';
import 'package:king_commerce/theme/app_color.dart';
import 'package:king_commerce/utils/dimension.dart';

import '../bloc/reward_bloc.dart';
import '../bloc/reward_event.dart';
import '../bloc/reward_state.dart';

class RewardPage extends StatelessWidget {
  RewardBloc? bloc;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => RewardBloc()..add(InitEvent(context)),
      child: BlocBuilder<RewardBloc,RewardState>(builder: (context,state) => _buildPage(context,state)),
    );
  }

  Widget _buildPage(BuildContext context, RewardState state) {
    bloc ??= BlocProvider.of<RewardBloc>(context);

    return Scaffold(
      appBar: DefaultAppbar(title: appLanguage(context).reward),
      body: state.rewards==null || state.pageState==PageState.Loading ? CircularProgress(
          height: 1.sh
      ) : state.rewards!.data!.isEmpty ? EmptyPage(
        message: appLanguage().no_data_found.replaceAll('@', appLanguage(context).reward.toLowerCase()),
        image: Assets.rewardImage,
      ) : ListView.builder(
        padding: EdgeInsets.zero,
        itemCount: state.rewards!.data!.length,
        itemBuilder: (BuildContext context, int index){
          return ListAnimation(
              index: index,
              child: singleReward(state.rewards!.data![index],index)
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
          onPressed: ()=> bloc!.add(AddRewardEvent()),
          backgroundColor: AppColor.Primary,
          label: Text(appLanguage(context).convert_point,style: appTheme(context).textTheme.headlineLarge!.copyWith(color: AppColor.White),)
      ),
    );
  }

  Widget singleReward(RewardData data, int index) {
    return Card(
      elevation: Dimension.cardElevation,
      clipBehavior: Clip.antiAlias,
      margin: EdgeInsets.symmetric(horizontal: 16.r,vertical: 10.r).copyWith(top: index == 0 ? 16.r : 0),
      color: AppColor.White,
      child: Container(
        padding: EdgeInsets.all(10.r),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Text('${appLanguage().reward}: ${data.rewardPoint}',style: appTheme().textTheme.headlineMedium,),
                ),
                Expanded(
                  child: Text('\$${data.rewardDolar}',style: appTheme().textTheme.bodyLarge,textAlign: TextAlign.right,),
                ),
              ],
            ),
            5.verticalSpace,
            Align(
              alignment: Alignment.bottomRight,
              child: Text(Helper.getFormatDate('dd MMM,yyyy', data.createdAt!),style: appTheme().textTheme.bodyMedium!.copyWith(color: AppColor.Grey),),
            )
          ],
        ),
      ),
    );
  }

}

