// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cartela.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

Cartela _$CartelaFromJson(Map<String, dynamic> json) {
  return _Cartela.fromJson(json);
}

/// @nodoc
mixin _$Cartela {
  int get id => throw _privateConstructorUsedError;
  List<CartelaNumber> get cartelaNumbers => throw _privateConstructorUsedError;

  /// Serializes this Cartela to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Cartela
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CartelaCopyWith<Cartela> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CartelaCopyWith<$Res> {
  factory $CartelaCopyWith(Cartela value, $Res Function(Cartela) then) =
      _$CartelaCopyWithImpl<$Res, Cartela>;
  @useResult
  $Res call({int id, List<CartelaNumber> cartelaNumbers});
}

/// @nodoc
class _$CartelaCopyWithImpl<$Res, $Val extends Cartela>
    implements $CartelaCopyWith<$Res> {
  _$CartelaCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Cartela
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? cartelaNumbers = null}) {
    return _then(
      _value.copyWith(
            id:
                null == id
                    ? _value.id
                    : id // ignore: cast_nullable_to_non_nullable
                        as int,
            cartelaNumbers:
                null == cartelaNumbers
                    ? _value.cartelaNumbers
                    : cartelaNumbers // ignore: cast_nullable_to_non_nullable
                        as List<CartelaNumber>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CartelaImplCopyWith<$Res> implements $CartelaCopyWith<$Res> {
  factory _$$CartelaImplCopyWith(
    _$CartelaImpl value,
    $Res Function(_$CartelaImpl) then,
  ) = __$$CartelaImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, List<CartelaNumber> cartelaNumbers});
}

/// @nodoc
class __$$CartelaImplCopyWithImpl<$Res>
    extends _$CartelaCopyWithImpl<$Res, _$CartelaImpl>
    implements _$$CartelaImplCopyWith<$Res> {
  __$$CartelaImplCopyWithImpl(
    _$CartelaImpl _value,
    $Res Function(_$CartelaImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Cartela
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? cartelaNumbers = null}) {
    return _then(
      _$CartelaImpl(
        id:
            null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                    as int,
        cartelaNumbers:
            null == cartelaNumbers
                ? _value._cartelaNumbers
                : cartelaNumbers // ignore: cast_nullable_to_non_nullable
                    as List<CartelaNumber>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CartelaImpl implements _Cartela {
  _$CartelaImpl({
    required this.id,
    required final List<CartelaNumber> cartelaNumbers,
  }) : _cartelaNumbers = cartelaNumbers;

  factory _$CartelaImpl.fromJson(Map<String, dynamic> json) =>
      _$$CartelaImplFromJson(json);

  @override
  final int id;
  final List<CartelaNumber> _cartelaNumbers;
  @override
  List<CartelaNumber> get cartelaNumbers {
    if (_cartelaNumbers is EqualUnmodifiableListView) return _cartelaNumbers;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_cartelaNumbers);
  }

  @override
  String toString() {
    return 'Cartela(id: $id, cartelaNumbers: $cartelaNumbers)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CartelaImpl &&
            (identical(other.id, id) || other.id == id) &&
            const DeepCollectionEquality().equals(
              other._cartelaNumbers,
              _cartelaNumbers,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    const DeepCollectionEquality().hash(_cartelaNumbers),
  );

  /// Create a copy of Cartela
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CartelaImplCopyWith<_$CartelaImpl> get copyWith =>
      __$$CartelaImplCopyWithImpl<_$CartelaImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CartelaImplToJson(this);
  }
}

abstract class _Cartela implements Cartela {
  factory _Cartela({
    required final int id,
    required final List<CartelaNumber> cartelaNumbers,
  }) = _$CartelaImpl;

  factory _Cartela.fromJson(Map<String, dynamic> json) = _$CartelaImpl.fromJson;

  @override
  int get id;
  @override
  List<CartelaNumber> get cartelaNumbers;

  /// Create a copy of Cartela
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CartelaImplCopyWith<_$CartelaImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CartelaNumber _$CartelaNumberFromJson(Map<String, dynamic> json) {
  return _CartelaNumber.fromJson(json);
}

/// @nodoc
mixin _$CartelaNumber {
  int get position => throw _privateConstructorUsedError;
  int? get value => throw _privateConstructorUsedError;
  bool get selected => throw _privateConstructorUsedError;

  /// Serializes this CartelaNumber to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CartelaNumber
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CartelaNumberCopyWith<CartelaNumber> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CartelaNumberCopyWith<$Res> {
  factory $CartelaNumberCopyWith(
    CartelaNumber value,
    $Res Function(CartelaNumber) then,
  ) = _$CartelaNumberCopyWithImpl<$Res, CartelaNumber>;
  @useResult
  $Res call({int position, int? value, bool selected});
}

/// @nodoc
class _$CartelaNumberCopyWithImpl<$Res, $Val extends CartelaNumber>
    implements $CartelaNumberCopyWith<$Res> {
  _$CartelaNumberCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CartelaNumber
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? position = null,
    Object? value = freezed,
    Object? selected = null,
  }) {
    return _then(
      _value.copyWith(
            position:
                null == position
                    ? _value.position
                    : position // ignore: cast_nullable_to_non_nullable
                        as int,
            value:
                freezed == value
                    ? _value.value
                    : value // ignore: cast_nullable_to_non_nullable
                        as int?,
            selected:
                null == selected
                    ? _value.selected
                    : selected // ignore: cast_nullable_to_non_nullable
                        as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CartelaNumberImplCopyWith<$Res>
    implements $CartelaNumberCopyWith<$Res> {
  factory _$$CartelaNumberImplCopyWith(
    _$CartelaNumberImpl value,
    $Res Function(_$CartelaNumberImpl) then,
  ) = __$$CartelaNumberImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int position, int? value, bool selected});
}

/// @nodoc
class __$$CartelaNumberImplCopyWithImpl<$Res>
    extends _$CartelaNumberCopyWithImpl<$Res, _$CartelaNumberImpl>
    implements _$$CartelaNumberImplCopyWith<$Res> {
  __$$CartelaNumberImplCopyWithImpl(
    _$CartelaNumberImpl _value,
    $Res Function(_$CartelaNumberImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CartelaNumber
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? position = null,
    Object? value = freezed,
    Object? selected = null,
  }) {
    return _then(
      _$CartelaNumberImpl(
        position:
            null == position
                ? _value.position
                : position // ignore: cast_nullable_to_non_nullable
                    as int,
        value:
            freezed == value
                ? _value.value
                : value // ignore: cast_nullable_to_non_nullable
                    as int?,
        selected:
            null == selected
                ? _value.selected
                : selected // ignore: cast_nullable_to_non_nullable
                    as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CartelaNumberImpl implements _CartelaNumber {
  _$CartelaNumberImpl({
    required this.position,
    this.value,
    this.selected = false,
  });

  factory _$CartelaNumberImpl.fromJson(Map<String, dynamic> json) =>
      _$$CartelaNumberImplFromJson(json);

  @override
  final int position;
  @override
  final int? value;
  @override
  @JsonKey()
  final bool selected;

  @override
  String toString() {
    return 'CartelaNumber(position: $position, value: $value, selected: $selected)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CartelaNumberImpl &&
            (identical(other.position, position) ||
                other.position == position) &&
            (identical(other.value, value) || other.value == value) &&
            (identical(other.selected, selected) ||
                other.selected == selected));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, position, value, selected);

  /// Create a copy of CartelaNumber
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CartelaNumberImplCopyWith<_$CartelaNumberImpl> get copyWith =>
      __$$CartelaNumberImplCopyWithImpl<_$CartelaNumberImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CartelaNumberImplToJson(this);
  }
}

abstract class _CartelaNumber implements CartelaNumber {
  factory _CartelaNumber({
    required final int position,
    final int? value,
    final bool selected,
  }) = _$CartelaNumberImpl;

  factory _CartelaNumber.fromJson(Map<String, dynamic> json) =
      _$CartelaNumberImpl.fromJson;

  @override
  int get position;
  @override
  int? get value;
  @override
  bool get selected;

  /// Create a copy of CartelaNumber
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CartelaNumberImplCopyWith<_$CartelaNumberImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
