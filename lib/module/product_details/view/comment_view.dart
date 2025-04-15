import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:king_commerce/Widgets/app_expansiontile.dart';
import 'package:king_commerce/Widgets/circle_button.dart';
import 'package:king_commerce/Widgets/default_button.dart';
import 'package:king_commerce/Widgets/default_dialog.dart';
import 'package:king_commerce/Widgets/default_textfield.dart';
import 'package:king_commerce/Widgets/list_animation.dart';
import 'package:king_commerce/Widgets/network_image.dart';
import 'package:king_commerce/app_helper/assets.dart';
import 'package:king_commerce/app_helper/helper.dart';
import 'package:king_commerce/data/product_details.dart';
import 'package:king_commerce/main.dart';
import 'package:king_commerce/module/product_details/bloc/product_details_bloc.dart';
import 'package:king_commerce/module/product_details/bloc/product_details_event.dart';
import 'package:king_commerce/module/product_details/bloc/product_details_state.dart';
import 'package:king_commerce/module/product_details/view/required_login_view.dart';
import 'package:king_commerce/theme/app_color.dart';

class CommentView extends StatefulWidget {

  CommentView({Key? key}) : super(key: key);

  @override
  State<CommentView> createState() => _CommentViewState();
}

class _CommentViewState extends State<CommentView> with AutomaticKeepAliveClientMixin{
  Product_detailsBloc? bloc;

  @override
  Widget build(BuildContext context) {
    bloc ??= BlocProvider.of<Product_detailsBloc>(context);
    return BlocBuilder<Product_detailsBloc,Product_detailsState>(builder: (context,state){
      return ListView(
        shrinkWrap: true,
        padding: EdgeInsets.zero,
        physics: const NeverScrollableScrollPhysics(),
        children: [
          bloc!.state.product!.data!.comments!.isNotEmpty ? ListView.builder(
            shrinkWrap: true,
            padding: EdgeInsets.zero,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: bloc!.state.product!.data!.comments!.length,
            itemBuilder: (context,index){
              return ListAnimation(
                  index: index,
                  child: commentList(bloc!.state.product!.data!.comments![index],index)
              );
            },
          ) : Container(
            margin: EdgeInsets.symmetric(vertical: 16.r),
            width: 1.sw,
            child: Column(
              children: [
                SvgPicture.asset(Assets.comment,height: 0.2.sh,),
                10.verticalSpace,
                Text(appLanguage(context).there_arent_any_comments_for_this_product_yet,style: appTheme(context).textTheme.bodyLarge,)
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.only(top: 20.r,bottom: 12.r),
            child: bloc!.state.auth!=null ? !state.commentActive ? DefaultButton(
              backgroundColor: AppColor.Background,
              borderColor: AppColor.Primary,
              buttonType: ButtonType.BORDER,
              onTap: ()=> bloc!.add(ActiveComment()),
              child: Text(
                appLanguage().leave_a_comment,
                style: appTheme().textTheme.headlineLarge!.copyWith(color: AppColor.Primary,fontSize: 18.spMin),
              ),
            ) : commentBox(
              controller: bloc!.comment,
              loading: state.commentSubmitLoading,
              onCloase: ()=> bloc!.add(ActiveComment()),
              onSubmit: ()=> bloc!.add(StoreCommentEvent())
            ) : RequiredLoginView(message: appLanguage().to_leave_a_comment),
          ),
          16.verticalSpace
        ],
      );
    });
  }

  Widget commentList(Comments comment,int index,{bool isDialog=false}) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppExpansionTile(
          key: !isDialog ? comment.expansionController : null,
          initiallyExpanded: true,
          title: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              !comment.editEnable! ? Container(
                margin: EdgeInsets.symmetric(vertical: 8.r),
                child: Stack(
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                            clipBehavior: Clip.antiAlias,
                            decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppColor.White,
                                border: Border.all(color: AppColor.Primary,width: 2)
                            ),
                            child: ClipOval(
                              child: CachedImage(
                                imageUrl: comment.userImage,
                                width: 50.r,
                                height: 50.r,
                              ),
                            )
                        ),
                        Expanded(
                          child: Container(
                            margin: EdgeInsets.only(left: 10.r),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: EdgeInsets.only(top: 5.r),
                                  child: Text(comment.name ?? '',style: appTheme().textTheme.headlineMedium,),
                                ),
                                Padding(
                                  padding: EdgeInsets.only(top: 5.r),
                                  child:Text(comment.comment ?? '',style: appTheme().textTheme.bodyMedium!.copyWith(fontSize: 10.spMin),),
                                ),
                              ],
                            ),
                          ),
                        )
                      ],
                    ),
                    Positioned(
                      top: 0,
                      right: 0,
                      child: Visibility(
                        visible: !isDialog,
                        child: Row(
                          children: [
                            bloc!.state.auth!=null ? InkWell(
                              onTap: (){
                                comment.expansionController.currentState!.expand();
                                if(!bloc!.state.product!.data!.comments![index].replyEnable!) {
                                  bloc!.state.product!.data!.comments![index].replyEnable = true;
                                  bloc!.emit(bloc!.state.clone(product: bloc!.state.product));
                                }
                              },
                              child: Icon(Icons.reply,color: AppColor.Primary,),
                            ):Container(),
                            bloc!.state.auth!=null ? Visibility(
                              visible: comment.userId==bloc!.state.auth!.data!.user!.id.toString(),
                              child: Padding(
                                padding: EdgeInsets.only(left: 10.r),
                                child: InkWell(
                                  onTap: (){
                                    if(!bloc!.state.product!.data!.comments![index].editEnable!) {
                                      bloc!.state.product!.data!.comments![index].textEditingController!.text = bloc!.state.product!.data!.comments![index].comment!;
                                      bloc!.state.product!.data!.comments![index].editEnable = true;
                                      bloc!.emit(bloc!.state.clone(product: bloc!.state.product));
                                    }
                                  },
                                  child: Icon(Icons.edit,color: AppColor.Primary,),
                                ),
                              ),
                            ) : Container(),
                            bloc!.state.auth!=null ? Visibility(
                              visible: comment.userId==bloc!.state.auth!.data!.user!.id.toString(),
                              child: Padding(
                                padding: EdgeInsets.only(left: 10.r),
                                child: InkWell(
                                  onTap: (){
                                    deleteCommentDialog(
                                        onEvent: ()=> bloc!.add(DeleteCommentEvent(index)),
                                        child: commentList(comment,index,isDialog:true)
                                    );
                                  },
                                  child: Icon(Icons.delete_outline,color: AppColor.Red,),
                                ),
                              ),
                            ) : Container(),
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child:Text(Helper.getFormatDate('dd-MM-yyyy', comment.createdAt!),style: appTheme().textTheme.bodyMedium!.copyWith(color: AppColor.Grey,fontSize: 10.spMin)),
                    )
                  ],
                ),
              ) : commentBox(
                  controller: comment.textEditingController!,
                  loading: comment.loading!,
                  isEdit: true,
                  onCloase: (){
                    bloc!.state.product!.data!.comments![index].editEnable = false;
                    bloc!.emit(bloc!.state.clone(product: bloc!.state.product));
                  },
                  onSubmit: ()=> bloc!.add(UpdateCommentEvent(index))
              )
            ],
          ),
          children: [
            Divider(thickness: 1,color: AppColor.Primary,height: 1.r,),
            IntrinsicHeight(
              child: Row(
                children: [
                  16.horizontalSpace,
                  VerticalDivider(
                    thickness: 1,
                    width: 1,
                    color: AppColor.Primary,
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: (comment.replies ?? []).asMap().map((replyIndex,e) => MapEntry(
                              replyIndex,
                              commentReplayItem(e,index,replyIndex,isDialog: isDialog)
                          )).values.toList(),
                        ),
                        if(comment.replyEnable!)
                          Container(
                            color: AppColor.Primary.withOpacity(0.05),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 16.r),
                                  child: commentBox(
                                    controller: comment.replyTextEditingController!,
                                    isReply: true,
                                    loading: comment.loading!,
                                    backgroundColor: AppColor.White,
                                    onCloase: (){
                                      bloc!.state.product!.data!.comments![index].replyEnable = false;
                                      bloc!.emit(bloc!.state.clone(product: bloc!.state.product));
                                    },
                                    onSubmit: ()=> bloc!.add(StoreCommentReplyEvent(index))
                                  ),
                                ),
                                16.verticalSpace,
                                if(comment.replies!.isEmpty)
                                  Divider(thickness: 1,color: AppColor.Primary,height: 1.r,),
                              ],
                            ),
                          )
                      ],
                    ),
                  ),
                ],
              ),
            ),
            if(comment.replies!.isNotEmpty)
              Container(
                color: AppColor.Primary,
                height: 1.r,
                margin: EdgeInsets.only(left: 16.r),
              ),
          ],
        ),
      ],
    );
  }

  Widget commentReplayItem(Replies replies,int commentIndex,int index,{bool isDialog=false}){
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        !replies.editEnable! ? Container(
          padding: EdgeInsets.only(top: 8.r,left: 16.r,right: 16.r,bottom: 8.r),
          color: AppColor.Primary.withAlpha(15),
          child: Stack(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                      clipBehavior: Clip.antiAlias,
                      decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColor.White,
                          border: Border.all(color: AppColor.Primary,width: 2)
                      ),
                      child: ClipOval(
                        child: CachedImage(
                          imageUrl: replies.userImage,
                          width: 50.r,
                          height: 50.r,
                        ),
                      )
                  ),
                  Expanded(
                    child: Container(
                      margin: EdgeInsets.only(left: 10.r),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Padding(
                            padding: EdgeInsets.only(top: 5.r),
                            child: Text(replies.name ?? '',style: appTheme().textTheme.headlineMedium,),
                          ),
                          Padding(
                            padding: EdgeInsets.only(top: 5.r),
                            child:Text(replies.comment ?? '',style: appTheme().textTheme.bodyMedium!.copyWith(fontSize: 10.spMin),),
                          ),
                        ],
                      ),
                    ),
                  )
                ],
              ),
              Positioned(
                top: 0,
                right: 0,
                child: Visibility(
                  visible: !isDialog,
                  child: Row(
                    children: [
                      bloc!.state.auth!=null ? Visibility(
                        visible: replies.userId==bloc!.state.auth!.data!.user!.id.toString(),
                        child: Padding(
                          padding: EdgeInsets.only(left: 10.r),
                          child: InkWell(
                            onTap: (){
                              if(!bloc!.state.product!.data!.comments![commentIndex].replies![index].editEnable!) {
                                bloc!.state.product!.data!.comments![commentIndex].replies![index].textEditingController!.text = bloc!.state.product!.data!.comments![commentIndex].replies![index].comment!;
                                bloc!.state.product!.data!.comments![commentIndex].replies![index].editEnable = true;
                                bloc!.emit(bloc!.state.clone(product: bloc!.state.product));
                              }
                            },
                            child: Icon(Icons.edit,color: AppColor.Primary,),
                          ),
                        ),
                      ) : Container(),
                      bloc!.state.auth!=null ? Visibility(
                        visible: replies.userId==bloc!.state.auth!.data!.user!.id.toString(),
                        child: Padding(
                          padding: EdgeInsets.only(left: 10.r),
                          child: InkWell(
                            onTap: () {
                              deleteCommentDialog(
                                onEvent: ()=> bloc!.add(DeleteCommentReplyEvent(commentIndex, index)),
                                child: commentReplayItem(replies,commentIndex,index,isDialog:true)
                              );
                            },
                            child: Icon(Icons.delete_outline,color: AppColor.Red,),
                          ),
                        ),
                      ) : Container(),
                    ],
                  ),
                ),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child:Text(Helper.getFormatDate('dd-MM-yyyy', replies.createdAt!),style: appTheme().textTheme.bodyMedium!.copyWith(color: AppColor.Grey,fontSize: 10.spMin)),
              )
            ],
          ),
        ) : Container(
          padding: EdgeInsets.symmetric(horizontal: 16.r).copyWith(bottom: 10.r),
          color: AppColor.Primary.withOpacity(0.05),
          child: commentBox(
              controller: replies.textEditingController!,
              loading: replies.loading!,
              isReply: true,
              isEdit: true,
              backgroundColor: AppColor.White,
              onCloase: (){
                bloc!.state.product!.data!.comments![commentIndex].replies![index].editEnable = false;
                bloc!.emit(bloc!.state.clone(product: bloc!.state.product));
              },
              onSubmit: ()=> bloc!.add(UpdateCommentReplyEvent(commentIndex, index))
          ),
        ),
      ],
    );
  }

  Widget commentBox({required TextEditingController controller,Color? backgroundColor,bool isReply = false,bool isEdit = false,bool loading = false,VoidCallback? onCloase,required VoidCallback onSubmit}){
    return Container(
      margin: EdgeInsets.only(top: 16.r),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(isReply ? (isEdit ? appLanguage().edit_reply : appLanguage().write_reply) : (isEdit ? appLanguage().edit_comment : appLanguage().write_comment),style: appTheme().textTheme.headlineSmall,),
              InkWell(
                onTap: onCloase,
                child: Icon(Icons.cancel,color: AppColor.Red,)
              )
            ],
          ),
          Padding(
            padding: EdgeInsets.only(top: 10.r),
            child: DefaultTextField(
                controller: controller,
                hint: isReply ? appLanguage().write_your_replay : appLanguage().write_your_comment_here,
                backgroundColor: backgroundColor ?? AppColor.Primary.withOpacity(0.05),
                suffixIcon: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: AppColor.White,
                        shape: BoxShape.circle
                      ),
                      child: CircleButton(
                        loading: loading,
                        onTap: onSubmit,
                        loadingColor: AppColor.Primary,
                        child: Padding(
                          padding: EdgeInsets.all(8.r),
                          child: Icon(Icons.send,color: AppColor.Primary,size: 20.r,),
                        )
                      ),
                    ),
                  ],
                )
            ),
          ),
        ],
      ),
    );
  }

  @override
  // TODO: implement wantKeepAlive
  bool get wantKeepAlive => true;

  Future deleteCommentDialog({required VoidCallback onEvent,required Widget child}) async {
    var data = await  showDialog(
      context: appContext,
      builder: (context){
        return DefaultDialog(
          title: appLanguage().delete_comment,
          titleColor: AppColor.Red,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(appLanguage().are_you_sure_to_delete_this_comment,style: appTheme().textTheme.bodyLarge,),
              10.verticalSpace,
              child,
            ],
          ),
          onButtonClick: (state){
            backPage(state);
          },
        );
      }
    );
    if(data){
      onEvent();
    }
  }
}
