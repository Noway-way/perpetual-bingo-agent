import 'package:awra_agent/app/app.locator.dart';
import 'package:awra_agent/constants/router.dart';
import 'package:awra_agent/services/auth_service.dart';
import 'package:flutter/widgets.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';

final _authService = locator<AuthService>();
final _dialogService = locator<DialogService>();

class LoginViewModel extends BaseViewModel {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final TextEditingController usernameController = TextEditingController();

  final TextEditingController passwordController = TextEditingController();

  bool obscureText = true;

  void login() async {
    if (formKey.currentState!.validate()) {
      setBusy(true);
      var result = await _authService.signInWithEmail(
        userName: "${usernameController.text.trim().toLowerCase()}.agent",
        password: passwordController.text,
      );

      if (result is bool) {
        if (result) {
          router.goNamed(RouteNames.dashboard.name);
        } else {
          await _dialogService.showDialog(
            title: 'Login Failure',
            description:
                'Something went wrong. Please contact the administrators/Owners.',
          );
        }
      } else {
        String? description;
        switch (result) {
          case 'invalid-credential':
            description =
                "The username or password is incorrect. Please make sure you entered the correct credientials";
          case 'network-request-failed' || 'unknown-error':
            description = "Please check your internet connection";
          default:
            description = result;
        }
        await _dialogService.showDialog(
          title: 'Login Failure',
          description: description,
        );
      }
      setBusy(false);
    }
  }

  void tooglePassword() {
    obscureText = !obscureText;
    notifyListeners();
  }
}
