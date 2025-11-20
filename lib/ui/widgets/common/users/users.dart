import 'package:awra_agent/constants/app_styles.dart';
import 'package:awra_agent/constants/router.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

import 'users_model.dart';

class Users extends StackedView<UsersModel> {
  const Users({super.key});

  @override
  Widget builder(BuildContext context, UsersModel viewModel, Widget? child) {
    return RefreshIndicator(
      onRefresh: viewModel.refreshUsers,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              onChanged:
                  viewModel
                      .filterUsers, // Call the filter method on every change
              decoration: InputDecoration(
                labelText: 'Search Users',
                hintText: 'Enter name to search...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10.0),
                ),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: viewModel.filteredUsers.length,
              itemBuilder: (context, index) {
                final String user = viewModel.filteredUsers[index];
                return ListTile(
                  onTap:
                      () => router.pushNamed(
                        RouteNames.userdetails.name,
                        pathParameters: {'user': user},
                      ), // <--- NEW: Tap handler
                  leading: CircleAvatar(
                    backgroundColor: Colors.blueGrey.shade200,
                    child: Text(user.substring(0, 1).toUpperCase()),
                  ),
                  title: Text(user),
                  // subtitle: Text(user),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  @override
  UsersModel viewModelBuilder(BuildContext context) => UsersModel();

  // New: Override to call initialise() when the model is ready.
  @override
  void onViewModelReady(UsersModel viewModel) {
    viewModel.initialise();
    super.onViewModelReady(viewModel);
  }
}
