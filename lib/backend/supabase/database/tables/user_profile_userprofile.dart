import '../database.dart';

class UserProfileUserprofileTable
    extends SupabaseTable<UserProfileUserprofileRow> {
  @override
  String get tableName => 'user_profile_userprofile';

  @override
  UserProfileUserprofileRow createRow(Map<String, dynamic> data) =>
      UserProfileUserprofileRow(data);
}

class UserProfileUserprofileRow extends SupabaseDataRow {
  UserProfileUserprofileRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => UserProfileUserprofileTable();

  String get id => getField<String>('id')!;
  set id(String value) => setField<String>('id', value);

  String get displayName => getField<String>('display_name')!;
  set displayName(String value) => setField<String>('display_name', value);

  String get role => getField<String>('role')!;
  set role(String value) => setField<String>('role', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  bool get isActive => getField<bool>('is_active')!;
  set isActive(bool value) => setField<bool>('is_active', value);

  String get user => getField<String>('user')!;
  set user(String value) => setField<String>('user', value);
}
