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
import 'package:king_commerce/module/orders/data/orders.dart';
import 'package:king_commerce/routes/app_pages.dart';
import 'package:king_commerce/theme/app_color.dart';
import 'package:king_commerce/utils/app_constant.dart';
import 'package:king_commerce/utils/dimension.dart';

import '../bloc/orders_bloc.dart';
import '../bloc/orders_event.dart';
import '../bloc/orders_state.dart';

class OrdersPage extends StatelessWidget {
  OrdersBloc? bloc;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => OrdersBloc()..add(InitEvent()),
      child: BlocBuilder<OrdersBloc,OrdersState>(builder: (context,state) => _buildPage(context,state)),
    );
  }

  Widget _buildPage(BuildContext context, OrdersState state) {
    bloc ??= BlocProvider.of<OrdersBloc>(context);

    return Scaffold(
      appBar: DefaultAppbar(title: appLanguage(context).my_orders),
      body: state.orders==null || state.pageState==PageState.Loading ? CircularProgress(
          height: 1.sh
        ) :  state.orders!.data!.isEmpty
          ? EmptyPage(
          message: appLanguage().no_data_found.replaceAll('@', appLanguage().orders.toLowerCase()),
          image: Assets.notFound,
        ) : ListView.builder(
          padding: EdgeInsets.zero,
          itemCount: state.orders!.data!.length,
          itemBuilder: (BuildContext context, int index){
            return ListAnimation(
              index: index,
              child: singleOrder(state.orders!.data![index],index)
            );
          },
        ),
    );
  }

  Widget singleOrder(OrderData data, int index) {
    return Card(
      elevation: Dimension.cardElevation,
      clipBehavior: Clip.antiAlias,
      margin: EdgeInsets.all(16.r).copyWith(top: index == 0 ? 16.r : 0),
      color: AppColor.White,
      child: InkWell(
        onTap: (){
          goToPage(Routes.ORDER_DETAILS,arguments: {
            AppConstant.url:data.details,
          });
        },
        child: Container(
          padding: EdgeInsets.all(10.r),
          child: IntrinsicHeight(
            child: Row(
              children: [
                Container(
                  width: 5.r,
                  margin: EdgeInsets.only(right: 10.r),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4.r),
                      color: getStatusColor(data.status!)
                  ),
                ),
                Expanded(
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Row(
                              children: [
                                Text(data.number!,style: appTheme().textTheme.headlineLarge,),
                                10.horizontalSpace,
                                InkWell(
                                  onTap: ()=>Helper.copyText(data.number!),
                                  child: Icon(Icons.copy,color: AppColor.Primary,size: 18.r,),
                                )
                              ],
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Text(data.total!,style: appTheme().textTheme.bodyLarge!.copyWith(color: AppColor.Primary),textAlign: TextAlign.end,),
                          ),
                        ],
                      ),
                      5.verticalSpace,
                      Row(
                        children: [
                          Expanded(
                            child: Text(data.status!.toUpperCase(),style: appTheme().textTheme.bodyLarge,),
                          ),
                          Expanded(
                            child: Text(Helper.getFormatDate('dd MMM,yyyy',data.createdAt!),style: appTheme().textTheme.bodyLarge,textAlign: TextAlign.end,),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Color getStatusColor(String status) {
    switch(status){
      case 'pending' :
        return Colors.yellow;
      case 'processing' :
        return Colors.blue;
      case 'on delivery' :
        return Colors.orange;
      case 'completed' :
        return Colors.teal;
      case 'declined' :
        return Colors.red;
      default :
        return Colors.yellow;
    }
  }
}

