import 'package:freezed_annotation/freezed_annotation.dart';
part 'user.freezed.dart';
part 'user.g.dart';

@Freezed()
class AppUser with _$AppUser {
  const factory AppUser({
    String? id,
    String? email,
    String? username,
    String? photoUrl,
    DateTime? lastSeen,
    DateTime? createdAt,
  }) = _AppUser;

  factory AppUser.fromJson(Map<String, Object?> json) =>
      _$AppUserFromJson(json);
}
