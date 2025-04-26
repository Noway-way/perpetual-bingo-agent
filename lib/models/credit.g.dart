// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'credit.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CreditImpl _$$CreditImplFromJson(Map<String, dynamic> json) => _$CreditImpl(
  availableCredit: (json['availableCredit'] as num).toInt(),
  cashEarned: (json['cashEarned'] as num).toInt(),
  cashPaid: (json['cashPaid'] as num).toInt(),
  creditHistorys:
      (json['creditHistorys'] as List<dynamic>)
          .map((e) => CreditHistory.fromJson(e as Map<String, dynamic>))
          .toList(),
);

Map<String, dynamic> _$$CreditImplToJson(_$CreditImpl instance) =>
    <String, dynamic>{
      'availableCredit': instance.availableCredit,
      'cashEarned': instance.cashEarned,
      'cashPaid': instance.cashPaid,
      'creditHistorys': instance.creditHistorys.map((e) => e.toJson()).toList(),
    };

_$CreditHistoryImpl _$$CreditHistoryImplFromJson(Map<String, dynamic> json) =>
    _$CreditHistoryImpl(
      date:
          json['date'] == null ? null : DateTime.parse(json['date'] as String),
      percent: (json['percent'] as num?)?.toInt(),
      creditAmount: (json['creditAmount'] as num).toInt(),
      cashAmount: (json['cashAmount'] as num).toInt(),
    );

Map<String, dynamic> _$$CreditHistoryImplToJson(_$CreditHistoryImpl instance) =>
    <String, dynamic>{
      'date': instance.date?.toIso8601String(),
      'percent': instance.percent,
      'creditAmount': instance.creditAmount,
      'cashAmount': instance.cashAmount,
    };
