// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// StackedDialogGenerator
// **************************************************************************

import 'package:stacked_services/stacked_services.dart';

import 'app.locator.dart';
import '../ui/dialogs/create_user/create_user_dialog.dart';
import '../ui/dialogs/send_credit/send_credit_dialog.dart';

enum DialogType { createUser, sendCredit }

void setupDialogUi() {
  final dialogService = locator<DialogService>();

  final Map<DialogType, DialogBuilder> builders = {
    DialogType.createUser:
        (context, request, completer) =>
            CreateUserDialog(request: request, completer: completer),
    DialogType.sendCredit:
        (context, request, completer) =>
            SendCreditDialog(request: request, completer: completer),
  };

  dialogService.registerCustomDialogBuilders(builders);
}
