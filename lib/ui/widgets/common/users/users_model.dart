import 'package:awra_agent/app/app.locator.dart';
import 'package:awra_agent/services/user_service.dart';
import 'package:stacked/stacked.dart';

final _userService = locator<UserService>();

class UsersModel extends BaseViewModel {
  List<String> get allUsers => _userService.allUsers;
  List<String> _filteredUsers = [];
  List<String> get filteredUsers => _filteredUsers;

  String _searchText = '';

  // Initialise the filtered list to contain all users.
  void initialise() {
    _filteredUsers = List.from(allUsers);
    notifyListeners();
  }

  Future<void> refreshUsers() async {
    setBusy(true);
    await _userService.allCroupiers();
    initialise();
    setBusy(false);
  }

  // Called when the search text changes.
  void filterUsers(String query) {
    _searchText = query.toLowerCase();

    if (_searchText.isEmpty) {
      // If the query is empty, show all users.
      _filteredUsers = List.from(allUsers);
    } else {
      // Filter the allUsers list based on the search text.
      _filteredUsers =
          allUsers
              .where((user) => user.toLowerCase().contains(_searchText))
              .toList();
    }
    // Notify the UI to rebuild with the new filtered list.
    notifyListeners();
  }
}
