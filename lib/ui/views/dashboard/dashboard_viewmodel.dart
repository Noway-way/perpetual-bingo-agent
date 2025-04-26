import 'package:awra_agent/app/app.dialogs.dart';
import 'package:awra_agent/app/app.locator.dart';
import 'package:awra_agent/constants/router.dart';
import 'package:awra_agent/models/agent.dart';
import 'package:awra_agent/services/auth_service.dart';
import 'package:awra_agent/services/shared_preferences_service.dart';
import 'package:awra_agent/services/user_service.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';

final _dialogService = locator<DialogService>();

final _authService = locator<AuthService>();

final _userService = locator<UserService>();

final _prefs = locator<SharedPreferencesService>();

class DashboardViewModel extends StreamViewModel<Agent> {
  Agent get agent => _userService.agent!;

  @override
  Stream<Agent> get stream => _userService.streamUser(_prefs.username!);

  bool showBalance = false;

  int selectedIndex = 0;

  Future<void> getUser() async {
    await runBusyFuture(_userService.checkForUpdate());
    if (_userService.agent == null) {
      await runBusyFuture(_userService.getAgent(_prefs.username!));
    }
  }

  void selectDestination(int index) {
    selectedIndex = index;
    rebuildUi();
  }

  void setShowBalance() {
    showBalance = !showBalance;
    rebuildUi();
  }

  void logout() async {
    // Add logout logic here
    await runBusyFuture(_authService.logout());
    router.replaceNamed(RouteNames.login.name);
  }

  void createUser() {
    _dialogService.showCustomDialog(
      variant: DialogType.createUser,
      barrierDismissible: true,
    );
    // Add create user logic here
  }

  void sendCredit() {
    _dialogService.showCustomDialog(
      variant: DialogType.sendCredit,
      barrierDismissible: true,
    );
    // Add create user logic here
  }
}
