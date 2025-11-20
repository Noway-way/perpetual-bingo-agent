// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'branch.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$BranchImpl _$$BranchImplFromJson(Map<String, dynamic> json) => _$BranchImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      settingOptions:
          SettingItem.fromJson(json['settingOptions'] as Map<String, dynamic>),
      credit: Credit.fromJson(json['credit'] as Map<String, dynamic>),
      location: json['location'] ?? null,
    );

Map<String, dynamic> _$$BranchImplToJson(_$BranchImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'settingOptions': instance.settingOptions.toJson(),
      'credit': instance.credit.toJson(),
      'location': instance.location,
    };
