import 'package:awra_agent/constants/app_styles.dart';
import 'package:awra_agent/constants/app_validators.dart';
import 'package:awra_agent/ui/common/ui_helpers.dart';
import 'package:awra_agent/ui/widgets/common_widgets.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

import 'login_viewmodel.dart';

class LoginView extends StackedView<LoginViewModel> {
  const LoginView({super.key});

  @override
  Widget builder(
    BuildContext context,
    LoginViewModel viewModel,
    Widget? child,
  ) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body:
          viewModel.isBusy
              ? loadingScreen()
              : Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Form(
                  key: viewModel.formKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Awra agent', style: AppTextSstyle.xl4SemiBold),
                      verticalSpaceLarge,
                      buildTextForm(
                        context: context,
                        validator: AppValidators.requiredValidator,
                        controller: viewModel.usernameController,
                        label: 'Username',
                      ),
                      verticalSpaceSmall,
                      buildTextForm(
                        context: context,
                        validator: AppValidators.requiredValidator,
                        controller: viewModel.passwordController,
                        label: 'Password',
                        obscureText: viewModel.obscureText,
                        onFieldSubmitted: (p0) => viewModel.login(),
                        onPressed: viewModel.tooglePassword,
                        password: true,
                      ),
                      verticalSpaceMedium,
                      buildElevatedButton(
                        context: context,
                        onPressed: viewModel.login,
                        label: 'Login',
                        width: double.infinity,
                      ),
                    ],
                  ),
                ),
              ),
    );
  }

  @override
  LoginViewModel viewModelBuilder(BuildContext context) => LoginViewModel();
}
