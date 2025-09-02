import '../database.dart';

class WhapiChannelsTable extends SupabaseTable<WhapiChannelsRow> {
  @override
  String get tableName => 'whapi_channels';

  @override
  WhapiChannelsRow createRow(Map<String, dynamic> data) =>
      WhapiChannelsRow(data);
}

class WhapiChannelsRow extends SupabaseDataRow {
  WhapiChannelsRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => WhapiChannelsTable();

  String get id => getField<String>('id')!;
  set id(String value) => setField<String>('id', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);

  String? get phoneNumber => getField<String>('phone_number');
  set phoneNumber(String? value) => setField<String>('phone_number', value);

  String? get ownerId => getField<String>('owner_id');
  set ownerId(String? value) => setField<String>('owner_id', value);

  String? get token => getField<String>('token');
  set token(String? value) => setField<String>('token', value);
}
