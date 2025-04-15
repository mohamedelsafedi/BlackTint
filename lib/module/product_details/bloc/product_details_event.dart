
import 'package:flutter/cupertino.dart';
import 'package:king_commerce/data/auth.dart';

abstract class Product_detailsEvent {}

class InitEvent extends Product_detailsEvent {
  BuildContext context;

  InitEvent({required this.context});
}
class ActiveComment extends Product_detailsEvent {
  ActiveComment();
}

class AddToCartEvent extends Product_detailsEvent {
  BuildContext context;

  AddToCartEvent({required this.context});
}

class AddToFavouriteEvent extends Product_detailsEvent {
  BuildContext context;

  AddToFavouriteEvent(this.context);
}

class LoginEvent extends Product_detailsEvent {
  Auth auth;
  LoginEvent(this.auth);
}

class CountChangeEvent extends Product_detailsEvent{
  int change;

  CountChangeEvent(this.change);
}
class ChangeColorEvent extends Product_detailsEvent{
  int index;

  ChangeColorEvent(this.index);
}
class ChangeSizeEvent extends Product_detailsEvent{
  int index;

  ChangeSizeEvent(this.index);
}
class ChangeAttributesEvent extends Product_detailsEvent{
  int index,position;

  ChangeAttributesEvent(this.index,this.position);
}

class SubmitReviewEvent extends Product_detailsEvent{}
class StoreCommentEvent extends Product_detailsEvent{}
class UpdateCommentEvent extends Product_detailsEvent{
  int commentIndex;

  UpdateCommentEvent(this.commentIndex);
}
class DeleteCommentEvent extends Product_detailsEvent{
  int commentIndex;

  DeleteCommentEvent(this.commentIndex);
}
class StoreCommentReplyEvent extends Product_detailsEvent{
  int commentIndex;

  StoreCommentReplyEvent(this.commentIndex);
}
class UpdateCommentReplyEvent extends Product_detailsEvent{
  int commentIndex,replyIndex;

  UpdateCommentReplyEvent(this.commentIndex,this.replyIndex);
}
class DeleteCommentReplyEvent extends Product_detailsEvent{
  int commentIndex,replyIndex;

  DeleteCommentReplyEvent(this.commentIndex,this.replyIndex);
}
