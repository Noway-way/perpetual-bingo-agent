// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cartela.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CartelaImpl _$$CartelaImplFromJson(Map<String, dynamic> json) =>
    _$CartelaImpl(
      id: (json['id'] as num).toInt(),
      cartelaNumbers:
          (json['cartelaNumbers'] as List<dynamic>)
              .map((e) => CartelaNumber.fromJson(e as Map<String, dynamic>))
              .toList(),
    );

Map<String, dynamic> _$$CartelaImplToJson(_$CartelaImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'cartelaNumbers': instance.cartelaNumbers.map((e) => e.toJson()).toList(),
    };

_$CartelaNumberImpl _$$CartelaNumberImplFromJson(Map<String, dynamic> json) =>
    _$CartelaNumberImpl(
      position: (json['position'] as num).toInt(),
      value: (json['value'] as num?)?.toInt(),
      selected: json['selected'] as bool? ?? false,
    );

Map<String, dynamic> _$$CartelaNumberImplToJson(_$CartelaNumberImpl instance) =>
    <String, dynamic>{
      'position': instance.position,
      'value': instance.value,
      'selected': instance.selected,
    };
