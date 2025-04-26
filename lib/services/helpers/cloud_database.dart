import 'package:awra_agent/app/app.locator.dart';
import 'package:awra_agent/constants/app_strings.dart';
import 'package:awra_agent/models/agent.dart';
import 'package:awra_agent/models/credit.dart';
import 'package:awra_agent/models/transactions.dart';
import 'package:awra_agent/services/google_sheets_service.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

final _gsheet1 = locator<GoogleSheetsService>(param1: dotenv.get('SHEET_ID_1'));
final _gsheet2 = locator<GoogleSheetsService>(param1: dotenv.get('SHEET_ID_2'));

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

  Stream<Agent> getUserStream({required String doc}) {
    try {
      final response = firestore
          .collection(AppString.agents)
          .doc(doc)
          .snapshots()
          .map((event) => Agent.fromJson(event.data()!));

      return response;
    } catch (e) {
      debugPrint('$e ----- Error on CloudFetchAll');
      rethrow;
    }
  }

  Stream<List<Transactions>> getTransactionsStream(String? agentId) {
    return firestore
        .collection(AppString.agents)
        .doc(agentId)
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

  Future<String> processTransaction({
    required String croupierId,
    required String branchId,
    required String agentId,
    required num amount,
    required TransactionType type,
  }) async {
    DocumentReference userBalanceRef = firestore
        .collection(AppString.croupier)
        .doc(croupierId)
        .collection(AppString.branches)
        .doc(branchId);

    DocumentReference agentBalanceRef = firestore
        .collection(AppString.agents)
        .doc(agentId);

    DocumentReference userTransactionRef =
        userBalanceRef
            .collection("transactions")
            .doc(); // Auto-generated transaction ID

    DocumentReference agentTransactionRef =
        agentBalanceRef.collection("transactions").doc();

    return firestore
        .runTransaction((transaction) async {
          // Get user balance
          DocumentSnapshot userSnapshot = await transaction.get(userBalanceRef);

          // Get agent balance
          DocumentSnapshot agentSnapshot = await transaction.get(
            agentBalanceRef,
          );

          double agentBalance =
              (agentSnapshot.exists &&
                      agentSnapshot.data() != null &&
                      agentSnapshot.data() is Map &&
                      (agentSnapshot.data() as Map).containsKey("balance"))
                  ? (agentSnapshot["balance"] as num).toDouble()
                  : 0.0;
          double userBalance =
              (userSnapshot.exists &&
                      userSnapshot.data() != null &&
                      userSnapshot.data() is Map)
                  ? (userSnapshot[AppString.credit]['availableCredit'] as num)
                      .toDouble()
                  : 0.0;
          // Ensure the agent has enough balance
          if (agentBalance < amount && type == TransactionType.deposit) {
            throw Exception("Agent does not have enough balance.");
          }

          if (userBalance < amount && type == TransactionType.withdrawal) {
            throw Exception("User does not have enough balance.");
          }

          // Update user balance

          transaction.update(userBalanceRef, {
            "credit.availableCredit": FieldValue.increment(
              type == TransactionType.deposit ? amount : -amount,
            ),
          });

          // Update agent balance
          transaction.update(agentBalanceRef, {
            "balance": FieldValue.increment(
              type == TransactionType.deposit ? -amount : amount,
            ),
          });

          // Create transaction object
          Transactions transactionData = Transactions(
            amount: amount.toInt(),
            date: DateTime.now(),
            fromTo: "$croupierId.$branchId",
            transactionType: type,
            id: '',
          );

          CreditHistory userTransactionData = CreditHistory(
            date: DateTime.now(),
            percent: null,
            creditAmount: amount.toInt(),
            cashAmount: 0,
          );

          // // Add transaction to both user and agent records
          // transaction.set(userTransactionRef, transactionData);
          transaction.set(agentTransactionRef, transactionData.toJson());
          transaction.set(userTransactionRef, userTransactionData.toJson());
        })
        .then((_) {
          print("Transaction successful!");
          final values = [
            [agentId, croupierId, branchId, amount],
          ];
          _gsheet2.appendData('Credit', values);
          return "Transaction successful!";
        })
        .catchError((error) {
          print("Transaction failed: $error");
          return "Transaction failed: $error";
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
