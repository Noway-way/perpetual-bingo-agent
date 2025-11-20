import 'package:awra_agent/constants/constants.dart';
import 'package:awra_agent/ui/widgets/common_widgets.dart';

import 'package:flutter/material.dart';
import 'package:awra_agent/ui/common/ui_helpers.dart';

import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';

import 'send_credit_dialog_model.dart';

class SendCreditDialog extends StackedView<SendCreditDialogModel> {
  final DialogRequest request;
  final Function(DialogResponse) completer;

  const SendCreditDialog({
    required this.request,
    required this.completer,
    super.key,
  });

  @override
  Widget builder(
    BuildContext context,
    SendCreditDialogModel viewModel,
    Widget? child,
  ) {
    return viewModel.isBusy
        ? loadingScreen()
        : Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),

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
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: viewModel.isDeposit ? 'Send ' : 'Withdraw ',
                            style: AppTextSstyle.xl2Bold.copyWith(
                              color:
                                  viewModel.isDeposit
                                      ? Colors.green
                                      : Colors.red,
                            ),
                          ),
                          TextSpan(
                            text: 'Credit',
                            style: AppTextSstyle.xl2Bold.copyWith(
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // verticalSpaceSmall,
                    // Autocomplete(
                    //   optionsBuilder: (textEditingValue) {
                    //     if (textEditingValue.text.isEmpty) {
                    //       return const Iterable<String>.empty();
                    //     }
                    //     return viewModel.names
                    //         .where(
                    //           (element) => element.toLowerCase().contains(
                    //             textEditingValue.text.toLowerCase(),
                    //           ),
                    //         )
                    //         .toList();
                    //   },
                    //   fieldViewBuilder: (
                    //     context,
                    //     controller,
                    //     focusNode,
                    //     onFieldSubmitted,
                    //   ) {
                    //     return TextFormField(
                    //       controller: controller,
                    //       focusNode: focusNode,
                    //       validator: AppValidators.cropierValidator,
                    //       decoration: InputDecoration(
                    //         labelText: "username",
                    //         border: OutlineInputBorder(
                    //           borderRadius: AppBorderRadius.large,
                    //         ),
                    //       ),
                    //     );
                    //   },
                    //   onSelected: (value) {
                    //     viewModel.onUsernameChanged(value);
                    //   },
                    // ),
                    verticalSpaceMedium,

                    Flexible(
                      child: buildTextForm(
                        context: context,
                        controller: viewModel.amountController,
                        label: 'amount',
                        validator: AppValidators.amountValidator,
                      ),
                    ),

                    viewModel.isDeposit
                        ? verticalSpaceSmall
                        : const SizedBox.shrink(),
                    viewModel.isDeposit
                        ? Flexible(
                          child: buildTextForm(
                            context: context,
                            controller: viewModel.percentageController,
                            label: 'percentage',
                            // validator: AppValidators.amountValidator,
                          ),
                        )
                        : const SizedBox.shrink(),

                    verticalSpaceSmall,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          flex: 1,
                          child: buildElevatedButton(
                            width: double.infinity,
                            context: context,
                            onPressed:
                                () => viewModel.sendCredit(
                                  username: request.data['user'],
                                  branchname: request.data['branch'],
                                ),
                            label: 'Send',
                            lableStyle: AppTextSstyle.baseSemiBold,
                          ),
                        ),
                        horizontalSpaceTiny,

                        IconButton(
                          onPressed: viewModel.setDepositWithdrawal,
                          icon: Icon(
                            size: 30,
                            viewModel.isDeposit
                                ? Icons.arrow_upward_rounded
                                : Icons.arrow_downward_rounded,
                            color:
                                viewModel.isDeposit ? Colors.green : Colors.red,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
  }

  @override
  SendCreditDialogModel viewModelBuilder(BuildContext context) =>
      SendCreditDialogModel();

  // @override
  // void onViewModelReady(SendCreditDialogModel viewModel) {
  //   // TODO: implement onViewModelReady
  //   super.onViewModelReady(viewModel);
  // }
}
