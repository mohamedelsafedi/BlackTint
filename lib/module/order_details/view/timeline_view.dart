import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/flutter_svg.dart';
import 'package:king_commerce/app_helper/assets.dart';
import 'package:king_commerce/app_helper/extensions.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/module/order_details/bloc/order_details_bloc.dart';
// import 'package:king_commerce/module/order_details/bloc/order_details_state.dart';
// import 'package:king_commerce/module/order_details/view/bezier_painter.dart';
// import 'package:king_commerce/theme/app_color.dart';
// import 'package:king_commerce/utils/dimension.dart';
// import 'package:timelines/timelines.dart';

class TimelineView extends StatelessWidget {
  List<String> processes = appLanguage().order_processes.toList;
  List<String> images = [
    Assets.status1,
    Assets.status2,
    Assets.status3,
    Assets.status4,
  ];
  OrderDetailsBloc? bloc;

  @override
  Widget build(BuildContext context) {
    return Container();
    // return BlocBuilder<OrderDetailsBloc,OrderDetailsState>(builder: (context,state) => _buildPage(context,state));
  }

  // Widget _buildPage(BuildContext context, OrderDetailsState state) {
  //   bloc ??= BlocProvider.of<OrderDetailsBloc>(context);

  //   return Timeline.tileBuilder(
  //     theme: TimelineThemeData(
  //       direction: Axis.horizontal,
  //       nodePosition: 0.08,
  //       connectorTheme: ConnectorThemeData(
  //         space: 30.r,
  //         thickness: 5.r,
  //       ),
  //     ),
  //     builder: TimelineTileBuilder.connected(
  //       connectionDirection: ConnectionDirection.before,
  //       itemExtentBuilder: (_, __) =>1.sw / processes.length,
  //       oppositeContentsBuilder: (context, index) {
  //         return Padding(
  //           padding: EdgeInsets.only(bottom: 8.r),
  //           child: SvgPicture.asset(
  //             images[index],
  //             width: 34.r,
  //             color: getColor(index),
  //           ),
  //         );
  //       },
  //       contentsBuilder: (context, index) {
  //         return Padding(
  //           padding: EdgeInsets.only(top: 8.r),
  //           child: Text(
  //             processes[index],
  //             style: appTheme().textTheme.headlineSmall!.copyWith(
  //                 color: getColor(index),
  //                 fontWeight: Dimension.textMedium
  //             ),
  //           ),
  //         );
  //       },
  //       indicatorBuilder: (_, index) {
  //         var color;
  //         var child;
  //         if(!bloc!.state.isCanceled){
  //           if (index == bloc!.state.processIndex) {
  //             color = bloc!.state.isCanceled ? Colors.red : AppColor.Primary;
  //             child = Padding(
  //               padding: EdgeInsets.all(8.r),
  //               child: bloc!.state.processIndex<3 ? CircularProgressIndicator(
  //                 strokeWidth: 3.r,
  //                 valueColor: const AlwaysStoppedAnimation(Colors.white),
  //               ) : Icon(
  //                 Icons.check,
  //                 color: Colors.white,
  //                 size: 14.r,
  //               ),
  //             );
  //           } else if (index < bloc!.state.processIndex) {
  //             color = bloc!.completeColor;
  //             child = Icon(
  //               Icons.check,
  //               color: Colors.white,
  //               size: 14.r,
  //             );
  //           } else {
  //             color = bloc!.todoColor;
  //           }
  //         }
  //         else{
  //           color = Colors.red;
  //           child = Icon(
  //             Icons.close,
  //             color: Colors.white,
  //             size: 14.r,
  //           );
  //         }


  //         if (index <= bloc!.state.processIndex) {
  //           return Stack(
  //             children: [
  //               CustomPaint(
  //                 size: Size(30.r, 30.r),
  //                 painter: BezierPainter(
  //                   color: color,
  //                   drawStart: index > 0,
  //                   drawEnd: index < bloc!.state.processIndex,
  //                 ),
  //               ),
  //               DotIndicator(
  //                 size: 32.0,
  //                 color: color,
  //                 child: child,
  //               ),
  //             ],
  //           );
  //         } else {
  //           return Stack(
  //             children: [
  //               CustomPaint(
  //                 size: Size(15.r, 15.r),
  //                 painter: BezierPainter(
  //                   color: color,
  //                   drawEnd: index < processes.length - 1,
  //                 ),
  //               ),
  //               OutlinedDotIndicator(
  //                 borderWidth: 5.r,
  //                 color: color,
  //               ),
  //             ],
  //           );
  //         }
  //       },
  //       connectorBuilder: (_, index, type) {
  //         if (index > 0) {
  //           if (index == bloc!.state.processIndex) {
  //             final prevColor = getColor(index - 1);
  //             final color = getColor(index);
  //             List<Color> gradientColors = [];
  //             if (type == ConnectorType.start) {
  //               gradientColors = [Color.lerp(prevColor, color, 0.5)!, color];
  //             } else {
  //               gradientColors = [
  //                 prevColor,
  //                 Color.lerp(prevColor, color, 0.5)!
  //               ];
  //             }
  //             return DecoratedLineConnector(
  //               decoration: BoxDecoration(
  //                 gradient: LinearGradient(
  //                   colors: gradientColors,
  //                 ),
  //               ),
  //             );
  //           } else {
  //             return SolidLineConnector(
  //               color: getColor(index),
  //             );
  //           }
  //         } else {
  //           return null;
  //         }
  //       },
  //       itemCount: processes.length,
  //     ),
  //   );
  // }

  // Color getColor(int index) {
  //   if (index == bloc!.state.processIndex) {
  //     return bloc!.state.isCanceled ? Colors.red : AppColor.Primary;
  //   } else if (index < bloc!.state.processIndex) {
  //     return bloc!.state.isCanceled ? Colors.red : bloc!.completeColor;
  //   } else {
  //     return bloc!.state.isCanceled ? Colors.red : bloc!.todoColor;
  //   }
  // }




}
