import 'package:flutter/material.dart';
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import '/backend/api_requests/api_manager.dart';
import 'backend/supabase/supabase.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    prefs = await SharedPreferences.getInstance();
    _safeInit(() {
      _darkMode = prefs.getBool('ff_darkMode') ?? _darkMode;
    });
    _safeInit(() {
      _selectedLanguage =
          prefs.getString('ff_selectedLanguage') ?? _selectedLanguage;
    });
    _safeInit(() {
      _jwtToken = prefs.getString('ff_jwtToken') ?? _jwtToken;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  bool _darkMode = false;
  bool get darkMode => _darkMode;
  set darkMode(bool value) {
    _darkMode = value;
    prefs.setBool('ff_darkMode', value);
  }

  String _selectedPage = 'Dashboard';
  String get selectedPage => _selectedPage;
  set selectedPage(String value) {
    _selectedPage = value;
  }

  String _selectedLanguage = 'Spanish';
  String get selectedLanguage => _selectedLanguage;
  set selectedLanguage(String value) {
    _selectedLanguage = value;
    prefs.setString('ff_selectedLanguage', value);
  }

  SettingsSection? _settingsSection = SettingsSection.perfil;
  SettingsSection? get settingsSection => _settingsSection;
  set settingsSection(SettingsSection? value) {
    _settingsSection = value;
  }

  List<PipelineStruct> _pipelines = [
    PipelineStruct.fromSerializableMap(jsonDecode(
        '{\"id\":\"sales\",\"name\":\"Pipeline de Ventas B2B\",\"description\":\"Pipeline de Ventas B2B\",\"color\":\"blue\",\"phases\":\"[\\\"{\\\\\\\"id\\\\\\\":\\\\\\\"lead\\\\\\\",\\\\\\\"name\\\\\\\":\\\\\\\"Lead Inicial\\\\\\\",\\\\\\\"color\\\\\\\":\\\\\\\"blue\\\\\\\",\\\\\\\"order\\\\\\\":\\\\\\\"1\\\\\\\",\\\\\\\"automations\\\\\\\":\\\\\\\"[\\\\\\\\\\\\\\\"{\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"id\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\":\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"1\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\",\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"type\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\":\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"ai_message\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\",\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"action\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\":\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"Enviar mensaje de bienvenida\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\",\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"conditions\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\":\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"[\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"nuevo_lead\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"]\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\",\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"prompt\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\":\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"Hola {nombre}, gracias por tu interés en nuestros servicios. Soy {agente} y estaré encantado de ayudarte. ¿Podrías contarme más sobre tu empresa {empresa} y qué tipo de solución estás buscando?\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"}\\\\\\\\\\\\\\\"]\\\\\\\"}\\\",\\\"{\\\\\\\"id\\\\\\\":\\\\\\\"qualified\\\\\\\",\\\\\\\"name\\\\\\\":\\\\\\\"Calificado\\\\\\\",\\\\\\\"color\\\\\\\":\\\\\\\"yellow\\\\\\\",\\\\\\\"order\\\\\\\":\\\\\\\"2\\\\\\\",\\\\\\\"automations\\\\\\\":\\\\\\\"[\\\\\\\\\\\\\\\"{\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"id\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\":\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"2\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\",\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"type\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\":\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"task\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\",\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"action\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\":\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"Crear tarea de seguimiento\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\",\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"conditions\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\":\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"[]\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\",\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"prompt\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\":\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"Programar llamada de descubrimiento con {nombre} de {empresa} para validar necesidades y presupuesto\'\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"}\\\\\\\\\\\\\\\"]\\\\\\\"}\\\",\\\"{\\\\\\\"id\\\\\\\":\\\\\\\"proposal\\\\\\\",\\\\\\\"name\\\\\\\":\\\\\\\"Propuesta Enviada\\\\\\\",\\\\\\\"color\\\\\\\":\\\\\\\"purple\\\\\\\",\\\\\\\"order\\\\\\\":\\\\\\\"3\\\\\\\",\\\\\\\"automations\\\\\\\":\\\\\\\"[\\\\\\\\\\\\\\\"{\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"id\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\":\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"3\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\",\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"type\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\":\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"ai_message\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\",\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"action\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\":\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"Seguimiento de propuesta\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\",\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"conditions\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\":\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"[\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"propuesta_enviada\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\",\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"sin_respuesta_48h\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"]\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\",\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"prompt\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\":\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"Hola {nombre}, espero que hayas tenido oportunidad de revisar nuestra propuesta para {empresa}. ¿Tienes alguna pregunta o necesitas aclarar algún punto? Estoy disponible para una llamada cuando te convenga.\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"}\\\\\\\\\\\\\\\"]\\\\\\\"}\\\",\\\"{\\\\\\\"id\\\\\\\":\\\\\\\"negotiation\\\\\\\",\\\\\\\"name\\\\\\\":\\\\\\\"Negociación\\\\\\\",\\\\\\\"color\\\\\\\":\\\\\\\"orange\\\\\\\",\\\\\\\"order\\\\\\\":\\\\\\\"4\\\\\\\",\\\\\\\"automations\\\\\\\":\\\\\\\"[\\\\\\\\\\\\\\\"{\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"id\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\":\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"4\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\",\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"type\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\":\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"assignment\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\",\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"action\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\":\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"Asignar a gerente comercial\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\",\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"conditions\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\":\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"[\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"valor_alto\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"]\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\",\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"prompt\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\":\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"}\\\\\\\\\\\\\\\"]\\\\\\\"}\\\",\\\"{\\\\\\\"id\\\\\\\":\\\\\\\"closed_won\\\\\\\",\\\\\\\"name\\\\\\\":\\\\\\\"Cerrado Ganado\\\\\\\",\\\\\\\"color\\\\\\\":\\\\\\\"green\\\\\\\",\\\\\\\"order\\\\\\\":\\\\\\\"5\\\\\\\",\\\\\\\"automations\\\\\\\":\\\\\\\"[\\\\\\\\\\\\\\\"{\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"id\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\":\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"5\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\",\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"type\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\":\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"ai_message\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\",\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"action\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\":\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"Mensaje de bienvenida cliente\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\",\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"conditions\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\":\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"[\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"Hello World\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"]\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\",\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"prompt\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\":\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"¡Felicidades {nombre}! Bienvenido a la familia de {empresa_nuestra}. Tu gerente de cuenta {account_manager} se pondrá en contacto contigo en las próximas 24 horas para iniciar el proceso de onboarding.\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"}\\\\\\\\\\\\\\\"]\\\\\\\"}\\\",\\\"{\\\\\\\"id\\\\\\\":\\\\\\\"closed_lost\\\\\\\",\\\\\\\"name\\\\\\\":\\\\\\\"Cerrado Perdido\\\\\\\",\\\\\\\"color\\\\\\\":\\\\\\\"red\\\\\\\",\\\\\\\"order\\\\\\\":\\\\\\\"6\\\\\\\",\\\\\\\"automations\\\\\\\":\\\\\\\"[\\\\\\\\\\\\\\\"{\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"id\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\":\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"6\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\",\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"type\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\":\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"tag_add\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\",\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"action\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\":\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"Agregar etiqueta de razón de pérdida\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\",\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"conditions\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\":\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"[\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"motivo_perdida\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"]\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\",\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"prompt\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\":\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"}\\\\\\\\\\\\\\\"]\\\\\\\"}\\\"]\"}')),
    PipelineStruct.fromSerializableMap(jsonDecode(
        '{\"id\":\"support\",\"name\":\"Pipeline de Soporte Técnico\",\"description\":\"Gestión de tickets y soporte al cliente\",\"color\":\"green\",\"phases\":\"[\\\"{\\\\\\\"id\\\\\\\":\\\\\\\"new_ticket\\\\\\\",\\\\\\\"name\\\\\\\":\\\\\\\"Ticket Nuevo\\\\\\\",\\\\\\\"color\\\\\\\":\\\\\\\"red\\\\\\\",\\\\\\\"order\\\\\\\":\\\\\\\"1\\\\\\\",\\\\\\\"automations\\\\\\\":\\\\\\\"[\\\\\\\\\\\\\\\"{\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"id\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\":\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"7\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\",\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"type\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\":\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"ai_message\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\",\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"action\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\":\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"Confirmación de ticket\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\",\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"conditions\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\":\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"[\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"Hello World\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"]\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\",\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"prompt\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\":\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"Hola {nombre}, hemos recibido tu solicitud de soporte #{ticket_id}. Nuestro equipo técnico la revisará y te responderemos en un máximo de {sla_tiempo}. Gracias por tu paciencia.\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"}\\\\\\\\\\\\\\\"]\\\\\\\"}\\\",\\\"{\\\\\\\"id\\\\\\\":\\\\\\\"assigned\\\\\\\",\\\\\\\"name\\\\\\\":\\\\\\\"Asignado\\\\\\\",\\\\\\\"color\\\\\\\":\\\\\\\"yellow\\\\\\\",\\\\\\\"order\\\\\\\":\\\\\\\"2\\\\\\\",\\\\\\\"automations\\\\\\\":\\\\\\\"[\\\\\\\\\\\\\\\"{\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"id\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\":\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"8\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\",\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"type\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\":\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"assignment\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\",\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"action\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\":\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"Asignar técnico especializado\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\",\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"conditions\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\":\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"[\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"tipo_problema\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"]\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\",\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"prompt\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\":\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"}\\\\\\\\\\\\\\\"]\\\\\\\"}\\\",\\\"{\\\\\\\"id\\\\\\\":\\\\\\\"in_progress\\\\\\\",\\\\\\\"name\\\\\\\":\\\\\\\"En Progreso\\\\\\\",\\\\\\\"color\\\\\\\":\\\\\\\"blue\\\\\\\",\\\\\\\"order\\\\\\\":\\\\\\\"3\\\\\\\",\\\\\\\"automations\\\\\\\":\\\\\\\"[\\\\\\\\\\\\\\\"{\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"id\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\":\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"9\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\",\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"type\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\":\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"ai_message\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\",\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"action\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\":\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"Actualización de progreso\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\",\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"conditions\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\":\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"[\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"Hello World\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"]\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\",\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"prompt\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\":\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"Hola {nombre}, tu ticket #{ticket_id} está siendo trabajado por {tecnico}. Te mantendremos informado del progreso. Si tienes información adicional que pueda ayudar, no dudes en compartirla.\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"}\\\\\\\\\\\\\\\"]\\\\\\\"}\\\",\\\"{\\\\\\\"id\\\\\\\":\\\\\\\"resolved\\\\\\\",\\\\\\\"name\\\\\\\":\\\\\\\"Resuelto\\\\\\\",\\\\\\\"color\\\\\\\":\\\\\\\"green\\\\\\\",\\\\\\\"order\\\\\\\":\\\\\\\"4\\\\\\\",\\\\\\\"automations\\\\\\\":\\\\\\\"[\\\\\\\\\\\\\\\"{\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"id\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\":\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"10\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\",\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"type\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\":\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"ai_message\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\",\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"action\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\":\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"Confirmación de resolución\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\",\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"conditions\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\":\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"[\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"Hello World\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"]\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\",\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"prompt\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\":\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"Hola {nombre}, nos complace informarte que tu ticket #{ticket_id} ha sido resuelto. La solución implementada fue: {solucion}. Por favor confirma si todo funciona correctamente. ¡Gracias por tu paciencia!\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"}\\\\\\\\\\\\\\\"]\\\\\\\"}\\\"]\"}')),
    PipelineStruct.fromSerializableMap(jsonDecode(
        '{\"id\":\"ecommerce\",\"name\":\"Pipeline E-commerce\",\"description\":\"Gestión de leads de tienda online\",\"color\":\"purple\",\"phases\":\"[\\\"{\\\\\\\"id\\\\\\\":\\\\\\\"visitor\\\\\\\",\\\\\\\"name\\\\\\\":\\\\\\\"Visitante Web\\\\\\\",\\\\\\\"color\\\\\\\":\\\\\\\"gray\\\\\\\",\\\\\\\"order\\\\\\\":\\\\\\\"1\\\\\\\",\\\\\\\"automations\\\\\\\":\\\\\\\"[\\\\\\\\\\\\\\\"{\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"id\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\":\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"11\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\",\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"type\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\":\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"ai_message\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\",\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"action\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\":\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"Mensaje de bienvenida tienda\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\",\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"conditions\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\":\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"[\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"Hello World\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"]\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\",\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"prompt\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\":\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"¡Hola! 👋 Bienvenido a {tienda}. Veo que estás navegando por {categoria}. ¿Hay algo específico que estés buscando? Estoy aquí para ayudarte a encontrar el producto perfecto.\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"}\\\\\\\\\\\\\\\"]\\\\\\\"}\\\",\\\"{\\\\\\\"id\\\\\\\":\\\\\\\"interested\\\\\\\",\\\\\\\"name\\\\\\\":\\\\\\\"Interesado\\\\\\\",\\\\\\\"color\\\\\\\":\\\\\\\"blue\\\\\\\",\\\\\\\"order\\\\\\\":\\\\\\\"2\\\\\\\",\\\\\\\"automations\\\\\\\":\\\\\\\"[\\\\\\\\\\\\\\\"{\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"id\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\":\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"12\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\",\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"type\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\":\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"ai_message\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\",\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"action\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\":\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"Oferta personalizada\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\",\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"conditions\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\":\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"[\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"Hello World\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"]\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\",\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"prompt\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\":\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"Hola {nombre}, veo que has mostrado interés en {producto}. Tengo una oferta especial para ti: {descuento}% de descuento si compras hoy. ¿Te interesa conocer más detalles?\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"}\\\\\\\\\\\\\\\"]\\\\\\\"}\\\",\\\"{\\\\\\\"id\\\\\\\":\\\\\\\"cart_abandoned\\\\\\\",\\\\\\\"name\\\\\\\":\\\\\\\"Carrito Abandonado\\\\\\\",\\\\\\\"color\\\\\\\":\\\\\\\"orange\\\\\\\",\\\\\\\"order\\\\\\\":\\\\\\\"3\\\\\\\",\\\\\\\"automations\\\\\\\":\\\\\\\"[\\\\\\\\\\\\\\\"{\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"id\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\":\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"13\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\",\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"type\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\":\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"ai_message\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\",\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"action\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\":\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"Recuperación de carrito\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\",\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"conditions\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\":\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"[\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"Hello World\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"]\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\",\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"prompt\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\":\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"Hola {nombre}, veo que dejaste algunos productos increíbles en tu carrito: {productos_carrito}. ¿Hubo algún problema? Puedo ayudarte a completar tu compra y aplicar un descuento especial del {descuento_recuperacion}%\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"}\\\\\\\\\\\\\\\"]\\\\\\\"}\\\",\\\"{\\\\\\\"id\\\\\\\":\\\\\\\"purchased\\\\\\\",\\\\\\\"name\\\\\\\":\\\\\\\"Compra Realizada\\\\\\\",\\\\\\\"color\\\\\\\":\\\\\\\"green\\\\\\\",\\\\\\\"order\\\\\\\":\\\\\\\"4\\\\\\\",\\\\\\\"automations\\\\\\\":\\\\\\\"[\\\\\\\\\\\\\\\"{\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"id\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\":\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"14\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\",\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"type\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\":\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"ai_message\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\",\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"action\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\":\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"Confirmación y upsell\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\",\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"conditions\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\":\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"[\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"Hello World\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"]\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\",\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"prompt\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\":\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"¡Gracias por tu compra {nombre}! Tu pedido #{pedido} está confirmado. Te llegará a {direccion} en {tiempo_entrega}. Por cierto, otros clientes que compraron {producto} también adquirieron {producto_relacionado}. ¿Te interesa?\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"}\\\\\\\\\\\\\\\"]\\\\\\\"}\\\"]\"}'))
  ];
  List<PipelineStruct> get pipelines => _pipelines;
  set pipelines(List<PipelineStruct> value) {
    _pipelines = value;
  }

  void addToPipelines(PipelineStruct value) {
    pipelines.add(value);
  }

  void removeFromPipelines(PipelineStruct value) {
    pipelines.remove(value);
  }

  void removeAtIndexFromPipelines(int index) {
    pipelines.removeAt(index);
  }

  void updatePipelinesAtIndex(
    int index,
    PipelineStruct Function(PipelineStruct) updateFn,
  ) {
    pipelines[index] = updateFn(_pipelines[index]);
  }

  void insertAtIndexInPipelines(int index, PipelineStruct value) {
    pipelines.insert(index, value);
  }

  List<LeadStruct> _leads = [
    LeadStruct.fromSerializableMap(jsonDecode(
        '{\"id\":\"1\",\"name\":\"María González\",\"email\":\"maria@techsolutions.com\",\"phone\":\"+34 666 777 888\",\"company\":\"Tech Solutions SL\",\"position\":\"CTO\",\"phaseId\":\"lead\",\"priority\":\"alta\",\"source\":\"WhatsApp\",\"value\":\"15000\",\"assignedTo\":\"Juan Perez\",\"tags\":\"[\\\"Enterprise\\\",\\\"Urgente\\\",\\\"SaaS\\\"]\",\"notes\":\"Cliente muy interesado en solución enterprise. Presupuesto confirmado de 15K. Necesita implementación antes de Q2.\",\"status\":\"active\",\"createdAt\":\"1755124731468\",\"lastActivity\":\"Mensaje recibido hace 2 min\",\"avatar\":\"\"}')),
    LeadStruct.fromSerializableMap(jsonDecode(
        '{\"id\":\"2\",\"name\":\"Carlos Ruiz\",\"email\":\"carlos@startupxyz.com\",\"phone\":\"+34 555 444 333\",\"company\":\"StartupXYZ\",\"position\":\"CEO\",\"phaseId\":\"qualified\",\"priority\":\"media\",\"source\":\"Web\",\"value\":\"8500\",\"assignedTo\":\"Ana López\",\"tags\":\"[\\\"Startup\\\",\\\"SaaS\\\",\\\"Escalable\\\"]\",\"notes\":\"Startup en crecimiento, necesita solución escalable. Interesado en plan anual con descuento.\",\"status\":\"active\",\"createdAt\":\"1755124857337\",\"lastActivity\":\"Llamada programada para mañana\",\"avatar\":\"\"}')),
    LeadStruct.fromSerializableMap(jsonDecode(
        '{\"id\":\"3\",\"name\":\"Laura Martín\",\"email\":\"laura@corporacionabc.com\",\"phone\":\"+34 777 888 999\",\"company\":\"Corporación ABC\",\"position\":\"Directora IT\",\"phaseId\":\"proposal\",\"priority\":\"alta\",\"source\":\"Referido\",\"value\":\"25000\",\"assignedTo\":\"Juan Pérez\",\"tags\":\"[\\\"Enterprise\\\",\\\"Migración\\\",\\\"Corporativo\\\"]\",\"notes\":\"Proyecto de migración completa de sistemas legacy. Decisión en junta directiva próxima semana.\",\"status\":\"active\",\"createdAt\":\"1755124966832\",\"lastActivity\":\"Propuesta enviada y revisada\",\"avatar\":\"\"}')),
    LeadStruct.fromSerializableMap(jsonDecode(
        '{\"id\":\"4\",\"name\":\"Pedro Sánchez\",\"email\":\"pedro@pymeinnovadora.com\",\"phone\":\"+34 333 222 111\",\"company\":\"PYME Innovadora\",\"position\":\"Gerente General\",\"phaseId\":\"negotiation\",\"priority\":\"alta\",\"source\":\"WhatsApp\",\"value\":\"1200\",\"assignedTo\":\"Ana López\",\"tags\":\"[\\\"PYME\\\",\\\"Descuento\\\",\\\"Precio\\\"]\",\"notes\":\"Negociando descuento por volumen. Muy interesado pero sensible al precio. Competencia activa.\",\"status\":\"active\",\"createdAt\":\"1755125080924\",\"lastActivity\":\"Negociando términos comerciales\",\"avatar\":\"\"}')),
    LeadStruct.fromSerializableMap(jsonDecode(
        '{\"id\":\"5\",\"name\":\"Ana Rodríguez\",\"email\":\"ana@exitocorp.com\",\"phone\":\"+34 888 999 000\",\"company\":\"Éxito Corp\",\"position\":\"VP Ventas\",\"phaseId\":\"closed_won\",\"priority\":\"alta\",\"source\":\"LinkedIn\",\"value\":\"18000\",\"assignedTo\":\"Juan Pérez\",\"tags\":\"[\\\"Ganado\\\",\\\"Onboarding\\\",\\\"Premium\\\"]\",\"notes\":\"Cliente ganado! Muy satisfecho con la propuesta. Inicio de implementación programado.\",\"status\":\"won\",\"createdAt\":\"1755125177582\",\"lastActivity\":\"Contrato firmado\",\"avatar\":\"\"}'))
  ];
  List<LeadStruct> get leads => _leads;
  set leads(List<LeadStruct> value) {
    _leads = value;
  }

  void addToLeads(LeadStruct value) {
    leads.add(value);
  }

  void removeFromLeads(LeadStruct value) {
    leads.remove(value);
  }

  void removeAtIndexFromLeads(int index) {
    leads.removeAt(index);
  }

  void updateLeadsAtIndex(
    int index,
    LeadStruct Function(LeadStruct) updateFn,
  ) {
    leads[index] = updateFn(_leads[index]);
  }

  void insertAtIndexInLeads(int index, LeadStruct value) {
    leads.insert(index, value);
  }

  String _selectedPipelineId = 'sales';
  String get selectedPipelineId => _selectedPipelineId;
  set selectedPipelineId(String value) {
    _selectedPipelineId = value;
  }

  String _viewType = 'kanban';
  String get viewType => _viewType;
  set viewType(String value) {
    _viewType = value;
  }

  String _searchTerm = '';
  String get searchTerm => _searchTerm;
  set searchTerm(String value) {
    _searchTerm = value;
  }

  String _jwtToken = '';
  String get jwtToken => _jwtToken;
  set jwtToken(String value) {
    _jwtToken = value;
    prefs.setString('ff_jwtToken', value);
  }
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}
