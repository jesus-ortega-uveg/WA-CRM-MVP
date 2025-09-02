// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class LeadStruct extends BaseStruct {
  LeadStruct({
    String? id,
    String? name,
    String? email,
    String? phone,
    String? company,
    String? position,
    String? phaseId,
    String? priority,
    String? source,
    double? value,
    String? assignedTo,
    List<String>? tags,
    String? notes,
    String? status,
    DateTime? createdAt,
    String? lastActivity,
    String? avatar,
  })  : _id = id,
        _name = name,
        _email = email,
        _phone = phone,
        _company = company,
        _position = position,
        _phaseId = phaseId,
        _priority = priority,
        _source = source,
        _value = value,
        _assignedTo = assignedTo,
        _tags = tags,
        _notes = notes,
        _status = status,
        _createdAt = createdAt,
        _lastActivity = lastActivity,
        _avatar = avatar;

  // "id" field.
  String? _id;
  String get id => _id ?? '';
  set id(String? val) => _id = val;

  bool hasId() => _id != null;

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  set name(String? val) => _name = val;

  bool hasName() => _name != null;

  // "email" field.
  String? _email;
  String get email => _email ?? '';
  set email(String? val) => _email = val;

  bool hasEmail() => _email != null;

  // "phone" field.
  String? _phone;
  String get phone => _phone ?? '';
  set phone(String? val) => _phone = val;

  bool hasPhone() => _phone != null;

  // "company" field.
  String? _company;
  String get company => _company ?? '';
  set company(String? val) => _company = val;

  bool hasCompany() => _company != null;

  // "position" field.
  String? _position;
  String get position => _position ?? '';
  set position(String? val) => _position = val;

  bool hasPosition() => _position != null;

  // "phaseId" field.
  String? _phaseId;
  String get phaseId => _phaseId ?? '';
  set phaseId(String? val) => _phaseId = val;

  bool hasPhaseId() => _phaseId != null;

  // "priority" field.
  String? _priority;
  String get priority => _priority ?? '';
  set priority(String? val) => _priority = val;

  bool hasPriority() => _priority != null;

  // "source" field.
  String? _source;
  String get source => _source ?? '';
  set source(String? val) => _source = val;

  bool hasSource() => _source != null;

  // "value" field.
  double? _value;
  double get value => _value ?? 0.0;
  set value(double? val) => _value = val;

  void incrementValue(double amount) => value = value + amount;

  bool hasValue() => _value != null;

  // "assignedTo" field.
  String? _assignedTo;
  String get assignedTo => _assignedTo ?? '';
  set assignedTo(String? val) => _assignedTo = val;

  bool hasAssignedTo() => _assignedTo != null;

  // "tags" field.
  List<String>? _tags;
  List<String> get tags => _tags ?? const [];
  set tags(List<String>? val) => _tags = val;

  void updateTags(Function(List<String>) updateFn) {
    updateFn(_tags ??= []);
  }

  bool hasTags() => _tags != null;

  // "notes" field.
  String? _notes;
  String get notes => _notes ?? '';
  set notes(String? val) => _notes = val;

  bool hasNotes() => _notes != null;

  // "status" field.
  String? _status;
  String get status => _status ?? '';
  set status(String? val) => _status = val;

  bool hasStatus() => _status != null;

  // "createdAt" field.
  DateTime? _createdAt;
  DateTime? get createdAt => _createdAt;
  set createdAt(DateTime? val) => _createdAt = val;

  bool hasCreatedAt() => _createdAt != null;

  // "lastActivity" field.
  String? _lastActivity;
  String get lastActivity => _lastActivity ?? '';
  set lastActivity(String? val) => _lastActivity = val;

  bool hasLastActivity() => _lastActivity != null;

  // "avatar" field.
  String? _avatar;
  String get avatar => _avatar ?? '';
  set avatar(String? val) => _avatar = val;

  bool hasAvatar() => _avatar != null;

  static LeadStruct fromMap(Map<String, dynamic> data) => LeadStruct(
        id: data['id'] as String?,
        name: data['name'] as String?,
        email: data['email'] as String?,
        phone: data['phone'] as String?,
        company: data['company'] as String?,
        position: data['position'] as String?,
        phaseId: data['phaseId'] as String?,
        priority: data['priority'] as String?,
        source: data['source'] as String?,
        value: castToType<double>(data['value']),
        assignedTo: data['assignedTo'] as String?,
        tags: getDataList(data['tags']),
        notes: data['notes'] as String?,
        status: data['status'] as String?,
        createdAt: data['createdAt'] as DateTime?,
        lastActivity: data['lastActivity'] as String?,
        avatar: data['avatar'] as String?,
      );

  static LeadStruct? maybeFromMap(dynamic data) =>
      data is Map ? LeadStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'id': _id,
        'name': _name,
        'email': _email,
        'phone': _phone,
        'company': _company,
        'position': _position,
        'phaseId': _phaseId,
        'priority': _priority,
        'source': _source,
        'value': _value,
        'assignedTo': _assignedTo,
        'tags': _tags,
        'notes': _notes,
        'status': _status,
        'createdAt': _createdAt,
        'lastActivity': _lastActivity,
        'avatar': _avatar,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'id': serializeParam(
          _id,
          ParamType.String,
        ),
        'name': serializeParam(
          _name,
          ParamType.String,
        ),
        'email': serializeParam(
          _email,
          ParamType.String,
        ),
        'phone': serializeParam(
          _phone,
          ParamType.String,
        ),
        'company': serializeParam(
          _company,
          ParamType.String,
        ),
        'position': serializeParam(
          _position,
          ParamType.String,
        ),
        'phaseId': serializeParam(
          _phaseId,
          ParamType.String,
        ),
        'priority': serializeParam(
          _priority,
          ParamType.String,
        ),
        'source': serializeParam(
          _source,
          ParamType.String,
        ),
        'value': serializeParam(
          _value,
          ParamType.double,
        ),
        'assignedTo': serializeParam(
          _assignedTo,
          ParamType.String,
        ),
        'tags': serializeParam(
          _tags,
          ParamType.String,
          isList: true,
        ),
        'notes': serializeParam(
          _notes,
          ParamType.String,
        ),
        'status': serializeParam(
          _status,
          ParamType.String,
        ),
        'createdAt': serializeParam(
          _createdAt,
          ParamType.DateTime,
        ),
        'lastActivity': serializeParam(
          _lastActivity,
          ParamType.String,
        ),
        'avatar': serializeParam(
          _avatar,
          ParamType.String,
        ),
      }.withoutNulls;

  static LeadStruct fromSerializableMap(Map<String, dynamic> data) =>
      LeadStruct(
        id: deserializeParam(
          data['id'],
          ParamType.String,
          false,
        ),
        name: deserializeParam(
          data['name'],
          ParamType.String,
          false,
        ),
        email: deserializeParam(
          data['email'],
          ParamType.String,
          false,
        ),
        phone: deserializeParam(
          data['phone'],
          ParamType.String,
          false,
        ),
        company: deserializeParam(
          data['company'],
          ParamType.String,
          false,
        ),
        position: deserializeParam(
          data['position'],
          ParamType.String,
          false,
        ),
        phaseId: deserializeParam(
          data['phaseId'],
          ParamType.String,
          false,
        ),
        priority: deserializeParam(
          data['priority'],
          ParamType.String,
          false,
        ),
        source: deserializeParam(
          data['source'],
          ParamType.String,
          false,
        ),
        value: deserializeParam(
          data['value'],
          ParamType.double,
          false,
        ),
        assignedTo: deserializeParam(
          data['assignedTo'],
          ParamType.String,
          false,
        ),
        tags: deserializeParam<String>(
          data['tags'],
          ParamType.String,
          true,
        ),
        notes: deserializeParam(
          data['notes'],
          ParamType.String,
          false,
        ),
        status: deserializeParam(
          data['status'],
          ParamType.String,
          false,
        ),
        createdAt: deserializeParam(
          data['createdAt'],
          ParamType.DateTime,
          false,
        ),
        lastActivity: deserializeParam(
          data['lastActivity'],
          ParamType.String,
          false,
        ),
        avatar: deserializeParam(
          data['avatar'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'LeadStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is LeadStruct &&
        id == other.id &&
        name == other.name &&
        email == other.email &&
        phone == other.phone &&
        company == other.company &&
        position == other.position &&
        phaseId == other.phaseId &&
        priority == other.priority &&
        source == other.source &&
        value == other.value &&
        assignedTo == other.assignedTo &&
        listEquality.equals(tags, other.tags) &&
        notes == other.notes &&
        status == other.status &&
        createdAt == other.createdAt &&
        lastActivity == other.lastActivity &&
        avatar == other.avatar;
  }

  @override
  int get hashCode => const ListEquality().hash([
        id,
        name,
        email,
        phone,
        company,
        position,
        phaseId,
        priority,
        source,
        value,
        assignedTo,
        tags,
        notes,
        status,
        createdAt,
        lastActivity,
        avatar
      ]);
}

LeadStruct createLeadStruct({
  String? id,
  String? name,
  String? email,
  String? phone,
  String? company,
  String? position,
  String? phaseId,
  String? priority,
  String? source,
  double? value,
  String? assignedTo,
  String? notes,
  String? status,
  DateTime? createdAt,
  String? lastActivity,
  String? avatar,
}) =>
    LeadStruct(
      id: id,
      name: name,
      email: email,
      phone: phone,
      company: company,
      position: position,
      phaseId: phaseId,
      priority: priority,
      source: source,
      value: value,
      assignedTo: assignedTo,
      notes: notes,
      status: status,
      createdAt: createdAt,
      lastActivity: lastActivity,
      avatar: avatar,
    );
