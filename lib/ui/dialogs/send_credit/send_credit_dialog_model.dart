import 'package:awra_agent/app/app.locator.dart';
import 'package:awra_agent/constants/router.dart';
import 'package:awra_agent/models/admin.dart';
import 'package:awra_agent/models/transactions.dart';
import 'package:awra_agent/services/user_service.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';

final _dialogService = locator<DialogService>();

final _userService = locator<UserService>();

class SendCreditDialogModel extends BaseViewModel {
  Admin admin = _userService.admin!;

  List<String> names = _userService.allUsers;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final TextEditingController amountController = TextEditingController();

  final TextEditingController percentageController = TextEditingController();

  // String? selectedName;

  bool isDeposit = true;

  void setDepositWithdrawal() {
    isDeposit = !isDeposit;
    rebuildUi();
  }

  // void onUsernameChanged(dynamic value) {
  //   selectedName = value;
  //   names =
  //       _userService.allUsers
  //           .where((element) => element.contains(value))
  //           .toList();
  //   rebuildUi();
  // }

  void sendCredit({
    required String username,
    required String branchname,
  }) async {
    if (formKey.currentState!.validate()) {
      // Do something with the data

      final confirmation = await _dialogService.showConfirmationDialog(
        title: 'Confirm transaction',

        description: '''
Details
User: $username.$branchname
Amount: ${amountController.text} Credits
''',
      );
      if ((confirmation?.confirmed ?? false)) {
        // final splittedName = selectedName!.split('.');
        final result = await runBusyFuture(
          _userService.sendCredit(
            croupierId: username,
            branchId: branchname,
            adminId: admin.name,
            percentage: int.parse(
              percentageController.text.isEmpty
                  ? '0'
                  : percentageController.text,
            ),
            amount: int.parse(amountController.text),
            type:
                isDeposit
                    ? TransactionType.deposit
                    : TransactionType.withdrawal,
          ),
        );
        router.pop();
        if (result == "Transaction successful!") {
          _dialogService.showConfirmationDialog(
            title: result,
            description: 'You have made a success full transaction.',
          );
        } else {
          _dialogService.showConfirmationDialog(
            title: "Failed!",
            description: result,
          );
        }
      }
    }
  }
}
