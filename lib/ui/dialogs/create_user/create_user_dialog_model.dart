import 'package:awra_agent/app/app.locator.dart';
import 'package:awra_agent/constants/router.dart';
import 'package:awra_agent/services/auth_service.dart';
import 'package:flutter/widgets.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';

final _dialogService = locator<DialogService>();

final _authService = locator<AuthService>();

class CreateUserDialogModel extends BaseViewModel {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController branchnameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  void createUser() async {
    if (formKey.currentState!.validate()) {
      // Do something with the data
      final userName = usernameController.text.trim().toLowerCase();
      final branchName = branchnameController.text.trim().toLowerCase();
      final result = await runBusyFuture(
        _authService.createUsersAndSetupFirestore(
          name: userName,
          branchName: branchName,
          password: passwordController.text,
        ),
      );
      router.pop();

      if (result == "Users created successfully!") {
        _dialogService.showConfirmationDialog(
          title: 'User Created Successfully',

          description: '''
Admin
User: $userName
Password: ${passwordController.text}

Game
Branchname: $userName.$branchName
Password: ${passwordController.text}

www.awragames.com
''',
          cancelTitle: '',
        );
      }

      if (result.contains('exisits would you like to create a branch.')) {
        final digres = await _dialogService.showConfirmationDialog(
          title: 'Create Branch',

          description: '''
$result

Branchname: $userName.$branchName

''',
        );
        if (digres != null) {
          if (digres.confirmed) {
            final result2 = await runBusyFuture(
              _authService.createBranchAndSetupFirestore(
                name: usernameController.text,
                branchName: branchnameController.text,
                password: passwordController.text,
              ),
            );
            if (result2 == "Users created successfully!") {
              _dialogService.showConfirmationDialog(
                title: 'User Created Successfully',

                description: '''
Admin
User: $userName
Password: ${passwordController.text}

Game
Branchname: $userName.$branchName
Password: ${passwordController.text}

www.awragames.com
''',
                cancelTitle: '',
              );
            }
          }
        }
      }
      if (result.contains('Error')) {
        _dialogService.showConfirmationDialog(
          title: "Failed!",
          description: result,
        );
      }
    }
  }
}
