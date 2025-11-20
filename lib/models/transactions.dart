import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'transactions.freezed.dart';
part 'transactions.g.dart';

@freezed
class Transactions with _$Transactions {
  const factory Transactions({
    required int amount,
    @TimestampConverter() required DateTime date,
    required String fromTo,
    required TransactionType transactionType,
    required String id,
    required String adminId,
    required int percentage,
    @Default(false) bool settled,
  }) = _Transactions;

  factory Transactions.fromJson(Map<String, dynamic> json) =>
      _$TransactionsFromJson(json);
}

enum TransactionType { deposit, withdrawal }

class TimestampConverter implements JsonConverter<DateTime, Timestamp> {
  const TimestampConverter();

  @override
  DateTime fromJson(Timestamp timestamp) => timestamp.toDate();

  @override
  Timestamp toJson(DateTime date) => Timestamp.fromDate(date);
}
