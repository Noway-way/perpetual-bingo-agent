import 'package:awra_agent/app/app.locator.dart';
import 'package:awra_agent/constants/router.dart';
import 'package:awra_agent/models/agent.dart';
import 'package:awra_agent/models/transactions.dart';
import 'package:awra_agent/services/user_service.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';

final _dialogService = locator<DialogService>();

final _userService = locator<UserService>();

class SendCreditDialogModel extends BaseViewModel {
  Agent agent = _userService.agent!;

  List<String> names = [];

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final TextEditingController amountController = TextEditingController();

  String? selectedName;

  bool isDeposit = true;

  void setDepositWithdrawal() {
    isDeposit = !isDeposit;
    rebuildUi();
  }

  void onUsernameChanged(dynamic value) {
    selectedName = value;
    names =
        agent.users.values
            .map((e) => e as String)
            .where((element) => element.contains(value))
            .toList();
    rebuildUi();
  }

  void sendCredit() async {
    if (formKey.currentState!.validate()) {
      // Do something with the data

      final confirmation = await _dialogService.showConfirmationDialog(
        title: 'Confirm transaction',

        description: '''
Details
User: $selectedName
Amount: ${amountController.text} Credits
''',
      );
      if ((confirmation?.confirmed ?? false) && selectedName != null) {
        final splittedName = selectedName!.split('.');
        final result = await runBusyFuture(
          _userService.sendCredit(
            croupierId: splittedName[0],
            branchId: splittedName[1],
            agentId: agent.name,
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
