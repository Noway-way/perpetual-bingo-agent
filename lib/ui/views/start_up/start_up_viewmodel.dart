// import 'package:awra_agent/services/authentication_service.dart';
import 'package:awra_agent/app/app.locator.dart';
import 'package:awra_agent/constants/router.dart';
import 'package:awra_agent/services/auth_service.dart';
import 'package:awra_agent/services/shared_preferences_service.dart';
import 'package:stacked/stacked.dart';

final _authService = locator<AuthService>();
final _prefs = locator<SharedPreferencesService>();

class StartUpViewModel extends BaseViewModel {
  // Place anything here that needs to happen before we get into the application
  void runStartupLogic() async {
    await _prefs.init();
    if (_authService.loggedIn &&
        (_prefs.username != null && _prefs.username!.isNotEmpty)) {
      router.goNamed(RouteNames.dashboard.name);
    } else {
      router.goNamed(RouteNames.login.name);
    }
  }
}
