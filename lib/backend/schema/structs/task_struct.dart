// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class TaskStruct extends BaseStruct {
  TaskStruct({
    String? id,
    String? title,
    bool? completed,
    DateTime? dueDate,
  })  : _id = id,
        _title = title,
        _completed = completed,
        _dueDate = dueDate;

  // "id" field.
  String? _id;
  String get id => _id ?? '';
  set id(String? val) => _id = val;

  bool hasId() => _id != null;

  // "title" field.
  String? _title;
  String get title => _title ?? '';
  set title(String? val) => _title = val;

  bool hasTitle() => _title != null;

  // "completed" field.
  bool? _completed;
  bool get completed => _completed ?? false;
  set completed(bool? val) => _completed = val;

  bool hasCompleted() => _completed != null;

  // "dueDate" field.
  DateTime? _dueDate;
  DateTime? get dueDate => _dueDate;
  set dueDate(DateTime? val) => _dueDate = val;

  bool hasDueDate() => _dueDate != null;

  static TaskStruct fromMap(Map<String, dynamic> data) => TaskStruct(
        id: data['id'] as String?,
        title: data['title'] as String?,
        completed: data['completed'] as bool?,
        dueDate: data['dueDate'] as DateTime?,
      );

  static TaskStruct? maybeFromMap(dynamic data) =>
      data is Map ? TaskStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'id': _id,
        'title': _title,
        'completed': _completed,
        'dueDate': _dueDate,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'id': serializeParam(
          _id,
          ParamType.String,
        ),
        'title': serializeParam(
          _title,
          ParamType.String,
        ),
        'completed': serializeParam(
          _completed,
          ParamType.bool,
        ),
        'dueDate': serializeParam(
          _dueDate,
          ParamType.DateTime,
        ),
      }.withoutNulls;

  static TaskStruct fromSerializableMap(Map<String, dynamic> data) =>
      TaskStruct(
        id: deserializeParam(
          data['id'],
          ParamType.String,
          false,
        ),
        title: deserializeParam(
          data['title'],
          ParamType.String,
          false,
        ),
        completed: deserializeParam(
          data['completed'],
          ParamType.bool,
          false,
        ),
        dueDate: deserializeParam(
          data['dueDate'],
          ParamType.DateTime,
          false,
        ),
      );

  @override
  String toString() => 'TaskStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is TaskStruct &&
        id == other.id &&
        title == other.title &&
        completed == other.completed &&
        dueDate == other.dueDate;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([id, title, completed, dueDate]);
}

TaskStruct createTaskStruct({
  String? id,
  String? title,
  bool? completed,
  DateTime? dueDate,
}) =>
    TaskStruct(
      id: id,
      title: title,
      completed: completed,
      dueDate: dueDate,
    );
