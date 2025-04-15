import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:king_commerce/Widgets/circle_button.dart';
import 'package:king_commerce/Widgets/default_appbar.dart';
import 'package:king_commerce/Widgets/default_textfield.dart';
import 'package:king_commerce/Widgets/empty_view.dart';
import 'package:king_commerce/app_helper/enums.dart';
import 'package:king_commerce/app_helper/helper.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/module/messages/data/messages.dart';
import 'package:king_commerce/theme/app_color.dart';
import 'package:king_commerce/utils/dimension.dart';

import '../bloc/message_details_bloc.dart';
import '../bloc/message_details_event.dart';
import '../bloc/message_details_state.dart';

class MessageDetailsPage extends StatelessWidget {
  MessageDetailsBloc? bloc;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => MessageDetailsBloc()..add(InitEvent(context)),
      child: BlocBuilder<MessageDetailsBloc,MessageDetailsState>(
        builder: (context,state) => _buildPage(context,state)
      ),
    );
  }

  Widget _buildPage(BuildContext context, MessageDetailsState state) {
    bloc ??= BlocProvider.of<MessageDetailsBloc>(context);

    return Scaffold(
      appBar: DefaultAppbar(title: appLanguage().messages),
      body: Stack(
        children: [
          ListView(
            padding: EdgeInsets.only(bottom: 65.r),
            children: [
              state.messageData!=null ? state.messageData!.messages!.isNotEmpty ?
              messageView(state.messageData!) : EmptyView() : EmptyView(),
              Padding(
                padding: EdgeInsets.only(bottom:16.r)
              )
            ],
          ),
          Positioned(
            bottom: 0,
            child: Container(
              width: 1.sw,
              color: AppColor.White,
              padding: EdgeInsets.only(bottom: Dimension.paddingBottom),
              child: DefaultTextField(
                controller: bloc!.message,
                hint: appLanguage().type_a_message,
                enableValidation: false,
                suffixIcon: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                          color: AppColor.White,
                          shape: BoxShape.circle
                      ),
                      child: CircleButton(
                          loading: state.pageState == PageState.Loading,
                          onTap: ()=> bloc!.add(SendMessageEvent()),
                          loadingColor: AppColor.Primary,
                          child: Padding(
                            padding: EdgeInsets.all(8.r),
                            child: Icon(Icons.send,color: AppColor.Primary,size: 20.r,),
                          )
                      ),
                    ),
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget messageView(MessageData data) {
    return ListView.builder(
        padding: EdgeInsets.symmetric(horizontal: 10.r),
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: data.messages!.length,
        itemBuilder: (context,i){
          bool isMind=data.messages![i].sentUser==bloc!.state.auth!.data!.user!.id!.toString();
          return Container(
            alignment: isMind ? Alignment.bottomRight : Alignment.bottomLeft,
            margin: EdgeInsets.only(top: 16.r,left: isMind ? 0.2.sw : 0 ,right: isMind ? 0 : 0.2.sw),
            child: isMind ? Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: isMind ? CrossAxisAlignment.end : CrossAxisAlignment.start,
              children: [
                Container(
                    padding: EdgeInsets.symmetric(horizontal: 16.r,vertical: 5.r),
                    decoration: BoxDecoration(
                        color: isMind ? AppColor.Primary : AppColor.White,
                        borderRadius: isMind ? BorderRadius.only(bottomLeft: Radius.circular(20.r),topLeft: Radius.circular(20.r),topRight: Radius.circular(20.r)) :
                        BorderRadius.only(topRight: Radius.circular(20.r),bottomRight: Radius.circular(20.r),topLeft: Radius.circular(20.r))
                    ),
                    child: Text(data.messages![i].message!,style: appTheme(context).textTheme.bodyLarge!.copyWith(color: isMind ? AppColor.White : AppColor.Text_Color),)
                ),
                Container(
                  padding: EdgeInsets.only(top: 5.r,right: isMind ? 5.r : 0 ,left: isMind ? 0 : 5.r),
                  child: Text(Helper.getFormatDate('hh:mm a - dd MMM,yyyy', data.messages![i].createdAt!),style: appTheme(context).textTheme.bodyLarge!.copyWith(fontSize: 10.spMin),),
                )
              ],
            ) : Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: isMind ? CrossAxisAlignment.end : CrossAxisAlignment.start,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 16.r,vertical: 5.r),
                  decoration: BoxDecoration(
                      color: isMind ? AppColor.Primary : AppColor.White,
                      borderRadius: isMind ? BorderRadius.only(bottomLeft: Radius.circular(20.r),topLeft: Radius.circular(20.r),topRight: Radius.circular(20.r)) :
                      BorderRadius.only(topRight: Radius.circular(20.r),bottomRight: Radius.circular(20.r),topLeft: Radius.circular(20.r))
                  ),
                  child: Text(data.messages![i].message!,style: appTheme(context).textTheme.bodyLarge!.copyWith(color: isMind ? AppColor.White : AppColor.Text_Color),)
                ),
                Container(
                  padding: EdgeInsets.only(top: 5.r,right: !isMind ? 5.r : 0 ,left: !isMind ? 0 : 5.r),
                  child: Text(Helper.getFormatDate('hh:mm a - dd MMM,yyyy', data.messages![i].createdAt!),style: appTheme(context).textTheme.bodyLarge!.copyWith(fontSize: 10.spMin),),
                )
              ],
            ),
          );
        }
    );
  }
}

