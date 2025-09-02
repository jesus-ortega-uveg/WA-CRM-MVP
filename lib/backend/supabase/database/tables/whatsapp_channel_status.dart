import '../database.dart';

class WhatsappChannelStatusTable
    extends SupabaseTable<WhatsappChannelStatusRow> {
  @override
  String get tableName => 'whatsapp_channel_status';

  @override
  WhatsappChannelStatusRow createRow(Map<String, dynamic> data) =>
      WhatsappChannelStatusRow(data);
}

class WhatsappChannelStatusRow extends SupabaseDataRow {
  WhatsappChannelStatusRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => WhatsappChannelStatusTable();

  String get id => getField<String>('id')!;
  set id(String value) => setField<String>('id', value);

  String get status => getField<String>('status')!;
  set status(String value) => setField<String>('status', value);

  String? get description => getField<String>('description');
  set description(String? value) => setField<String>('description', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  DateTime get updatedAt => getField<DateTime>('updated_at')!;
  set updatedAt(DateTime value) => setField<DateTime>('updated_at', value);

  String get channelId => getField<String>('channel_id')!;
  set channelId(String value) => setField<String>('channel_id', value);
}
