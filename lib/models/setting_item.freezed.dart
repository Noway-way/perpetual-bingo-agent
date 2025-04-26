// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'setting_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

SettingItem _$SettingItemFromJson(Map<String, dynamic> json) {
  return _SettingItem.fromJson(json);
}

/// @nodoc
mixin _$SettingItem {
  Map<int, Cartela> get cartelas => throw _privateConstructorUsedError;

  /// Serializes this SettingItem to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SettingItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SettingItemCopyWith<SettingItem> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SettingItemCopyWith<$Res> {
  factory $SettingItemCopyWith(
    SettingItem value,
    $Res Function(SettingItem) then,
  ) = _$SettingItemCopyWithImpl<$Res, SettingItem>;
  @useResult
  $Res call({Map<int, Cartela> cartelas});
}

/// @nodoc
class _$SettingItemCopyWithImpl<$Res, $Val extends SettingItem>
    implements $SettingItemCopyWith<$Res> {
  _$SettingItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SettingItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? cartelas = null}) {
    return _then(
      _value.copyWith(
            cartelas:
                null == cartelas
                    ? _value.cartelas
                    : cartelas // ignore: cast_nullable_to_non_nullable
                        as Map<int, Cartela>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SettingItemImplCopyWith<$Res>
    implements $SettingItemCopyWith<$Res> {
  factory _$$SettingItemImplCopyWith(
    _$SettingItemImpl value,
    $Res Function(_$SettingItemImpl) then,
  ) = __$$SettingItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({Map<int, Cartela> cartelas});
}

/// @nodoc
class __$$SettingItemImplCopyWithImpl<$Res>
    extends _$SettingItemCopyWithImpl<$Res, _$SettingItemImpl>
    implements _$$SettingItemImplCopyWith<$Res> {
  __$$SettingItemImplCopyWithImpl(
    _$SettingItemImpl _value,
    $Res Function(_$SettingItemImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of SettingItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? cartelas = null}) {
    return _then(
      _$SettingItemImpl(
        cartelas:
            null == cartelas
                ? _value._cartelas
                : cartelas // ignore: cast_nullable_to_non_nullable
                    as Map<int, Cartela>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SettingItemImpl with DiagnosticableTreeMixin implements _SettingItem {
  const _$SettingItemImpl({required final Map<int, Cartela> cartelas})
    : _cartelas = cartelas;

  factory _$SettingItemImpl.fromJson(Map<String, dynamic> json) =>
      _$$SettingItemImplFromJson(json);

  final Map<int, Cartela> _cartelas;
  @override
  Map<int, Cartela> get cartelas {
    if (_cartelas is EqualUnmodifiableMapView) return _cartelas;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_cartelas);
  }

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'SettingItem(cartelas: $cartelas)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'SettingItem'))
      ..add(DiagnosticsProperty('cartelas', cartelas));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SettingItemImpl &&
            const DeepCollectionEquality().equals(other._cartelas, _cartelas));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_cartelas));

  /// Create a copy of SettingItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SettingItemImplCopyWith<_$SettingItemImpl> get copyWith =>
      __$$SettingItemImplCopyWithImpl<_$SettingItemImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SettingItemImplToJson(this);
  }
}

abstract class _SettingItem implements SettingItem {
  const factory _SettingItem({required final Map<int, Cartela> cartelas}) =
      _$SettingItemImpl;

  factory _SettingItem.fromJson(Map<String, dynamic> json) =
      _$SettingItemImpl.fromJson;

  @override
  Map<int, Cartela> get cartelas;

  /// Create a copy of SettingItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SettingItemImplCopyWith<_$SettingItemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
