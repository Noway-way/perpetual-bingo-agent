import 'package:awra_agent/constants/constants.dart';
import 'package:awra_agent/ui/widgets/common_widgets.dart';
import 'package:flutter/material.dart';
import 'package:awra_agent/ui/common/ui_helpers.dart';
import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';

import 'create_user_dialog_model.dart';

class CreateUserDialog extends StackedView<CreateUserDialogModel> {
  final DialogRequest request;
  final Function(DialogResponse) completer;

  const CreateUserDialog({
    required this.request,
    required this.completer,
    super.key,
  });

  @override
  Widget builder(
    BuildContext context,
    CreateUserDialogModel viewModel,
    Widget? child,
  ) {
    return viewModel.isBusy
        ? loadingScreen()
        : Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          backgroundColor: Colors.white,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: Form(
              key: viewModel.formKey,
              child: Padding(
                padding: const EdgeInsets.only(
                  left: 20,
                  right: 20,
                  // bottom: MediaQuery.of(context).viewInsets.bottom
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  // crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Create User', style: AppTextSstyle.xl2Bold),
                    verticalSpaceSmall,
                    buildTextForm(
                      context: context,
                      controller: viewModel.usernameController,
                      label: 'Username',
                      validator: AppValidators.requiredValidator,
                    ),
                    buildTextForm(
                      context: context,
                      controller: viewModel.branchnameController,
                      label: 'Branchname',
                      validator: AppValidators.requiredValidator,
                    ),
                    buildTextForm(
                      context: context,
                      controller: viewModel.passwordController,
                      label: 'Password',
                      validator: AppValidators.requiredValidator,
                    ),
                    verticalSpaceSmall,
                    Flexible(
                      flex: 1,
                      child: buildElevatedButton(
                        width: double.infinity,
                        context: context,
                        onPressed: viewModel.createUser,
                        label: 'Create',
                        lableStyle: AppTextSstyle.baseSemiBold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
  }

  @override
  CreateUserDialogModel viewModelBuilder(BuildContext context) =>
      CreateUserDialogModel();
}
