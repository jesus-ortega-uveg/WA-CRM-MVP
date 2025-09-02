import '../database.dart';

class WhatsappWhapinotificationTable
    extends SupabaseTable<WhatsappWhapinotificationRow> {
  @override
  String get tableName => 'whatsapp_whapinotification';

  @override
  WhatsappWhapinotificationRow createRow(Map<String, dynamic> data) =>
      WhatsappWhapinotificationRow(data);
}

class WhatsappWhapinotificationRow extends SupabaseDataRow {
  WhatsappWhapinotificationRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => WhatsappWhapinotificationTable();

  String get id => getField<String>('id')!;
  set id(String value) => setField<String>('id', value);

  int get count => getField<int>('count')!;
  set count(int value) => setField<int>('count', value);

  String? get ownerId => getField<String>('owner_id');
  set ownerId(String? value) => setField<String>('owner_id', value);
}
