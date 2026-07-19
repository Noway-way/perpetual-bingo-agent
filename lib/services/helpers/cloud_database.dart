import 'package:awra_agent/app/app.locator.dart';
import 'package:awra_agent/constants/app_strings.dart';
import 'package:awra_agent/models/admin.dart';
import 'package:awra_agent/models/branch.dart';
import 'package:awra_agent/models/credit.dart';
import 'package:awra_agent/models/transactions.dart';
// import 'package:awra_agent/models/user.dart';
import 'package:awra_agent/services/google_sheets_service.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

final _gsheet1 = locator<GoogleSheetsService>(param1: dotenv.get('SHEET_ID_1'));
// final _gsheet2 = locator<GoogleSheetsService>(param1: dotenv.get('SHEET_ID_2'));

abstract class CloudDatabaseService {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  // FetchData from Database
  Future<Map<String, dynamic>?> fetchData({
    required String path,
    required String doc,
  }) async {
    try {
      final response = await firestore.collection(path).doc(doc).get();

      return response.exists ? response.data() : null;
    } catch (e) {
      debugPrint('$e ----- Error on CloudFetchAll');
      rethrow;
    }
  }

  Future<Admin> getAdminData({required String doc}) async {
    print('doc: $doc');
    try {
      final response =
          await firestore.collection(AppString.admins).doc(doc).get();
      print('response: ${response.data()}');
      return Admin.fromJson(response.data()!);
    } catch (e) {
      debugPrint('$e ----- Error on CloudFetchAll');
      rethrow;
    }
  }

  Stream<List<Transactions>> getTransactionsStream(String? adminId) {
    return firestore
        .collection(AppString.admins)
        .doc(adminId)
        .collection(AppString.transactions)
        .orderBy('date', descending: true)
        .snapshots()
        .map(
          (snapshot) =>
              snapshot.docs.map((doc) {
                return Transactions.fromJson(doc.data());
              }).toList(),
        );
  }

  Stream<Credit> getCreditStream({
    required String croupierId,
    required String branchId,
  }) {
    try {
      return firestore
          .collection(AppString.croupier)
          .doc(croupierId)
          .collection(AppString.branches)
          .doc(branchId)
          .snapshots()
          .map((snapshot) {
            return Credit.fromJson(snapshot.data()?[AppString.credit]);
          });
    } catch (e) {
      debugPrint('$e ----- Error on GetCreditStream');
      rethrow;
    }
  }

  Future<Branch> getBranch({
    required String croupierId,
    required String branchId,
  }) async {
    try {
      final branch =
          await firestore
              .collection(AppString.croupier)
              .doc(croupierId)
              .collection(AppString.branches)
              .doc(branchId)
              .get();
      return Branch.fromJson(branch.data()!);
    } catch (e) {
      debugPrint('$e ----- Error on GetCreditStream');
      rethrow;
    }
  }

  Future<List<String>> getAllCroupiers() async {
    try {
      final response = await firestore.collection(AppString.croupier).get();
      return response.docs.map((e) => e.id).toList();
    } catch (e) {
      debugPrint('$e ----- Error on GetCreditStream');
      rethrow;
    }
  }

  Future<List<String>> getRecentlyActiveCroupiers({int days = 1}) async {
    try {
      // 1. Calculate the date and time for two weeks ago from now.
      final twoWeeksAgo = DateTime.now().subtract(Duration(days: days));

      // 2. Add a .where() clause to filter the documents.
      final response =
          await firestore
              .collection(AppString.croupier)
              .where('lastSeen', isGreaterThanOrEqualTo: twoWeeksAgo)
              .get();
      print(
        'Recently active croupiers response: ${response.docs.map((e) => e.data())}',
      );
      return response.docs.map((e) => e.id).toList();
    } catch (e) {
      // Note: Updated the error message to match the function.
      debugPrint('$e ----- Error on getRecentlyActiveCroupiers');
      rethrow;
    }
  }

  Future<void> settleTransaction(Transactions transaction) async {
    await firestore
        .collection(AppString.admins)
        .doc(transaction.adminId)
        .collection(AppString.transactions)
        .doc(transaction.id)
        .update({'settled': true});
  }

  Future<String> processTransaction({
    required String croupierId,
    required String branchId,
    required String adminId,
    required num amount,
    required TransactionType type,
    required int percentage,
  }) async {
    print(
      'processTransaction called with: croupierId=$croupierId, branchId=$branchId, adminId=$adminId, amount=$amount, type=$type, percentage=$percentage',
    );
    DocumentReference branchRef = firestore
        .collection(AppString.croupier)
        .doc(croupierId)
        .collection(AppString.branches)
        .doc(branchId);

    DocumentReference adminRef = firestore
        .collection(AppString.admins)
        .doc(adminId);

    // DocumentReference userTransactionRef =
    //     userBalanceRef
    //         .collection("transactions")
    //         .doc(); // Auto-generated transaction ID

    DocumentReference adminTransactionRef =
        adminRef.collection(AppString.transactions).doc();
    final values = [
      [
        adminId,
        croupierId,
        branchId,
        amount,
        (amount * (percentage / 100)).toInt(),
        DateTime.now().toIso8601String(),
        percentage,
      ],
    ];
    return firestore
        .runTransaction((transaction) async {
          // Get user balance
          DocumentSnapshot branchSnapshot = await transaction.get(branchRef);

          // Get agent balance
          // DocumentSnapshot adminSnapshot = await transaction.get(
          //   adminTransactionRef,
          // );

          // double agentBalance =
          //     (adminSnapshot.exists &&
          //             adminSnapshot.data() != null &&
          //             adminSnapshot.data() is Map &&
          //             (adminSnapshot.data() as Map).containsKey("balance"))
          //         ? (adminSnapshot["balance"] as num).toDouble()
          //         : 0.0;
          final branchData = branchSnapshot.data() as Map<String, dynamic>?;
          print("branch raw data: ${branchSnapshot.data()}");
          double branchBalance = 0.0;

          if (branchData != null &&
              branchData.containsKey(AppString.credit) &&
              branchData[AppString.credit] != null &&
              branchData[AppString.credit] is Map &&
              (branchData[AppString.credit] as Map).containsKey(
                'availableCredit',
              )) {
            branchBalance =
                (branchData[AppString.credit]['availableCredit'] as num)
                    .toDouble();
          }

          // Ensure the agent has enough balance
          // if (agentBalance < amount && type == TransactionType.deposit) {
          //   throw Exception("Agent does not have enough balance.");
          // }
          if (branchBalance < amount && type == TransactionType.withdrawal) {
            throw Exception("User does not have enough balance.");
          }

          // Update user balance

          transaction.update(branchRef, {
            "credit.availableCredit": FieldValue.increment(
              type == TransactionType.deposit ? amount : -amount,
            ),
          });
          // // Update agent balance
          // transaction.update(agentBalanceRef, {
          //   "balance": FieldValue.increment(
          //     type == TransactionType.deposit ? -amount : amount,
          //   ),
          // });

          // Create transaction object
          Transactions transactionData = Transactions(
            amount: amount.toInt(),
            date: DateTime.now(),
            fromTo: "$croupierId.$branchId",
            transactionType: type,
            id: '',
            adminId: adminId,
            percentage: percentage,
            // settled: false,
          );

          CreditHistory userTransactionData = CreditHistory(
            dateandtime: DateTime.now(),
            percent: percentage,
            creditAmount: amount.toInt(),
            cashAmount: (amount.toInt() * (percentage / 100)).toInt(),
          );

          // // Add transaction to both user and agent records
          // transaction.set(userTransactionRef, transactionData);
          transaction.set(adminTransactionRef, transactionData.toJson());
          transaction.set(branchRef, {
            'credit': {
              'creditHistorys': FieldValue.arrayUnion([
                userTransactionData.toJson(),
              ]),
            },
          }, SetOptions(merge: true));
          return "Transaction successful!";
        })
        .then((value) async {
          // Append to Google Sheets
          if (type == TransactionType.deposit) {
            await _gsheet1.appendData('credit', values);
          }
          return value;
        })
        .catchError((e) {
          debugPrint('$e ----- Error on ProcessTransaction 1');
          return e.toString();
        });
  }

  Future<String?> getCurrentVersion() async {
    final response = await fetchData(
      path: 'versioning',
      doc: 'version-control',
    );
    return response?['agent_version'];
  }

  // Future<List<dynamic>> fetchMatchedData(
  //     {required String path,
  //     required Object field,
  //     required Object equalTo}) async {
  //   try {
  //     final response = await fireStore
  //         .collection(path)
  //         .where(field, isEqualTo: equalTo)
  //         .get();
  //     return response.docs;
  //   } catch (e) {
  //     debugPrint('$e ----- Error on CloudFetch');
  //     rethrow;
  //   }
  // }

  // // InsertData to Database
  // Future<void> createData(
  //     {required String path, required Map<String, dynamic> data}) async {
  //   try {
  //     await fireStore.collection(path).add(data);
  //   } catch (e) {
  //     debugPrint('$e ----- Error on CreateData');
  //     rethrow;
  //   }
  // }

  // InsertData to Database
  // Future<void> insertData({
  //   required String path,
  //   required String? doc,
  //   required Map<String, dynamic> data,
  // }) async {
  //   try {
  //     await fireStore.collection(path).doc(doc).set(data);
  //   } catch (e) {
  //     debugPrint('$e ----- Error on CloudInsert');
  //     rethrow;
  //   }
  // }

  // // InsertData to Database
  // Future<void> insertBranch({
  //   required String? userDoc,
  //   required String? branchDoc,
  //   required Map<String, dynamic> data,
  // }) async {
  //   try {
  //     await fireStore
  //         .collection(AppString.croupier)
  //         .doc(userDoc)
  //         .collection(AppString.branches)
  //         .doc(branchDoc)
  //         .set(data);
  //   } catch (e) {
  //     debugPrint('$e ----- Error on CloudInsert');
  //     rethrow;
  //   }
  // }

  // // InsertData to Database
  // Future<Map<String, dynamic>?> getBranch({
  //   required String userPath,
  //   required String? userDoc,
  //   required String branchPath,
  //   required String? branchDoc,
  // }) async {
  //   try {
  //     final response = await fireStore
  //         .collection(userPath)
  //         .doc(userDoc)
  //         .collection(branchPath)
  //         .doc(branchDoc)
  //         .get();
  //     return response.exists ? response.data() : null;
  //   } catch (e) {
  //     debugPrint('$e ----- Error on CloudInsert');
  //     rethrow;
  //   }
  // }

  // InsertData to Database
  // Future<List<Branch>> getBranches({
  //   required String? userDoc,
  // }) async {
  //   try {
  //     final response = await fireStore
  //         .collection(AppString.croupier)
  //         .doc(userDoc)
  //         .collection(AppString.branches)
  //         .get();
  //     return response.docs.map((e) => Branch.fromJson(e.data())).toList();
  //   } catch (e) {
  //     debugPrint('$e ----- Error on getBranches');
  //     rethrow;
  //   }
  // }

  // Future<List<HistoryItem>> getHistories({
  //   required String? userDoc,
  //   required String? branchDoc,
  // }) async {
  //   try {
  //     final response = await fireStore
  //         .collection(AppString.croupier)
  //         .doc(userDoc)
  //         .collection(AppString.branches)
  //         .doc(branchDoc)
  //         .collection(AppString.histories)
  //         .get();
  //     return response.docs.map((e) => HistoryItem.fromJson(e.data())).toList();
  //   } catch (e) {
  //     debugPrint('$e ----- Error on getHistories');
  //     rethrow;
  //   }
  // }

  // Future<void> updateData({
  //   required String? userDoc,
  //   required String? branchDoc,
  //   required Map<Object, dynamic> data,
  // }) async {
  //   try {
  //     await fireStore
  //         .collection(AppString.croupier)
  //         .doc(userDoc)
  //         .collection(AppString.branches)
  //         .doc(branchDoc)
  //         .update(data);
  //   } catch (e) {
  //     debugPrint('$e ----- Error on CloudInsert');
  //     rethrow;
  //   }
  // }

  // Future<void> setHistoryData({
  //   required String? userDoc,
  //   required String? branchDoc,
  //   required String? historyDoc,
  //   required Map<String, dynamic> data,
  // }) async {
  //   try {
  //     await fireStore
  //         .collection('croupier')
  //         .doc(userDoc)
  //         .collection('branches')
  //         .doc(branchDoc)
  //         .collection('histories')
  //         .doc(historyDoc)
  //         .set(data, SetOptions(merge: true));
  //   } catch (e) {
  //     debugPrint('$e ----- Error on CloudInsert');
  //     rethrow;
  //   }
  // }

  // Future<Map<String, dynamic>?> historyDataExists({
  //   required String? userDoc,
  //   required String? branchDoc,
  //   required String? historyDoc,
  // }) async {
  //   try {
  //     final response =
  //         await fireStore
  //             .collection('croupier')
  //             .doc(userDoc)
  //             .collection('branches')
  //             .doc(branchDoc)
  //             .collection('histories')
  //             .doc(historyDoc)
  //             .get();
  //     return response.data();
  //   } catch (e) {
  //     debugPrint('$e ----- Error on historyDataExists');
  //     rethrow;
  //   }
  // }

  // Future<List<QueryDocumentSnapshot<Map<String, dynamic>>>>
  // getHistoryCollection({
  //   required String? userDoc,
  //   required String? branchDoc,
  // }) async {
  //   try {
  //     final data =
  //         await fireStore
  //             .collection('croupier')
  //             .doc(userDoc)
  //             .collection('branches')
  //             .doc(branchDoc)
  //             .collection('histories')
  //             .get();
  //     return data.docs;
  //   } catch (e) {
  //     debugPrint('$e ----- Error on CloudInsert');
  //     rethrow;
  //   }
  // }

  // Future<void> updateHistoryData(
  //     {required String? userDoc,
  //     required String? branchDoc,
  //     required String? id,
  //     required Map<String, dynamic> data}) async {
  //   try {
  //     await fireStore
  //         .collection(AppString.croupier)
  //         .doc(userDoc)
  //         .collection(AppString.branches)
  //         .doc(branchDoc)
  //         .collection(AppString.histories)
  //         .doc(id)
  //         .set(data, SetOptions(merge: true));
  //   } catch (e) {
  //     debugPrint('$e ----- Error on CloudInsert');
  //     rethrow;
  //   }
  // }

  // Update Data from Database
  // Future<void> updateUser(
  //     {required String path,
  //     required String doc,
  //     required Map<Object, dynamic> data}) async {
  //   try {
  //     await fireStore.collection(path).doc(doc).update(data);
  //   } catch (e) {
  //     debugPrint('$e ----- Error on CloudUpdate');
  //     rethrow;
  //   }
  // }

  // Future<void> deleteData(
  //     {required String path,
  //     required String doc,
  //     required Map<String, dynamic> data}) async {
  //   try {
  //     await fireStore.collection(path).doc(doc).delete();
  //   } catch (e) {
  //     debugPrint('$e ----- Error on CloudDelete');
  //     rethrow;
  //   }
  // }

  // Stream<QuerySnapshot<Map<String, dynamic>>> branchSnapshots({
  //   required String? userDoc,
  // }) {
  //   try {
  //     final response = fireStore
  //         .collection(AppString.croupier)
  //         .doc(userDoc)
  //         .collection(AppString.branches)
  //         .snapshots();
  //     // print(response.docs.first.data());
  //     return response;
  //   } catch (e) {
  //     debugPrint('$e ----- Error on getAllBranchs');
  //     rethrow;
  //   }
  // }
}
