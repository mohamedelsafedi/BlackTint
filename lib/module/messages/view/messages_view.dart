import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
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
import 'package:king_commerce/module/messages/data/messages.dart';
import 'package:king_commerce/module/messages/view/add_message_dialog.dart';
import 'package:king_commerce/routes/app_pages.dart';
import 'package:king_commerce/theme/app_color.dart';
import 'package:king_commerce/utils/dimension.dart';

import '../../../Widgets/bottom_dialog.dart';
import '../bloc/messages_bloc.dart';
import '../bloc/messages_event.dart';
import '../bloc/messages_state.dart';

class MessagesPage extends StatelessWidget {
  MessagesBloc? bloc;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => MessagesBloc()..add(InitEvent()),
      child: BlocBuilder<MessagesBloc,MessagesState>(builder: (context,state) => _buildPage(context,state)),
    );
  }

  Widget _buildPage(BuildContext context, MessagesState state) {
    bloc ??= BlocProvider.of<MessagesBloc>(context);

    return Scaffold(
      appBar: DefaultAppbar(title: appLanguage().messages),
      body: state.messages==null || state.pageState==PageState.Loading ? CircularProgress(
          height: 1.sh
      ) : state.messages!.data!.isEmpty ? EmptyPage(
        message: appLanguage().no_data_found.replaceAll('@', appLanguage().messages.toLowerCase()),
        image: Assets.emptyMessages,
      ) : ListView.builder(
        padding: EdgeInsets.zero,
        itemCount: state.messages!.data!.length,
        itemBuilder: (BuildContext context, int index){
          return ListAnimation(
              index: index,
              child: singleMessage(state.messages!.data![index],index)
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
          onPressed: (){
            showNewMessageDialog();
          },
          backgroundColor: AppColor.Primary,
          label: Text(appLanguage(context).new_message,style: appTheme(context).textTheme.headlineLarge!.copyWith(color: AppColor.White),)
      ),
    );
  }

  Widget singleMessage(MessageData data, int index,{bool isDialog = false}) {
    return Card(
      elevation: Dimension.cardElevation,
      clipBehavior: Clip.antiAlias,
      margin: EdgeInsets.all(16.r).copyWith(top: index == 0 ? 16.r : 0),
      color: AppColor.White,
      child: InkWell(
        onTap: isDialog ? null : (){
            goToPage(Routes.MESSAGE_DETAILS,arguments: data);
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
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(Helper.getFormatDate('dd MMM,yyyy',data.createdAt!),style: appTheme().textTheme.bodyMedium,textAlign: TextAlign.end,),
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
                      deleteTicketDialog(singleMessage(data, index,isDialog: true),index);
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

  Future showNewMessageDialog() async {
    var data = await showDialog(
      context: appContext,
      builder: (context){
        return DefaultDialog(
            barrierDismissible: false,
            width: 0.9.sw,
            title: appLanguage().new_message,
            enableCloseButton: true,
            child: AddMessageDialog(bloc!)
        );
      },
      barrierDismissible: false
    );
    if(data!=null){
      bloc!.add(InitEvent());
    }
  }

  Future deleteTicketDialog(Widget child, int index) async {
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
                      Navigator.of(context).pop(state);
                    }
                  ),
                )
              ],
            ),
          );
        }
    );
    if(data!=null && data){
      bloc!.add(DeleteMessageEvent(index));
    }
  }
}

