import '../database.dart';

class WhatsappChannelTable extends SupabaseTable<WhatsappChannelRow> {
  @override
  String get tableName => 'whatsapp_channel';

  @override
  WhatsappChannelRow createRow(Map<String, dynamic> data) =>
      WhatsappChannelRow(data);
}

class WhatsappChannelRow extends SupabaseDataRow {
  WhatsappChannelRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => WhatsappChannelTable();

  String get id => getField<String>('id')!;
  set id(String value) => setField<String>('id', value);

  String get provider => getField<String>('provider')!;
  set provider(String value) => setField<String>('provider', value);

  String get phoneNumber => getField<String>('phone_number')!;
  set phoneNumber(String value) => setField<String>('phone_number', value);

  String? get channelId => getField<String>('channel_id');
  set channelId(String? value) => setField<String>('channel_id', value);

  String? get token => getField<String>('token');
  set token(String? value) => setField<String>('token', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  String? get prompt => getField<String>('prompt');
  set prompt(String? value) => setField<String>('prompt', value);

  bool get active => getField<bool>('active')!;
  set active(bool value) => setField<bool>('active', value);

  int get waitTime => getField<int>('wait_time')!;
  set waitTime(int value) => setField<int>('wait_time', value);

  int get interactionLimit => getField<int>('interaction_limit')!;
  set interactionLimit(int value) => setField<int>('interaction_limit', value);

  int get interactionSleep => getField<int>('interaction_sleep')!;
  set interactionSleep(int value) => setField<int>('interaction_sleep', value);

  bool get onlyNewChats => getField<bool>('only_new_chats')!;
  set onlyNewChats(bool value) => setField<bool>('only_new_chats', value);

  String? get ownerId => getField<String>('owner_id');
  set ownerId(String? value) => setField<String>('owner_id', value);

  DateTime? get updatedAt => getField<DateTime>('updated_at');
  set updatedAt(DateTime? value) => setField<DateTime>('updated_at', value);
}
