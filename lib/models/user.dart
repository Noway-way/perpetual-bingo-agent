import 'package:freezed_annotation/freezed_annotation.dart';
part 'user.freezed.dart';
part 'user.g.dart';

@freezed
class AppUser with _$AppUser {
  const factory AppUser({
    String? id,
    String? email,
    String? username,
    String? photoUrl,
    DateTime? lastSeen,
    DateTime? createdAt,
    Map<String, dynamic>? branches,
  }) = _AppUser;

  factory AppUser.fromJson(Map<String, Object?> json) =>
      _$AppUserFromJson(json);
}
