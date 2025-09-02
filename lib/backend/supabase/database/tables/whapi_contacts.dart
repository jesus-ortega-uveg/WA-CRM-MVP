import '../database.dart';

class WhapiContactsTable extends SupabaseTable<WhapiContactsRow> {
  @override
  String get tableName => 'whapi_contacts';

  @override
  WhapiContactsRow createRow(Map<String, dynamic> data) =>
      WhapiContactsRow(data);
}

class WhapiContactsRow extends SupabaseDataRow {
  WhapiContactsRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => WhapiContactsTable();

  String get id => getField<String>('id')!;
  set id(String value) => setField<String>('id', value);

  String? get phoneNumber => getField<String>('phone_number');
  set phoneNumber(String? value) => setField<String>('phone_number', value);

  String? get name => getField<String>('name');
  set name(String? value) => setField<String>('name', value);

  bool? get isGroup => getField<bool>('is_group');
  set isGroup(bool? value) => setField<bool>('is_group', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);

  String? get channelId => getField<String>('channel_id');
  set channelId(String? value) => setField<String>('channel_id', value);
}
