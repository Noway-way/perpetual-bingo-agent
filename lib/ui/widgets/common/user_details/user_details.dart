import 'package:awra_agent/models/transactions.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:awra_agent/models/branch.dart';
import 'user_details_model.dart';

class UserDetailsView extends StackedView<UserDetailsModel> {
  final String user; // User passed via navigation arguments

  const UserDetailsView({super.key, required this.user});

  @override
  Widget builder(
    BuildContext context,
    UserDetailsModel viewModel,
    Widget? child,
  ) {
    if (viewModel.isBusy || !viewModel.dataReady) {
      return Scaffold(
        appBar: AppBar(title: Text(user)),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    if (viewModel.hasError) {
      return Scaffold(
        appBar: AppBar(title: Text(user)),
        body: Center(child: Text('Error: ${viewModel.error(viewModel)}')),
      );
    }

    // 1. Check if data is available using `hasData`
    if (viewModel.data!.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text(user)),
        body: const Center(child: Text('This user has no branches.')),
      );
    }

    // 2. Use `viewModel.data` instead of `viewModel.branches`
    return DefaultTabController(
      length: viewModel.data!.length,
      child: Builder(
        builder: (context) {
          final TabController tabController = DefaultTabController.of(context);

          if (viewModel.tabController == null) {
            viewModel.tabController = tabController;
            tabController.addListener(() {
              if (!tabController.indexIsChanging) {
                viewModel.setCurrentTabIndex(tabController.index);
              }
            });
            viewModel.setCurrentTabIndex(tabController.index);
          }
          return Scaffold(
            appBar: AppBar(
              title: Text('$user Details'),
              bottom: TabBar(
                isScrollable: true,
                tabs:
                    viewModel.data!
                        .map((branch) => Tab(text: branch.name))
                        .toList(),
              ),
            ),
            body: TabBarView(
              children:
                  viewModel.data!
                      .map((branch) => _BranchDetailTab(branch: branch))
                      .toList(),
            ),
            floatingActionButton: FloatingActionButton(
              // 3. Update the FAB to get the correct branch from the data list
              onPressed: () => viewModel.sendCredit(),
              tooltip: 'Add Credit',
              child: const Icon(Icons.send),
            ),
          );
        },
      ),
    );
  }

  @override
  UserDetailsModel viewModelBuilder(BuildContext context) =>
      UserDetailsModel(user: user);

  // 4. REMOVE onViewModelReady override as it's no longer needed.
}

// Helper Widget for a single branch's content
class _BranchDetailTab extends StatelessWidget {
  final Branch branch;

  const _BranchDetailTab({required this.branch});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          branch.credit.currentCredit != null
              ? Chip(
                label: Text('Uses Offline'),
                color: WidgetStateProperty.all(Colors.blue.shade100),
              )
              : const SizedBox(),

          const SizedBox(height: 20),
          Text('Credit Status', style: Theme.of(context).textTheme.titleLarge),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  _CreditRow(
                    label: 'Available Credit',
                    value: branch.credit.availableCredit,
                  ),
                  _CreditRow(
                    label: 'Cash Earned',
                    value: branch.credit.cashEarned,
                  ),
                  branch.credit.currentCredit != null
                      ? _CreditRow(
                        label: 'Last Synced Offline Credit',
                        value: branch.credit.cashPaid,
                      )
                      : const SizedBox(),
                ],
              ),
            ),
          ),

          const SizedBox(height: 20),
          Text('Credit History', style: Theme.of(context).textTheme.titleLarge),
          branch.credit.creditHistorys.isEmpty
              ? Padding(
                padding: const EdgeInsets.only(top: 80.0),
                child: Center(child: Text('No History Available')),
              )
              : SizedBox(),
          ...branch.credit.creditHistorys.map(
            (history) => ListTile(
              title: Text('${history.creditAmount} Credit Added'),
              subtitle: Text(
                'Date: ${history.dateandtime?.toLocal().toString().split(' ')[0] ?? 'N/A'}',
              ),
              trailing: Text('${history.cashAmount} Cash'),
            ),
          ),
        ],
      ),
    );
  }
}

class _CreditRow extends StatelessWidget {
  final String label;
  final int value;
  const _CreditRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label),
          Text(
            value.toString(),
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
        ],
      ),
    );
  }
}

class _AddCreditWidget extends StatefulWidget {
  final Function(int, int) onAddCredit;
  const _AddCreditWidget({required this.onAddCredit});

  @override
  State<_AddCreditWidget> createState() => _AddCreditWidgetState();
}

class _AddCreditWidgetState extends State<_AddCreditWidget> {
  final TextEditingController _amountController = TextEditingController();
  final TextEditingController _amountPercentage = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Add Credit', style: Theme.of(context).textTheme.titleMedium),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _amountController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Credit Amount',
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            const SizedBox(width: 8),
            ElevatedButton(
              onPressed: () {
                final amount = int.tryParse(_amountController.text);
                final percentage = int.tryParse(_amountPercentage.text) ?? 0;
                if (amount != null && amount > 0) {
                  widget.onAddCredit(amount, percentage);
                  _amountController.clear();
                  FocusScope.of(context).unfocus(); // Dismiss keyboard
                }
              },
              child: const Text('Add'),
            ),
          ],
        ),
      ],
    );
  }
}
