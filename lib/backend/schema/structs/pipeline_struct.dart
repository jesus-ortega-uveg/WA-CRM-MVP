// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';
import '/backend/schema/enums/enums.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PipelineStruct extends BaseStruct {
  PipelineStruct({
    String? id,
    String? name,
    String? description,
    String? color,
    List<PhaseStruct>? phases,
  })  : _id = id,
        _name = name,
        _description = description,
        _color = color,
        _phases = phases;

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

  // "description" field.
  String? _description;
  String get description => _description ?? '';
  set description(String? val) => _description = val;

  bool hasDescription() => _description != null;

  // "color" field.
  String? _color;
  String get color => _color ?? '';
  set color(String? val) => _color = val;

  bool hasColor() => _color != null;

  // "phases" field.
  List<PhaseStruct>? _phases;
  List<PhaseStruct> get phases => _phases ?? const [];
  set phases(List<PhaseStruct>? val) => _phases = val;

  void updatePhases(Function(List<PhaseStruct>) updateFn) {
    updateFn(_phases ??= []);
  }

  bool hasPhases() => _phases != null;

  static PipelineStruct fromMap(Map<String, dynamic> data) => PipelineStruct(
        id: data['id'] as String?,
        name: data['name'] as String?,
        description: data['description'] as String?,
        color: data['color'] as String?,
        phases: getStructList(
          data['phases'],
          PhaseStruct.fromMap,
        ),
      );

  static PipelineStruct? maybeFromMap(dynamic data) =>
      data is Map ? PipelineStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'id': _id,
        'name': _name,
        'description': _description,
        'color': _color,
        'phases': _phases?.map((e) => e.toMap()).toList(),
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
        'description': serializeParam(
          _description,
          ParamType.String,
        ),
        'color': serializeParam(
          _color,
          ParamType.String,
        ),
        'phases': serializeParam(
          _phases,
          ParamType.DataStruct,
          isList: true,
        ),
      }.withoutNulls;

  static PipelineStruct fromSerializableMap(Map<String, dynamic> data) =>
      PipelineStruct(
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
        description: deserializeParam(
          data['description'],
          ParamType.String,
          false,
        ),
        color: deserializeParam(
          data['color'],
          ParamType.String,
          false,
        ),
        phases: deserializeStructParam<PhaseStruct>(
          data['phases'],
          ParamType.DataStruct,
          true,
          structBuilder: PhaseStruct.fromSerializableMap,
        ),
      );

  @override
  String toString() => 'PipelineStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    const listEquality = ListEquality();
    return other is PipelineStruct &&
        id == other.id &&
        name == other.name &&
        description == other.description &&
        color == other.color &&
        listEquality.equals(phases, other.phases);
  }

  @override
  int get hashCode =>
      const ListEquality().hash([id, name, description, color, phases]);
}

PipelineStruct createPipelineStruct({
  String? id,
  String? name,
  String? description,
  String? color,
}) =>
    PipelineStruct(
      id: id,
      name: name,
      description: description,
      color: color,
    );
