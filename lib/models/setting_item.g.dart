// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'setting_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SettingItemImpl _$$SettingItemImplFromJson(Map<String, dynamic> json) =>
    _$SettingItemImpl(
      cartelas: (json['cartelas'] as Map<String, dynamic>).map(
        (k, e) =>
            MapEntry(int.parse(k), Cartela.fromJson(e as Map<String, dynamic>)),
      ),
    );

Map<String, dynamic> _$$SettingItemImplToJson(_$SettingItemImpl instance) =>
    <String, dynamic>{
      'cartelas': instance.cartelas.map(
        (k, e) => MapEntry(k.toString(), e.toJson()),
      ),
    };
