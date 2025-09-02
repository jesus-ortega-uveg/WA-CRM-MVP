import '../database.dart';

class BotBotactivityTable extends SupabaseTable<BotBotactivityRow> {
  @override
  String get tableName => 'bot_botactivity';

  @override
  BotBotactivityRow createRow(Map<String, dynamic> data) =>
      BotBotactivityRow(data);
}

class BotBotactivityRow extends SupabaseDataRow {
  BotBotactivityRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => BotBotactivityTable();

  String get uuid => getField<String>('uuid')!;
  set uuid(String value) => setField<String>('uuid', value);

  int get pid => getField<int>('pid')!;
  set pid(int value) => setField<int>('pid', value);

  String get threadName => getField<String>('thread_name')!;
  set threadName(String value) => setField<String>('thread_name', value);

  String get status => getField<String>('status')!;
  set status(String value) => setField<String>('status', value);

  DateTime get startedAt => getField<DateTime>('started_at')!;
  set startedAt(DateTime value) => setField<DateTime>('started_at', value);

  DateTime? get stoppedAt => getField<DateTime>('stopped_at');
  set stoppedAt(DateTime? value) => setField<DateTime>('stopped_at', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  DateTime get updatedAt => getField<DateTime>('updated_at')!;
  set updatedAt(DateTime value) => setField<DateTime>('updated_at', value);

  String get channelId => getField<String>('channel_id')!;
  set channelId(String value) => setField<String>('channel_id', value);

  String get contactId => getField<String>('contact_id')!;
  set contactId(String value) => setField<String>('contact_id', value);

  int? get threadIdent => getField<int>('thread_ident');
  set threadIdent(int? value) => setField<int>('thread_ident', value);
}
