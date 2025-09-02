// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class AutomationStruct extends BaseStruct {
  AutomationStruct({
    String? id,
    String? type,
    String? action,
    List<String>? conditions,
    String? prompt,
  })  : _id = id,
        _type = type,
        _action = action,
        _conditions = conditions,
        _prompt = prompt;

  // "id" field.
  String? _id;
  String get id => _id ?? '';
  set id(String? val) => _id = val;

  bool hasId() => _id != null;

  // "type" field.
  String? _type;
  String get type => _type ?? '';
  set type(String? val) => _type = val;

  bool hasType() => _type != null;

  // "action" field.
  String? _action;
  String get action => _action ?? '';
  set action(String? val) => _action = val;

  bool hasAction() => _action != null;

  // "conditions" field.
  List<String>? _conditions;
  List<String> get conditions => _conditions ?? const [];
  set conditions(List<String>? val) => _conditions = val;

  void updateConditions(Function(List<String>) updateFn) {
    updateFn(_conditions ??= []);
  }

  bool hasConditions() => _conditions != null;

  // "prompt" field.
  String? _prompt;
  String get prompt => _prompt ?? '';
  set prompt(String? val) => _prompt = val;

  bool hasPrompt() => _prompt != null;

  static AutomationStruct fromMap(Map<String, dynamic> data) =>
      AutomationStruct(
        id: data['id'] as String?,
        type: data['type'] as String?,
        action: data['action'] as String?,
        conditions: getDataList(data['conditions']),
        prompt: data['prompt'] as String?,
      );

  static AutomationStruct? maybeFromMap(dynamic data) => data is Map
      ? AutomationStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'id': _id,
        'type': _type,
        'action': _action,
        'conditions': _conditions,
        'prompt': _prompt,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'id': serializeParam(
          _id,
          ParamType.String,
        ),
        'type': serializeParam(
          _type,
          ParamType.String,
        ),
        'action': serializeParam(
          _action,
          ParamType.String,
        ),
        'conditions': serializeParam(
          _conditions,
          ParamType.String,
          isList: true,
        ),
        'prompt': serializeParam(
          _prompt,
          ParamType.String,
        ),
      }.withoutNulls;

  static AutomationStruct fromSerializableMap(Map<String, dynamic> data) =>
      AutomationStruct(
        id: deserializeParam(
          data['id'],
          ParamType.String,
          false,
        ),
        type: deserializeParam(
          data['type'],
          ParamType.String,
          false,
        ),
        action: deserializeParam(
          data['action'],
          ParamType.String,
          false,
        ),
        conditions: deserializeParam<String>(
          data['conditions'],
          ParamType.String,
          true,
        ),
        prompt: deserializeParam(
          data['prompt'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'AutomationStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is AutomationStruct &&
        id == other.id &&
        type == other.type &&
        action == other.action &&
        listEquality.equals(conditions, other.conditions) &&
        prompt == other.prompt;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([id, type, action, conditions, prompt]);
}

AutomationStruct createAutomationStruct({
  String? id,
  String? type,
  String? action,
  String? prompt,
}) =>
    AutomationStruct(
      id: id,
      type: type,
      action: action,
      prompt: prompt,
    );
