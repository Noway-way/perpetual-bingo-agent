import 'package:awra_agent/app/app.locator.dart';
import 'package:awra_agent/constants/app_strings.dart';
// import 'package:awra_agent/constants/router.dart';
import 'package:awra_agent/models/agent.dart';
import 'package:awra_agent/models/credit.dart';
import 'package:awra_agent/models/transactions.dart';
import 'package:awra_agent/services/auth_service.dart';

import 'package:awra_agent/services/helpers/cloud_database.dart';
import 'package:awra_agent/services/shared_preferences_service.dart';
import 'package:stacked_services/stacked_services.dart';

final _authService = locator<AuthService>();

final _prefs = locator<SharedPreferencesService>();

final _dialogService = locator<DialogService>();

class UserService extends CloudDatabaseService {
  Agent? _agent;

  Agent? get agent => _agent;

  String? _updateVersion;

  String? get updateVersion => _updateVersion;

  Future<Agent?> getAgent(String userName) async {
    try {
      final userData = await fetchData(path: AppString.agents, doc: userName);

      if (userData == null) return null;

      final user = Agent.fromJson(userData);
      _agent = user;

      _prefs.saveUserPrefs(user);

      return user;
    } catch (e) {
      rethrow;
    }
  }

  Stream<Agent> streamUser(String userName) {
    final userData = getUserStream(doc: userName);
    userData.listen((event) => _agent = event);
    return userData;
  }

  Stream<List<Transactions>> getAgentTransactionsStream(String? agentId) {
    return getTransactionsStream(agentId);
  }

  Future<String> sendCredit({
    required String croupierId,
    required String branchId,
    required String agentId,
    required num amount,
    required TransactionType type,
  }) {
    return processTransaction(
      croupierId: croupierId,
      branchId: branchId,
      agentId: agentId,
      amount: amount,
      type: type,
    );
  }

  Stream<Credit> streamUserCredit({
    required String croupierId,
    required String branchId,
  }) {
    return getCreditStream(croupierId: croupierId, branchId: branchId);
  }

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
}
