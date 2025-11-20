// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'credit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Credit _$CreditFromJson(Map<String, dynamic> json) {
  return _Credit.fromJson(json);
}

/// @nodoc
mixin _$Credit {
  int get availableCredit => throw _privateConstructorUsedError;
  set availableCredit(int value) => throw _privateConstructorUsedError;
  int get cashEarned => throw _privateConstructorUsedError;
  set cashEarned(int value) => throw _privateConstructorUsedError;
  int get cashPaid => throw _privateConstructorUsedError;
  set cashPaid(int value) => throw _privateConstructorUsedError;
  int? get currentCredit => throw _privateConstructorUsedError;
  set currentCredit(int? value) => throw _privateConstructorUsedError;
  List<CreditHistory> get creditHistorys => throw _privateConstructorUsedError;
  set creditHistorys(List<CreditHistory> value) =>
      throw _privateConstructorUsedError;

  /// Serializes this Credit to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Credit
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CreditCopyWith<Credit> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CreditCopyWith<$Res> {
  factory $CreditCopyWith(Credit value, $Res Function(Credit) then) =
      _$CreditCopyWithImpl<$Res, Credit>;
  @useResult
  $Res call(
      {int availableCredit,
      int cashEarned,
      int cashPaid,
      int? currentCredit,
      List<CreditHistory> creditHistorys});
}

/// @nodoc
class _$CreditCopyWithImpl<$Res, $Val extends Credit>
    implements $CreditCopyWith<$Res> {
  _$CreditCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Credit
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? availableCredit = null,
    Object? cashEarned = null,
    Object? cashPaid = null,
    Object? currentCredit = freezed,
    Object? creditHistorys = null,
  }) {
    return _then(_value.copyWith(
      availableCredit: null == availableCredit
          ? _value.availableCredit
          : availableCredit // ignore: cast_nullable_to_non_nullable
              as int,
      cashEarned: null == cashEarned
          ? _value.cashEarned
          : cashEarned // ignore: cast_nullable_to_non_nullable
              as int,
      cashPaid: null == cashPaid
          ? _value.cashPaid
          : cashPaid // ignore: cast_nullable_to_non_nullable
              as int,
      currentCredit: freezed == currentCredit
          ? _value.currentCredit
          : currentCredit // ignore: cast_nullable_to_non_nullable
              as int?,
      creditHistorys: null == creditHistorys
          ? _value.creditHistorys
          : creditHistorys // ignore: cast_nullable_to_non_nullable
              as List<CreditHistory>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CreditImplCopyWith<$Res> implements $CreditCopyWith<$Res> {
  factory _$$CreditImplCopyWith(
          _$CreditImpl value, $Res Function(_$CreditImpl) then) =
      __$$CreditImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int availableCredit,
      int cashEarned,
      int cashPaid,
      int? currentCredit,
      List<CreditHistory> creditHistorys});
}

/// @nodoc
class __$$CreditImplCopyWithImpl<$Res>
    extends _$CreditCopyWithImpl<$Res, _$CreditImpl>
    implements _$$CreditImplCopyWith<$Res> {
  __$$CreditImplCopyWithImpl(
      _$CreditImpl _value, $Res Function(_$CreditImpl) _then)
      : super(_value, _then);

  /// Create a copy of Credit
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? availableCredit = null,
    Object? cashEarned = null,
    Object? cashPaid = null,
    Object? currentCredit = freezed,
    Object? creditHistorys = null,
  }) {
    return _then(_$CreditImpl(
      availableCredit: null == availableCredit
          ? _value.availableCredit
          : availableCredit // ignore: cast_nullable_to_non_nullable
              as int,
      cashEarned: null == cashEarned
          ? _value.cashEarned
          : cashEarned // ignore: cast_nullable_to_non_nullable
              as int,
      cashPaid: null == cashPaid
          ? _value.cashPaid
          : cashPaid // ignore: cast_nullable_to_non_nullable
              as int,
      currentCredit: freezed == currentCredit
          ? _value.currentCredit
          : currentCredit // ignore: cast_nullable_to_non_nullable
              as int?,
      creditHistorys: null == creditHistorys
          ? _value.creditHistorys
          : creditHistorys // ignore: cast_nullable_to_non_nullable
              as List<CreditHistory>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CreditImpl with DiagnosticableTreeMixin implements _Credit {
  _$CreditImpl(
      {required this.availableCredit,
      required this.cashEarned,
      required this.cashPaid,
      this.currentCredit,
      required this.creditHistorys});

  factory _$CreditImpl.fromJson(Map<String, dynamic> json) =>
      _$$CreditImplFromJson(json);

  @override
  int availableCredit;
  @override
  int cashEarned;
  @override
  int cashPaid;
  @override
  int? currentCredit;
  @override
  List<CreditHistory> creditHistorys;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'Credit(availableCredit: $availableCredit, cashEarned: $cashEarned, cashPaid: $cashPaid, currentCredit: $currentCredit, creditHistorys: $creditHistorys)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'Credit'))
      ..add(DiagnosticsProperty('availableCredit', availableCredit))
      ..add(DiagnosticsProperty('cashEarned', cashEarned))
      ..add(DiagnosticsProperty('cashPaid', cashPaid))
      ..add(DiagnosticsProperty('currentCredit', currentCredit))
      ..add(DiagnosticsProperty('creditHistorys', creditHistorys));
  }

  /// Create a copy of Credit
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CreditImplCopyWith<_$CreditImpl> get copyWith =>
      __$$CreditImplCopyWithImpl<_$CreditImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CreditImplToJson(
      this,
    );
  }
}

abstract class _Credit implements Credit {
  factory _Credit(
      {required int availableCredit,
      required int cashEarned,
      required int cashPaid,
      int? currentCredit,
      required List<CreditHistory> creditHistorys}) = _$CreditImpl;

  factory _Credit.fromJson(Map<String, dynamic> json) = _$CreditImpl.fromJson;

  @override
  int get availableCredit;
  set availableCredit(int value);
  @override
  int get cashEarned;
  set cashEarned(int value);
  @override
  int get cashPaid;
  set cashPaid(int value);
  @override
  int? get currentCredit;
  set currentCredit(int? value);
  @override
  List<CreditHistory> get creditHistorys;
  set creditHistorys(List<CreditHistory> value);

  /// Create a copy of Credit
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CreditImplCopyWith<_$CreditImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CreditHistory _$CreditHistoryFromJson(Map<String, dynamic> json) {
  return _CreditHistory.fromJson(json);
}

/// @nodoc
mixin _$CreditHistory {
  @DateTimeTimestampConverter()
  DateTime? get dateandtime => throw _privateConstructorUsedError;
  int? get percent => throw _privateConstructorUsedError;
  int get creditAmount => throw _privateConstructorUsedError;
  int get cashAmount => throw _privateConstructorUsedError;

  /// Serializes this CreditHistory to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CreditHistory
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CreditHistoryCopyWith<CreditHistory> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CreditHistoryCopyWith<$Res> {
  factory $CreditHistoryCopyWith(
          CreditHistory value, $Res Function(CreditHistory) then) =
      _$CreditHistoryCopyWithImpl<$Res, CreditHistory>;
  @useResult
  $Res call(
      {@DateTimeTimestampConverter() DateTime? dateandtime,
      int? percent,
      int creditAmount,
      int cashAmount});
}

/// @nodoc
class _$CreditHistoryCopyWithImpl<$Res, $Val extends CreditHistory>
    implements $CreditHistoryCopyWith<$Res> {
  _$CreditHistoryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CreditHistory
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dateandtime = freezed,
    Object? percent = freezed,
    Object? creditAmount = null,
    Object? cashAmount = null,
  }) {
    return _then(_value.copyWith(
      dateandtime: freezed == dateandtime
          ? _value.dateandtime
          : dateandtime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      percent: freezed == percent
          ? _value.percent
          : percent // ignore: cast_nullable_to_non_nullable
              as int?,
      creditAmount: null == creditAmount
          ? _value.creditAmount
          : creditAmount // ignore: cast_nullable_to_non_nullable
              as int,
      cashAmount: null == cashAmount
          ? _value.cashAmount
          : cashAmount // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CreditHistoryImplCopyWith<$Res>
    implements $CreditHistoryCopyWith<$Res> {
  factory _$$CreditHistoryImplCopyWith(
          _$CreditHistoryImpl value, $Res Function(_$CreditHistoryImpl) then) =
      __$$CreditHistoryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@DateTimeTimestampConverter() DateTime? dateandtime,
      int? percent,
      int creditAmount,
      int cashAmount});
}

/// @nodoc
class __$$CreditHistoryImplCopyWithImpl<$Res>
    extends _$CreditHistoryCopyWithImpl<$Res, _$CreditHistoryImpl>
    implements _$$CreditHistoryImplCopyWith<$Res> {
  __$$CreditHistoryImplCopyWithImpl(
      _$CreditHistoryImpl _value, $Res Function(_$CreditHistoryImpl) _then)
      : super(_value, _then);

  /// Create a copy of CreditHistory
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dateandtime = freezed,
    Object? percent = freezed,
    Object? creditAmount = null,
    Object? cashAmount = null,
  }) {
    return _then(_$CreditHistoryImpl(
      dateandtime: freezed == dateandtime
          ? _value.dateandtime
          : dateandtime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      percent: freezed == percent
          ? _value.percent
          : percent // ignore: cast_nullable_to_non_nullable
              as int?,
      creditAmount: null == creditAmount
          ? _value.creditAmount
          : creditAmount // ignore: cast_nullable_to_non_nullable
              as int,
      cashAmount: null == cashAmount
          ? _value.cashAmount
          : cashAmount // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CreditHistoryImpl
    with DiagnosticableTreeMixin
    implements _CreditHistory {
  const _$CreditHistoryImpl(
      {@DateTimeTimestampConverter() this.dateandtime,
      required this.percent,
      required this.creditAmount,
      required this.cashAmount});

  factory _$CreditHistoryImpl.fromJson(Map<String, dynamic> json) =>
      _$$CreditHistoryImplFromJson(json);

  @override
  @DateTimeTimestampConverter()
  final DateTime? dateandtime;
  @override
  final int? percent;
  @override
  final int creditAmount;
  @override
  final int cashAmount;

  @override
  String toString({DiagnosticLevel minLevel = DiagnosticLevel.info}) {
    return 'CreditHistory(dateandtime: $dateandtime, percent: $percent, creditAmount: $creditAmount, cashAmount: $cashAmount)';
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(DiagnosticsProperty('type', 'CreditHistory'))
      ..add(DiagnosticsProperty('dateandtime', dateandtime))
      ..add(DiagnosticsProperty('percent', percent))
      ..add(DiagnosticsProperty('creditAmount', creditAmount))
      ..add(DiagnosticsProperty('cashAmount', cashAmount));
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CreditHistoryImpl &&
            (identical(other.dateandtime, dateandtime) ||
                other.dateandtime == dateandtime) &&
            (identical(other.percent, percent) || other.percent == percent) &&
            (identical(other.creditAmount, creditAmount) ||
                other.creditAmount == creditAmount) &&
            (identical(other.cashAmount, cashAmount) ||
                other.cashAmount == cashAmount));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, dateandtime, percent, creditAmount, cashAmount);

  /// Create a copy of CreditHistory
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CreditHistoryImplCopyWith<_$CreditHistoryImpl> get copyWith =>
      __$$CreditHistoryImplCopyWithImpl<_$CreditHistoryImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CreditHistoryImplToJson(
      this,
    );
  }
}

abstract class _CreditHistory implements CreditHistory {
  const factory _CreditHistory(
      {@DateTimeTimestampConverter() final DateTime? dateandtime,
      required final int? percent,
      required final int creditAmount,
      required final int cashAmount}) = _$CreditHistoryImpl;

  factory _CreditHistory.fromJson(Map<String, dynamic> json) =
      _$CreditHistoryImpl.fromJson;

  @override
  @DateTimeTimestampConverter()
  DateTime? get dateandtime;
  @override
  int? get percent;
  @override
  int get creditAmount;
  @override
  int get cashAmount;

  /// Create a copy of CreditHistory
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CreditHistoryImplCopyWith<_$CreditHistoryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
