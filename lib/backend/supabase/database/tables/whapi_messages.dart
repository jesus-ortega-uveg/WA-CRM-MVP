import '../database.dart';

class WhapiMessagesTable extends SupabaseTable<WhapiMessagesRow> {
  @override
  String get tableName => 'whapi_messages';

  @override
  WhapiMessagesRow createRow(Map<String, dynamic> data) =>
      WhapiMessagesRow(data);
}

class WhapiMessagesRow extends SupabaseDataRow {
  WhapiMessagesRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => WhapiMessagesTable();

  String get id => getField<String>('id')!;
  set id(String value) => setField<String>('id', value);

  String? get channelId => getField<String>('channel_id');
  set channelId(String? value) => setField<String>('channel_id', value);

  bool? get fromMe => getField<bool>('from_me');
  set fromMe(bool? value) => setField<bool>('from_me', value);

  String? get type => getField<String>('type');
  set type(String? value) => setField<String>('type', value);

  String? get source => getField<String>('source');
  set source(String? value) => setField<String>('source', value);

  String? get body => getField<String>('body');
  set body(String? value) => setField<String>('body', value);

  DateTime? get timestamp => getField<DateTime>('timestamp');
  set timestamp(DateTime? value) => setField<DateTime>('timestamp', value);

  String? get fromName => getField<String>('from_name');
  set fromName(String? value) => setField<String>('from_name', value);

  String? get contactId => getField<String>('contact_id');
  set contactId(String? value) => setField<String>('contact_id', value);

  String? get service => getField<String>('service');
  set service(String? value) => setField<String>('service', value);
}
