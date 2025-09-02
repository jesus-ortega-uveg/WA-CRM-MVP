// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PhaseStruct extends BaseStruct {
  PhaseStruct({
    String? id,
    String? name,
    String? color,
    int? order,
    List<AutomationStruct>? automations,
  })  : _id = id,
        _name = name,
        _color = color,
        _order = order,
        _automations = automations;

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

  // "color" field.
  String? _color;
  String get color => _color ?? '';
  set color(String? val) => _color = val;

  bool hasColor() => _color != null;

  // "order" field.
  int? _order;
  int get order => _order ?? 0;
  set order(int? val) => _order = val;

  void incrementOrder(int amount) => order = order + amount;

  bool hasOrder() => _order != null;

  // "automations" field.
  List<AutomationStruct>? _automations;
  List<AutomationStruct> get automations => _automations ?? const [];
  set automations(List<AutomationStruct>? val) => _automations = val;

  void updateAutomations(Function(List<AutomationStruct>) updateFn) {
    updateFn(_automations ??= []);
  }

  bool hasAutomations() => _automations != null;

  static PhaseStruct fromMap(Map<String, dynamic> data) => PhaseStruct(
        id: data['id'] as String?,
        name: data['name'] as String?,
        color: data['color'] as String?,
        order: castToType<int>(data['order']),
        automations: getStructList(
          data['automations'],
          AutomationStruct.fromMap,
        ),
      );

  static PhaseStruct? maybeFromMap(dynamic data) =>
      data is Map ? PhaseStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'id': _id,
        'name': _name,
        'color': _color,
        'order': _order,
        'automations': _automations?.map((e) => e.toMap()).toList(),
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
        'color': serializeParam(
          _color,
          ParamType.String,
        ),
        'order': serializeParam(
          _order,
          ParamType.int,
        ),
        'automations': serializeParam(
          _automations,
          ParamType.DataStruct,
          isList: true,
        ),
      }.withoutNulls;

  static PhaseStruct fromSerializableMap(Map<String, dynamic> data) =>
      PhaseStruct(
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
        color: deserializeParam(
          data['color'],
          ParamType.String,
          false,
        ),
        order: deserializeParam(
          data['order'],
          ParamType.int,
          false,
        ),
        automations: deserializeStructParam<AutomationStruct>(
          data['automations'],
          ParamType.DataStruct,
          true,
          structBuilder: AutomationStruct.fromSerializableMap,
        ),
      );

  @override
  String toString() => 'PhaseStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is PhaseStruct &&
        id == other.id &&
        name == other.name &&
        color == other.color &&
        order == other.order &&
        listEquality.equals(automations, other.automations);
  }

  @override
  int get hashCode =>
      const ListEquality().hash([id, name, color, order, automations]);
}

PhaseStruct createPhaseStruct({
  String? id,
  String? name,
  String? color,
  int? order,
}) =>
    PhaseStruct(
      id: id,
      name: name,
      color: color,
      order: order,
    );
