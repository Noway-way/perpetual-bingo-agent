import 'package:awra_agent/constants/app_colors.dart';
import 'package:awra_agent/constants/app_styles.dart';
import 'package:awra_agent/models/transactions.dart';
// import 'package:awra_agent/ui/widgets/common_widgets.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:stacked/stacked.dart';

import 'transactions_model.dart';

class Transactions extends StackedView<TransactionsModel> {
  const Transactions({super.key});

  @override
  Widget builder(
    BuildContext context,
    TransactionsModel viewModel,
    Widget? child,
  ) {
    return viewModel.isBusy || viewModel.transactons == null
        ? LinearProgressIndicator()
        : viewModel.transactons!.isEmpty
        ? Expanded(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.swap_vert, color: AppColors.primary, size: 50),
                Center(
                  child: Text(
                    'Your transactions will show up here once you make a deposit or withdrawal',
                    textAlign: TextAlign.center,
                    style: AppTextSstyle.baseRegular.copyWith(
                      color: Colors.grey[800],
                    ),
                  ),
                ),
              ],
            ),
          ),
        )
        : Flexible(
          child: ListView.builder(
            // shrinkWrap: true,
            itemCount: viewModel.transactons!.length,
            itemBuilder:
                (context, index) => Column(
                  children: [
                    Divider(height: 5, color: Colors.grey[200]),
                    ListTile(
                      leading: viewModel.selectIcon(
                        viewModel.transactons![index].transactionType.name,
                      ),
                      title: Text(
                        NumberFormat().format(
                          viewModel.transactons![index].amount,
                        ),
                        style: AppTextSstyle.lgBold,
                      ),
                      subtitle: Row(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                viewModel.transactons![index].fromTo,
                                style: AppTextSstyle.baseRegular,
                              ),
                              Text(
                                '${viewModel.transactons![index].percentage} %'
                                    .toString(),
                                style: AppTextSstyle.baseRegular,
                              ),
                            ],
                          ),
                        ],
                      ),
                      trailing: Text(
                        DateFormat.yMEd().format(
                          viewModel.transactons![index].date,
                        ),
                      ),
                      iconColor:
                          viewModel.transactons![index].transactionType ==
                                  TransactionType.deposit
                              ? Colors.green
                              : Colors.red,
                    ),
                  ],
                ),
          ),
        );
  }

  @override
  TransactionsModel viewModelBuilder(BuildContext context) =>
      TransactionsModel();
}
