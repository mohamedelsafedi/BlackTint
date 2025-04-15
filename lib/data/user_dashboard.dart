import 'package:king_commerce/data/auth.dart';

class UserDashboard {
  UserDashboard({
      this.status, 
      this.data, 
      this.error,});

  UserDashboard.fromJson(dynamic json) {
    status = json['status'];
    data = json['data'] != null ? DashboardData.fromJson(json['data']) : null;
    if (json['error'] != null) {
      error = [];
      json['error'].forEach((v) {
        error?.add(v);
      });
    }
  }
  bool? status;
  DashboardData? data;
  List<dynamic>? error;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = status;
    if (data != null) {
      map['data'] = data?.toJson();
    }
    if (error != null) {
      map['error'] = error?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

class DashboardData {
  DashboardData({
      this.user, 
      this.affilateIncome, 
      this.currentBalance, 
      this.completedOrders, 
      this.pendingOrders,});

  DashboardData.fromJson(dynamic json) {
    user = json['user'] != null ? User.fromJson(json['user']) : null;
    affilateIncome = json['affilate_income'];
    currentBalance = json['current_balance'];
    completedOrders = json['completed_orders'];
    pendingOrders = json['pending_orders'];
  }
  User? user;
  String? affilateIncome;
  String? currentBalance;
  String? completedOrders;
  String? pendingOrders;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (user != null) {
      map['user'] = user?.toJson();
    }
    map['affilate_income'] = affilateIncome;
    map['current_balance'] = currentBalance;
    map['completed_orders'] = completedOrders;
    map['pending_orders'] = pendingOrders;
    return map;
  }

}