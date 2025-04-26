// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'agent.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AgentImpl _$$AgentImplFromJson(Map<String, dynamic> json) => _$AgentImpl(
  balance: json['balance'] as num,
  createdAt: json['createdAt'] as String,
  name: json['name'] as String,
  email: json['email'] as String,
  users: json['users'] as Map<String, dynamic>,
);

Map<String, dynamic> _$$AgentImplToJson(_$AgentImpl instance) =>
    <String, dynamic>{
      'balance': instance.balance,
      'createdAt': instance.createdAt,
      'name': instance.name,
      'email': instance.email,
      'users': instance.users,
    };
