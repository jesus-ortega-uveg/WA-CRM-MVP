import '../database.dart';

class WhatsappMessageTable extends SupabaseTable<WhatsappMessageRow> {
  @override
  String get tableName => 'whatsapp_message';

  @override
  WhatsappMessageRow createRow(Map<String, dynamic> data) =>
      WhatsappMessageRow(data);
}

class WhatsappMessageRow extends SupabaseDataRow {
  WhatsappMessageRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => WhatsappMessageTable();

  String get id => getField<String>('id')!;
  set id(String value) => setField<String>('id', value);

  String? get whatsappId => getField<String>('whatsapp_id');
  set whatsappId(String? value) => setField<String>('whatsapp_id', value);

  bool get fromMe => getField<bool>('from_me')!;
  set fromMe(bool value) => setField<bool>('from_me', value);

  String get type => getField<String>('type')!;
  set type(String value) => setField<String>('type', value);

  String get source => getField<String>('source')!;
  set source(String value) => setField<String>('source', value);

  String get body => getField<String>('body')!;
  set body(String value) => setField<String>('body', value);

  DateTime get timestamp => getField<DateTime>('timestamp')!;
  set timestamp(DateTime value) => setField<DateTime>('timestamp', value);

  String get fromName => getField<String>('from_name')!;
  set fromName(String value) => setField<String>('from_name', value);

  String? get service => getField<String>('service');
  set service(String? value) => setField<String>('service', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  DateTime get updatedAt => getField<DateTime>('updated_at')!;
  set updatedAt(DateTime value) => setField<DateTime>('updated_at', value);

  bool get newField => getField<bool>('new')!;
  set newField(bool value) => setField<bool>('new', value);

  String get channelId => getField<String>('channel_id')!;
  set channelId(String value) => setField<String>('channel_id', value);

  String get contactId => getField<String>('contact_id')!;
  set contactId(String value) => setField<String>('contact_id', value);
}
