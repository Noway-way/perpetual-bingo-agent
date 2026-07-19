import 'package:awra_agent/app/app.dialogs.dart';
import 'package:awra_agent/app/app.locator.dart';
import 'package:awra_agent/models/transactions.dart';
import 'package:awra_agent/services/user_service.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:awra_agent/models/branch.dart';
import 'package:stacked_services/stacked_services.dart';

final _userService = locator<UserService>();
final _dialogService = locator<DialogService>();

// 1. Change BaseViewModel to StreamViewModel<List<Branch>>
class UserDetailsModel extends StreamViewModel<List<Branch>> {
  final _firestore = FirebaseFirestore.instance;

  final String user; // The user passed from the previous page

  // --- Fields for Tab Management (These remain the same) ---
  int _currentTabIndex = 0;
  int get currentTabIndex => _currentTabIndex;
  TabController? tabController;
  void setCurrentTabIndex(int index) {
    _currentTabIndex = index;
  }
  // ---

  UserDetailsModel({required this.user});

  String get adminId => _userService.admin!.name;

  // 2. REMOVE the old _branches list and fetchBranches/initialise methods.
  //    StreamViewModel will provide a `data` property instead.

  // 3. Implement the required `stream` getter.
  @override
  Stream<List<Branch>> get stream => _firestore
      .collection('croupier')
      .doc(user)
      .collection('branches')
      .snapshots()
      .map(
        (snapshot) =>
            snapshot.docs.map((doc) => Branch.fromJson(doc.data())).toList(),
      );

  // This method is called when the stream emits an error.
  @override
  void onError(error, StackTrace? stackTrace) {
    // You can customize error handling here
    setError(error);
  }

  void sendCredit() {
    // 4. Use the `data` property from StreamViewModel instead of `branches`
    if (data != null && data!.isNotEmpty) {
      final Branch currentBranch = data![_currentTabIndex];
      _dialogService.showCustomDialog(
        variant: DialogType.sendCredit,
        barrierDismissible: true,
        data: {'user': user, 'branch': currentBranch.name},
      );
    }
    // Add create user logic here
  }
}
