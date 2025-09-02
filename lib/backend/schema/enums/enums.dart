import 'package:collection/collection.dart';

enum SettingsSection {
  perfil,
  notificaciones,
  preferencias,
  base_de_datos,
  automatizacion,
  analiticas,
  seguridad,
}

extension FFEnumExtensions<T extends Enum> on T {
  String serialize() => name;
}

extension FFEnumListExtensions<T extends Enum> on Iterable<T> {
  T? deserialize(String? value) =>
      firstWhereOrNull((e) => e.serialize() == value);
}

T? deserializeEnum<T>(String? value) {
  switch (T) {
    case (SettingsSection):
      return SettingsSection.values.deserialize(value) as T?;
    default:
      return null;
  }
}
