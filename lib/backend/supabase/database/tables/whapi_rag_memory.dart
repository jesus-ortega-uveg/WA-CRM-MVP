import '../database.dart';

class WhapiRagMemoryTable extends SupabaseTable<WhapiRagMemoryRow> {
  @override
  String get tableName => 'whapi_rag_memory';

  @override
  WhapiRagMemoryRow createRow(Map<String, dynamic> data) =>
      WhapiRagMemoryRow(data);
}

class WhapiRagMemoryRow extends SupabaseDataRow {
  WhapiRagMemoryRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => WhapiRagMemoryTable();

  String get id => getField<String>('id')!;
  set id(String value) => setField<String>('id', value);

  String? get chatId => getField<String>('chat_id');
  set chatId(String? value) => setField<String>('chat_id', value);

  String? get message => getField<String>('message');
  set message(String? value) => setField<String>('message', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);
}
