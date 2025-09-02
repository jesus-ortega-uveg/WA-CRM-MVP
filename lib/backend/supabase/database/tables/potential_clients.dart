import '../database.dart';

class PotentialClientsTable extends SupabaseTable<PotentialClientsRow> {
  @override
  String get tableName => 'potential_clients';

  @override
  PotentialClientsRow createRow(Map<String, dynamic> data) =>
      PotentialClientsRow(data);
}

class PotentialClientsRow extends SupabaseDataRow {
  PotentialClientsRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => PotentialClientsTable();

  String get id => getField<String>('id')!;
  set id(String value) => setField<String>('id', value);

  String? get fullName => getField<String>('full_name');
  set fullName(String? value) => setField<String>('full_name', value);

  String? get phone => getField<String>('phone');
  set phone(String? value) => setField<String>('phone', value);

  String? get email => getField<String>('email');
  set email(String? value) => setField<String>('email', value);

  String? get contactSource => getField<String>('contact_source');
  set contactSource(String? value) => setField<String>('contact_source', value);

  double? get estimatedBudget => getField<double>('estimated_budget');
  set estimatedBudget(double? value) =>
      setField<double>('estimated_budget', value);

  bool? get hasMortgageCredit => getField<bool>('has_mortgage_credit');
  set hasMortgageCredit(bool? value) =>
      setField<bool>('has_mortgage_credit', value);

  String? get city => getField<String>('city');
  set city(String? value) => setField<String>('city', value);

  String? get areaOfInterest => getField<String>('area_of_interest');
  set areaOfInterest(String? value) =>
      setField<String>('area_of_interest', value);

  String? get propertyType => getField<String>('property_type');
  set propertyType(String? value) => setField<String>('property_type', value);

  String? get specificRequirements => getField<String>('specific_requirements');
  set specificRequirements(String? value) =>
      setField<String>('specific_requirements', value);

  bool? get requiresLegalCertainty =>
      getField<bool>('requires_legal_certainty');
  set requiresLegalCertainty(bool? value) =>
      setField<bool>('requires_legal_certainty', value);

  bool? get followUpStatus => getField<bool>('follow_up_status');
  set followUpStatus(bool? value) => setField<bool>('follow_up_status', value);

  DateTime? get registrationDate => getField<DateTime>('registration_date');
  set registrationDate(DateTime? value) =>
      setField<DateTime>('registration_date', value);

  String? get explanationAudioUrl => getField<String>('explanation_audio_url');
  set explanationAudioUrl(String? value) =>
      setField<String>('explanation_audio_url', value);

  String? get additionalNotes => getField<String>('additional_notes');
  set additionalNotes(String? value) =>
      setField<String>('additional_notes', value);

  String? get contactId => getField<String>('contact_id');
  set contactId(String? value) => setField<String>('contact_id', value);

  bool? get isNew => getField<bool>('is_new');
  set isNew(bool? value) => setField<bool>('is_new', value);

  String? get channelId => getField<String>('channel_id');
  set channelId(String? value) => setField<String>('channel_id', value);
}
