import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:king_commerce/Widgets/bottom_dialog.dart';
import 'package:king_commerce/Widgets/circular_progress.dart';
import 'package:king_commerce/Widgets/default_appbar.dart';
import 'package:king_commerce/Widgets/default_dialog.dart';
import 'package:king_commerce/Widgets/dialog_button.dart';
import 'package:king_commerce/Widgets/empty_page.dart';
import 'package:king_commerce/Widgets/list_animation.dart';
import 'package:king_commerce/app_helper/assets.dart';
import 'package:king_commerce/app_helper/enums.dart';
import 'package:king_commerce/app_helper/helper.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/module/disputes/data/disputes.dart';
import 'package:king_commerce/module/disputes/view/add_data_dialog.dart';
import 'package:king_commerce/routes/app_pages.dart';
import 'package:king_commerce/theme/app_color.dart';
import 'package:king_commerce/utils/dimension.dart';

import '../bloc/disputes_bloc.dart';
import '../bloc/disputes_event.dart';
import '../bloc/disputes_state.dart';

class DisputesPage extends StatelessWidget {
  DisputesBloc? bloc;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => DisputesBloc()..add(InitEvent(context)),
      child: BlocBuilder<DisputesBloc,DisputesState>(builder: (context,state) => _buildPage(context,state)),
    );
  }

  Widget _buildPage(BuildContext context, DisputesState state) {
    bloc ??= BlocProvider.of<DisputesBloc>(context);

    return Scaffold(
      appBar: DefaultAppbar(title: state.isDisputes ? appLanguage(context).disputes : appLanguage(context).tickets),
      body: state.disputes==null || state.pageState==PageState.Loading ? CircularProgress(
          height: 1.sh
      ) : state.disputes!.data!.isEmpty ? EmptyPage(
        message: appLanguage().no_data_found.replaceAll('@', state.isDisputes ? appLanguage(context).disputes.toLowerCase() : appLanguage(context).tickets),
        image: Assets.disputes,
      ) : ListView.builder(
        padding: EdgeInsets.zero,
        itemCount: state.disputes!.data!.length,
        itemBuilder: (BuildContext context, int index){
          return ListAnimation(
              index: index,
              child: singleDisputes(state.disputes!.data![index],index)
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
          onPressed: (){
            showNewDataDialog();
          },
          backgroundColor: AppColor.Primary,
          label: Text(state.isDisputes ? appLanguage(context).add_dispute : appLanguage(context).add_ticket,style: appTheme(context).textTheme.headlineLarge!.copyWith(color: AppColor.White),)
      ),
    );
  }

  Widget singleDisputes(DisputeData data, int index, {bool isDialog=false}) {
    return Card(
      elevation: Dimension.cardElevation,
      clipBehavior: Clip.antiAlias,
      margin: EdgeInsets.all(16.r).copyWith(top: index == 0 ? 16.r : 0),
      color: AppColor.White,
      child: InkWell(
        onTap: isDialog ? null : (){
            goToPage(Routes.TICKET_DETAILS,arguments: data);
        },
        child: Stack(
          children: [
            Container(
              padding: EdgeInsets.all(10.r),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(data.subject!,style: appTheme().textTheme.headlineLarge,),
                  5.verticalSpace,
                  Row(
                    children: [
                      Expanded(
                        child: data.orderNumber!=null ? Text('${appLanguage().order_id}: ${data.orderNumber}',style: appTheme().textTheme.bodyLarge,) : const SizedBox.shrink(),
                      ),
                      Expanded(
                        child: Text(Helper.getFormatDate('dd MMM,yyyy',data.createdAt!),style: appTheme().textTheme.bodyLarge,textAlign: TextAlign.end,),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Visibility(
              visible: !isDialog,
              child: Positioned(
                  right: 0,
                  top: -5,
                  child: IconButton(
                    onPressed: (){
                      deleteTicketDialog(singleDisputes(data, index,isDialog: true),index);
                    },
                    icon: Icon(Icons.delete_outline,color: AppColor.Red,),
                  )
              ),
            )
          ],
        ),
      ),
    );
  }
  void deleteTicketDialog(Widget child, int index)async{
    var data = await showDialog(
        context: appContext,
        builder: (BuildContext context){
          return DefaultDialog(
            title: appLanguage(context).delete_message,
            titleColor: AppColor.Red,
            padding: EdgeInsets.symmetric(horizontal: 10.r),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.r),
                  child: Text(appLanguage().remove_alert,style: appTheme(context).textTheme.bodyLarge,),
                ),
                16.verticalSpace,
                child,
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.r),
                  child: DialogButton(
                      negativeButton: appLanguage(context).no,
                      positiveButton: appLanguage(context).yes,
                      onTap: (state){
                        backPage(state);
                      }
                  ),
                )
              ],
            ),
          );
        }
    );
    if(data!=null && data){
      bloc!.add(DeleteEvent(index));
    }
  }

  Future showNewDataDialog() async {
    var data = await showDialog(
        context: appContext,
        builder: (context){
          return DefaultDialog(
            barrierDismissible: false,
            width: 0.9.sw,
            title: bloc!.state.isDisputes ? appLanguage().add_dispute : appLanguage().add_ticket,
            enableCloseButton: true,
            child: AddDataDialog(bloc!)
          );
        },
        barrierDismissible: false
    );
    if(data!=null){
      bloc!.add(InitEvent(appContext));
    }
  }
}

