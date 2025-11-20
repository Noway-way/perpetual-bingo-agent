import 'package:awra_agent/app/app.dialogs.dart';
import 'package:awra_agent/app/app.locator.dart';
import 'package:awra_agent/constants/router.dart';
import 'package:awra_agent/models/admin.dart';
// import 'package:awra_agent/models/branch.dart';
// import 'package:awra_agent/models/user.dart';
import 'package:awra_agent/services/auth_service.dart';
import 'package:awra_agent/services/shared_preferences_service.dart';
import 'package:awra_agent/services/user_service.dart';
// import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';

final _dialogService = locator<DialogService>();

final _authService = locator<AuthService>();

final _userService = locator<UserService>();

final _prefs = locator<SharedPreferencesService>();

class DashboardViewModel extends FutureViewModel<Admin>
    implements ReactiveViewModel {
  Admin get admin => _userService.admin!;

  List<String> get allUsers => _userService.allUsers;

  List<String> get activeUsers => _userService.activeUsers;

  @override
  Future<Admin> futureToRun() async {
    return await _userService.getAdmin(_prefs.username!);
  }

  // @override
  // Future<Admin> futureToRun() async {
  //   return await _userService.getAdmin(admin.name);
  // }

  @override
  List<ListenableServiceMixin> get listenableServices => [_userService];

  // @override
  // Future<Admin> get futureToRun => _userService.getAdmin(_prefs.username!);

  bool showBalance = false;

  int selectedIndex = 0;

  // Future<void> getUser() async {
  //   await runBusyFuture(_userService.checkForUpdate());
  //   if (_userService.agent == null) {
  //     await runBusyFuture(_userService.getAgent(_prefs.username!));
  //   }
  // }

  Future<void> getCroupiers() async {
    await runBusyFuture(_userService.allCroupiers());
  }

  Future<void> getActiveCroupiers() async {
    await runBusyFuture(_userService.activeCroupiers());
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
