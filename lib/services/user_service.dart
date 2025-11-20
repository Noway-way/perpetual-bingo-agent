import 'package:awra_agent/app/app.locator.dart';
import 'package:awra_agent/constants/app_strings.dart';
// import 'package:awra_agent/constants/router.dart';
import 'package:awra_agent/models/admin.dart';
import 'package:awra_agent/models/branch.dart';
import 'package:awra_agent/models/credit.dart';
import 'package:awra_agent/models/transactions.dart';
import 'package:awra_agent/models/user.dart';
import 'package:awra_agent/services/auth_service.dart';

import 'package:awra_agent/services/helpers/cloud_database.dart';
import 'package:awra_agent/services/shared_preferences_service.dart';
import 'package:googleapis/androidpublisher/v3.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';

final _authService = locator<AuthService>();

final _prefs = locator<SharedPreferencesService>();

final _dialogService = locator<DialogService>();

class UserService extends CloudDatabaseService with ListenableServiceMixin {
  Admin? _admin;

  Admin? get admin => _admin;

  final ReactiveList<String> _allUsers = ReactiveList<String>();

  List<String> get allUsers => _allUsers;

  final ReactiveList<String> _activeUsers = ReactiveList<String>();

  List<String> get activeUsers => _activeUsers;

  String? _updateVersion;

  String? get updateVersion => _updateVersion;

  Future<Admin> getAdmin(String userName) async {
    _prefs.setUsername(userName);
    _admin = await getAdminData(doc: userName);
    return _admin!;
  }

  Stream<List<Transactions>> getAgentTransactionsStream(String? agentId) {
    return getTransactionsStream(agentId);
  }

  Future<String> sendCredit({
    required String croupierId,
    required String branchId,
    required String adminId,
    required num amount,
    required TransactionType type,
    required int percentage,
  }) {
    return processTransaction(
      croupierId: croupierId,
      branchId: branchId,
      adminId: adminId,
      amount: amount,
      type: type,
      percentage: percentage,
    );
  }

  // Stream<Credit> streamUserCredit({
  //   required String croupierId,
  //   required String branchId,
  // }) {
  //   return getCreditStream(croupierId: croupierId, branchId: branchId);
  // }

  Future<void> checkForUpdate() async {
    _updateVersion = await getCurrentVersion();
    if (updateVersion != AppString.currentVersion) {
      await _dialogService
          .showDialog(
            barrierDismissible: false,
            title: 'Available Update',
            description:
                'A new version of the app is available V$updateVersion. Please contact admins',
            buttonTitle: 'Ok',
          )
          .then((value) => _authService.signOut());

      // if (response != null) router.goNamed(RouteNames.login.name);
    }
  }

  Future<void> allCroupiers() async {
    _allUsers.addAll(await getAllCroupiers());
    // print('allUsers: $_allUsers');
  }

  Future<void> activeCroupiers() async {
    _activeUsers.addAll(await getRecentlyActiveCroupiers());
    // print('allUsers: $_allUsers');
  }

  UserService() {
    listenToReactiveValues([_allUsers, _activeUsers]);
  }
}
