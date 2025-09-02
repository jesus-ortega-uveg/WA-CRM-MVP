import '../database.dart';

class WhatsappContactTable extends SupabaseTable<WhatsappContactRow> {
  @override
  String get tableName => 'whatsapp_contact';

  @override
  WhatsappContactRow createRow(Map<String, dynamic> data) =>
      WhatsappContactRow(data);
}

class WhatsappContactRow extends SupabaseDataRow {
  WhatsappContactRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => WhatsappContactTable();

  String get id => getField<String>('id')!;
  set id(String value) => setField<String>('id', value);

  String? get whatsappId => getField<String>('whatsapp_id');
  set whatsappId(String? value) => setField<String>('whatsapp_id', value);

  String get phoneNumber => getField<String>('phone_number')!;
  set phoneNumber(String value) => setField<String>('phone_number', value);

  String get name => getField<String>('name')!;
  set name(String value) => setField<String>('name', value);

  bool get isGroup => getField<bool>('is_group')!;
  set isGroup(bool value) => setField<bool>('is_group', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String? get note => getField<String>('note');
  set note(String? value) => setField<String>('note', value);

  String? get mediaReference => getField<String>('media_reference');
  set mediaReference(String? value) =>
      setField<String>('media_reference', value);

  bool get botActive => getField<bool>('bot_active')!;
  set botActive(bool value) => setField<bool>('bot_active', value);

  String? get channelId => getField<String>('channel_id');
  set channelId(String? value) => setField<String>('channel_id', value);

  String? get ownerId => getField<String>('owner_id');
  set ownerId(String? value) => setField<String>('owner_id', value);
}
