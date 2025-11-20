import 'package:awra_agent/app/app.locator.dart';
import 'package:awra_agent/models/admin.dart';
import 'package:awra_agent/models/transactions.dart';
import 'package:awra_agent/services/user_service.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

final _userService = locator<UserService>();

class TransactionsModel extends StreamViewModel<List<Transactions>> {
  Admin get admin => _userService.admin!;

  List<Transactions>? get transactons => data;

  @override
  Stream<List<Transactions>> get stream =>
      _userService.getAgentTransactionsStream(admin.name);

  void triggerSettlement(Transactions transaction) {
    _userService.settleTransaction(transaction);
  }

  Icon selectIcon(String type) {
    switch (type) {
      case "deposit":
        return Icon(Icons.arrow_upward, color: Colors.green);
      case "withdrawal":
        return Icon(Icons.arrow_downward, color: Colors.red);
      default:
        return Icon(Icons.error, color: Colors.grey);
    }
  }
}
