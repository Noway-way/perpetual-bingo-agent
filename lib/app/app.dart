import 'package:awra_agent/services/auth_service.dart';
import 'package:awra_agent/services/google_sheets_service.dart';
import 'package:awra_agent/services/shared_preferences_service.dart';
import 'package:awra_agent/services/user_service.dart';
import 'package:stacked/stacked_annotations.dart';
import 'package:stacked_services/stacked_services.dart';

import 'package:awra_agent/ui/dialogs/create_user/create_user_dialog.dart';

import 'package:awra_agent/ui/dialogs/send_credit/send_credit_dialog.dart';

// @stacked-import
@StackedApp(
  routes: [
    // @stacked-route
  ],
  dependencies: [
    LazySingleton(classType: AuthService),
    LazySingleton(classType: UserService),
    LazySingleton(classType: DialogService),
    LazySingleton(classType: SharedPreferencesService),
    FactoryWithParam(classType: GoogleSheetsService),

    // @stacked-service
  ],
  dialogs: [
    StackedDialog(classType: CreateUserDialog),
    StackedDialog(classType: SendCreditDialog),
    // @stacked-dialog
  ],
)
class App {}
