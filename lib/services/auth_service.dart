import 'package:awra_agent/app/app.locator.dart';
import 'package:awra_agent/constants/app_strings.dart';
import 'package:awra_agent/constants/bingo_defaults.dart';
import 'package:awra_agent/constants/router.dart';
import 'package:awra_agent/models/admin.dart';
import 'package:awra_agent/models/branch.dart';
import 'package:awra_agent/models/user.dart';
import 'package:awra_agent/services/google_sheets_service.dart';
import 'package:awra_agent/services/helpers/cloud_database.dart';
import 'package:awra_agent/services/user_service.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:uuid/uuid.dart';

final _userService = locator<UserService>();

final _gsheet1 = locator<GoogleSheetsService>(param1: dotenv.get('SHEET_ID_1'));
// final _gsheet2 = locator<GoogleSheetsService>(param1: dotenv.get('SHEET_ID_2'));

class AuthService extends CloudDatabaseService {
  final firebaseAuth = FirebaseAuth.instance;

  User? get currentUser => firebaseAuth.currentUser;

  bool get loggedIn => currentUser != null;

  Future signInWithEmail({
    required String userName,
    required String password,
  }) async {
    final List<String> splittedUsername = userName.split('.');
    try {
      final data = await firebaseAuth.signInWithEmailAndPassword(
        email: userName + AppString.domain,
        password: password,
      );

      if (data.user != null) {
        await _userService.getAdmin(splittedUsername[0]);
      }

      return true;
    } on FirebaseAuthException catch (e) {
      debugPrint('$e ---------- Error on FirebaseAuthException');
      return e.code;
    } catch (e) {
      debugPrint('$e ---------- Error on Signin');
      return e.toString();
    }
  }

  Future<void> sendPasswordReset({required String email}) async {
    try {
      await firebaseAuth.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (_) {
      rethrow;
    } catch (_) {
      rethrow;
    }
  }

  Future<void> signOut() async {
    await firebaseAuth.signOut();
    router.goNamed(RouteNames.login.name);
  }

  Future<String> createUsersAndSetupFirestore({
    required String name,
    required String branchName,
    required String password,
  }) async {
    // FirebaseAuth auth = FirebaseAuth.instance;
    // FirebaseFirestore firestore = FirebaseFirestore.instance;
    Admin admin = _userService.admin!;

    String email1 = "$name${AppString.domain}";
    String email2 = "$name.$branchName${AppString.domain}";
    UserCredential user1;

    try {
      // Create first user
      final data = await _userService.fetchData(
        path: AppString.users,
        doc: name,
      );

      if (data != null) {
        throw 'User "${data['username']}" already exisits would you like to create a branch.';
      }

      user1 = await firebaseAuth.createUserWithEmailAndPassword(
        email: email1,
        password: password,
      );

      // Create second user
      await firebaseAuth.createUserWithEmailAndPassword(
        email: email2,
        password: password,
      );

      final appuser = AppUser(
        id: user1.user!.uid,
        email: user1.user!.email,
        username: name,
        photoUrl: user1.user!.photoURL,
        createdAt: DateTime.now(),
      );

      final Branch branch = Branch(
        id: Uuid().v4(),
        name: branchName,
        settingOptions: BingoDefault.setting,
        credit: BingoDefault.credit,
      );
      // Firestore References
      DocumentReference usersRef = firestore
          .collection(AppString.users)
          .doc(name);
      DocumentReference croupierRef = firestore
          .collection(AppString.croupier)
          .doc(name);
      DocumentReference branchRef = croupierRef
          .collection(AppString.branches)
          .doc(branchName);
      DocumentReference agentUsersRef = firestore
          .collection(AppString.agents)
          .doc(admin.name);

      await firestore.runTransaction((transaction) async {
        // Create croupier document
        transaction.set(usersRef, appuser.toJson());

        transaction.set(croupierRef, {"id": user1.user!.uid});
        // Create branch document inside branches collection
        transaction.set(branchRef, branch.toJson());

        // Add user to admin's users collection
        transaction.set(agentUsersRef, {
          "users": {branch.id: "$name.$branchName"},
        }, SetOptions(merge: true));
      });

      _gsheet1.appendDataWithFormula('Shops', [
        [admin.name, name, branchName, password],
      ]);
      // _gsheet2.appendAbrahamShops('Shops', [
      //   [admin.name, name, branchName, password],
      // ]);
      print("Users and Firestore setup completed!");
      return "Users created successfully!";
    } on FirebaseAuthException catch (e) {
      return "Error: ${e.message}";
    } catch (e) {
      print("Error: $e");
      return "Error: $e";
    }
  }

  Future<String> createBranchAndSetupFirestore({
    required String name,
    required String branchName,
    required String password,
  }) async {
    // FirebaseAuth auth = FirebaseAuth.instance;
    // FirebaseFirestore firestore = FirebaseFirestore.instance;
    Admin admin = _userService.admin!;

    // String email1 = "$name${AppString.domain}";
    String email2 = "$name.$branchName${AppString.domain}";
    // UserCredential user1;

    try {
      // Create second user
      await firebaseAuth.createUserWithEmailAndPassword(
        email: email2,
        password: password,
      );

      final Branch branch = Branch(
        id: Uuid().v4(),
        name: branchName,
        settingOptions: BingoDefault.setting,
        credit: BingoDefault.credit,
      );

      DocumentReference croupierRef = firestore
          .collection(AppString.croupier)
          .doc(name);
      DocumentReference branchRef = croupierRef
          .collection(AppString.branches)
          .doc(branchName);
      DocumentReference agentUsersRef = firestore
          .collection(AppString.agents)
          .doc(admin.name);

      await firestore.runTransaction((transaction) async {
        // Create branch document inside branches collection
        transaction.set(branchRef, branch.toJson());

        // Add user to admin's users collection
        transaction.set(agentUsersRef, {
          "users": {branch.id: "$name.$branchName"},
        }, SetOptions(merge: true));
      });
      _gsheet1.appendDataWithFormula('Shops', [
        [admin.name, name, branchName, password],
      ]);
      // _gsheet2.appendAbrahamShops('Shops', [
      //   [admin.name, name, branchName, password],
      // ]);
      print("Users and Firestore setup completed!");
      return "Users created successfully!";
    } on FirebaseAuthException catch (e) {
      return "Error: ${e.message}";
    } catch (e) {
      print("Error: $e");
      return "Error: $e";
    }
  }

  Future<void> logout() async {
    await firebaseAuth.signOut();
  }
}
