import '../database.dart';

class WhatsappContactStatusTable
    extends SupabaseTable<WhatsappContactStatusRow> {
  @override
  String get tableName => 'whatsapp_contact_status';

  @override
  WhatsappContactStatusRow createRow(Map<String, dynamic> data) =>
      WhatsappContactStatusRow(data);
}

class WhatsappContactStatusRow extends SupabaseDataRow {
  WhatsappContactStatusRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => WhatsappContactStatusTable();

  String get id => getField<String>('id')!;
  set id(String value) => setField<String>('id', value);

  DateTime get createdAt => getField<DateTime>('created_at')!;
  set createdAt(DateTime value) => setField<DateTime>('created_at', value);

  DateTime get updatedAt => getField<DateTime>('updated_at')!;
  set updatedAt(DateTime value) => setField<DateTime>('updated_at', value);

  String get contactId => getField<String>('contact_id')!;
  set contactId(String value) => setField<String>('contact_id', value);

  String get statusId => getField<String>('status_id')!;
  set statusId(String value) => setField<String>('status_id', value);
}
