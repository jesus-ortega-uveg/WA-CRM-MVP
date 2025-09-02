import '../database.dart';

class WhatsappWhapicontactnotificationTable
    extends SupabaseTable<WhatsappWhapicontactnotificationRow> {
  @override
  String get tableName => 'whatsapp_whapicontactnotification';

  @override
  WhatsappWhapicontactnotificationRow createRow(Map<String, dynamic> data) =>
      WhatsappWhapicontactnotificationRow(data);
}

class WhatsappWhapicontactnotificationRow extends SupabaseDataRow {
  WhatsappWhapicontactnotificationRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => WhatsappWhapicontactnotificationTable();

  String get id => getField<String>('id')!;
  set id(String value) => setField<String>('id', value);

  bool get newMessage => getField<bool>('new_message')!;
  set newMessage(bool value) => setField<bool>('new_message', value);

  int get count => getField<int>('count')!;
  set count(int value) => setField<int>('count', value);

  String get contactId => getField<String>('contact_id')!;
  set contactId(String value) => setField<String>('contact_id', value);

  String? get ownerId => getField<String>('owner_id');
  set ownerId(String? value) => setField<String>('owner_id', value);
}
