import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:king_commerce/Widgets/default_appbar.dart';
import 'package:king_commerce/Widgets/default_button.dart';
import 'package:king_commerce/Widgets/default_textfield.dart';
import 'package:king_commerce/app_helper/enums.dart';
import 'package:king_commerce/app_helper/helper.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/module/order_tracking/data/tracking_data.dart';
import 'package:king_commerce/theme/app_color.dart';
import 'package:king_commerce/utils/dimension.dart';
// import 'package:timelines/timelines.dart';

import '../bloc/order_tracking_bloc.dart';
import '../bloc/order_tracking_event.dart';
import '../bloc/order_tracking_state.dart';

class OrderTrackingPage extends StatelessWidget {
  OrderTrackingBloc? bloc;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => OrderTrackingBloc()..add(InitEvent()),
      child: BlocBuilder<OrderTrackingBloc,OrderTrackingState>(builder: (context,state) => _buildPage(context,state)),
    );
  }

  Widget _buildPage(BuildContext context, OrderTrackingState state) {
    bloc ??= BlocProvider.of<OrderTrackingBloc>(context);

    return Scaffold(
      appBar: DefaultAppbar(title: appLanguage(context).order_tracking),
      body: Form(
        key: bloc!.formKey,
        child: Container(
          margin: EdgeInsets.symmetric(horizontal: 16.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                margin: EdgeInsets.symmetric(vertical: 16.r ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: DefaultTextField(
                        controller: bloc!.orderId,
                        label: appLanguage(context).order_number,
                        hint: appLanguage(context).order_number,
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(left:10.r),
                      child: DefaultButton(
                        isLoading: state.pageState == PageState.Loading,
                        onTap: ()=> bloc!.add(CheckOrderEvent()),
                        progressbarSize: 16.r,
                        child: Container(
                          alignment: Alignment.center,
                          child: Text(appLanguage(context).check,style: appTheme(context).textTheme.headlineLarge!.copyWith(color: AppColor.White),)
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // Expanded(
              //   child: SingleChildScrollView(
              //     child: Column(
              //       children: [
              //         state.trackingData!=null ? trackingWidget(state.trackingData!.data!) : Text(state.errorMessage ?? "",style: appTheme(context).textTheme.bodyLarge!.copyWith(color: AppColor.Red),),
              //         Dimension.bottomSpace
              //       ],
              //     ),
              //   ),
              // )
            ],
          ),
        ),
      ),
    );
  }

  // Widget trackingWidget(List<Tracking> data){
  //   return FixedTimeline.tileBuilder(
  //     theme: TimelineThemeData(
  //       nodePosition: 0,
  //       color:AppColor.Text_Color,
  //       indicatorTheme: IndicatorThemeData(
  //         position: 0,
  //         size: 20.0.r,
  //       ),
  //       connectorTheme: ConnectorThemeData(
  //         thickness: 2.5.r,
  //       ),
  //     ),
  //     builder: TimelineTileBuilder.connected(
  //       connectionDirection: ConnectionDirection.before,
  //       itemCount: data.length,
  //       contentsBuilder: (_, index) {
  //         return Container(
  //           width: 1.sw,
  //           padding: EdgeInsets.only(left: 8.0.r),
  //           child: Column(
  //             crossAxisAlignment: CrossAxisAlignment.start,
  //             mainAxisSize: MainAxisSize.min,
  //             children: [
  //               Text(
  //                 data[index].title!,
  //                 style: appTheme().textTheme.headlineLarge,
  //               ),
  //               5.verticalSpace,
  //               Text(
  //                 Helper.getFormatDate('dd MMM,yyyy', data[index].createdAt!),
  //                 style: appTheme().textTheme.bodyMedium,
  //               ),
  //               Padding(
  //                 padding: EdgeInsets.only(top: 5.r,bottom: 32.r),
  //                 child: Text(
  //                   data[index].text!,
  //                   style: appTheme().textTheme.bodyLarge,
  //                 ),
  //               ),
  //             ],
  //           ),
  //         );
  //       },
  //       indicatorBuilder: (_, index) {
  //         return DotIndicator(
  //           color: AppColor.Primary,
  //           child: Icon(
  //             Icons.check,
  //             color: Colors.white,
  //             size: 12.0.r,
  //           ),
  //         );
  //       },
  //       connectorBuilder: (_, index, ___) => SolidLineConnector(
  //           color:  AppColor.Primary
  //       ),
  //     ),
  //   );
  // }

  Color getStatusColor() {
    switch(bloc!.state.trackingData!.data![0].title!.toLowerCase()){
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

