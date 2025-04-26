// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transactions.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TransactionsImpl _$$TransactionsImplFromJson(Map<String, dynamic> json) =>
    _$TransactionsImpl(
      amount: (json['amount'] as num).toInt(),
      date: const TimestampConverter().fromJson(json['date'] as Timestamp),
      fromTo: json['fromTo'] as String,
      transactionType: $enumDecode(
        _$TransactionTypeEnumMap,
        json['transactionType'],
      ),
      id: json['id'] as String,
    );

Map<String, dynamic> _$$TransactionsImplToJson(_$TransactionsImpl instance) =>
    <String, dynamic>{
      'amount': instance.amount,
      'date': const TimestampConverter().toJson(instance.date),
      'fromTo': instance.fromTo,
      'transactionType': _$TransactionTypeEnumMap[instance.transactionType]!,
      'id': instance.id,
    };

const _$TransactionTypeEnumMap = {
  TransactionType.deposit: 'deposit',
  TransactionType.withdrawal: 'withdrawal',
};
