import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _kLocaleStorageKey = '__locale_key__';

class FFLocalizations {
  FFLocalizations(this.locale);

  final Locale locale;

  static FFLocalizations of(BuildContext context) =>
      Localizations.of<FFLocalizations>(context, FFLocalizations)!;

  static List<String> languages() => ['es', 'en'];

  static late SharedPreferences _prefs;
  static Future initialize() async =>
      _prefs = await SharedPreferences.getInstance();
  static Future storeLocale(String locale) =>
      _prefs.setString(_kLocaleStorageKey, locale);
  static Locale? getStoredLocale() {
    final locale = _prefs.getString(_kLocaleStorageKey);
    return locale != null && locale.isNotEmpty ? createLocale(locale) : null;
  }

  String get languageCode => locale.toString();
  String? get languageShortCode =>
      _languagesWithShortCode.contains(locale.toString())
          ? '${locale.toString()}_short'
          : null;
  int get languageIndex => languages().contains(languageCode)
      ? languages().indexOf(languageCode)
      : 0;

  String getText(String key) =>
      (kTranslationsMap[key] ?? {})[locale.toString()] ?? '';

  String getVariableText({
    String? esText = '',
    String? enText = '',
  }) =>
      [esText, enText][languageIndex] ?? '';

  static const Set<String> _languagesWithShortCode = {
    'ar',
    'az',
    'ca',
    'cs',
    'da',
    'de',
    'dv',
    'en',
    'es',
    'et',
    'fi',
    'fr',
    'gr',
    'he',
    'hi',
    'hu',
    'it',
    'km',
    'ku',
    'mn',
    'ms',
    'no',
    'pt',
    'ro',
    'ru',
    'rw',
    'sv',
    'th',
    'uk',
    'vi',
  };
}

/// Used if the locale is not supported by GlobalMaterialLocalizations.
class FallbackMaterialLocalizationDelegate
    extends LocalizationsDelegate<MaterialLocalizations> {
  const FallbackMaterialLocalizationDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<MaterialLocalizations> load(Locale locale) async =>
      SynchronousFuture<MaterialLocalizations>(
        const DefaultMaterialLocalizations(),
      );

  @override
  bool shouldReload(FallbackMaterialLocalizationDelegate old) => false;
}

/// Used if the locale is not supported by GlobalCupertinoLocalizations.
class FallbackCupertinoLocalizationDelegate
    extends LocalizationsDelegate<CupertinoLocalizations> {
  const FallbackCupertinoLocalizationDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<CupertinoLocalizations> load(Locale locale) =>
      SynchronousFuture<CupertinoLocalizations>(
        const DefaultCupertinoLocalizations(),
      );

  @override
  bool shouldReload(FallbackCupertinoLocalizationDelegate old) => false;
}

class FFLocalizationsDelegate extends LocalizationsDelegate<FFLocalizations> {
  const FFLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<FFLocalizations> load(Locale locale) =>
      SynchronousFuture<FFLocalizations>(FFLocalizations(locale));

  @override
  bool shouldReload(FFLocalizationsDelegate old) => false;
}

Locale createLocale(String language) => language.contains('_')
    ? Locale.fromSubtags(
        languageCode: language.split('_').first,
        scriptCode: language.split('_').last,
      )
    : Locale(language);

bool _isSupportedLocale(Locale locale) {
  final language = locale.toString();
  return FFLocalizations.languages().contains(
    language.endsWith('_')
        ? language.substring(0, language.length - 1)
        : language,
  );
}

final kTranslationsMap = <Map<String, Map<String, String>>>[
  // LoginPage
  {
    'zjxh9nc0': {
      'es': 'Inicia sesión en tu cuenta',
      'en': 'Log in to your account',
    },
    'bijowjli': {
      'es': 'Bienvenido de nuevo. Por favor ingresa tus credenciales.  ',
      'en': 'Welcome back. Please enter your administrator credentials.',
    },
    'xkdhc9fl': {
      'es': 'Email',
      'en': 'E-mail',
    },
    'l6hwdxjk': {
      'es': 'Email',
      'en': 'Enter your email',
    },
    'ns3l9s5y': {
      'es': 'Password',
      'en': 'Password',
    },
    'xi3ti6gu': {
      'es': '••••••••',
      'en': '••••••••',
    },
    'q724i1xd': {
      'es': 'El email es requerido',
      'en': '',
    },
    'cdn3oaor': {
      'es': 'Debes ingresar un email válido',
      'en': '',
    },
    '6nv7a6kp': {
      'es': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
    },
    'ktjd62qw': {
      'es': 'La contraseña es requerida',
      'en': '',
    },
    'wj8m6m7g': {
      'es': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
    },
    'feddrpcb': {
      'es': '¿Olvidaste tu contraseña?',
      'en': 'Forgot your password?',
    },
    'as0nau4z': {
      'es': 'Iniciar sesión',
      'en': 'Login',
    },
    's8fbry13': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // DashboardHome
  {
    'lec2nfx8': {
      'es': 'Dashboard',
      'en': 'Dashboard',
    },
    'bsve9tzs': {
      'es': 'Resumen de tu actividad y del equipo',
      'en': 'Summary of your activity and your team',
    },
    'yodmkh8q': {
      'es': '🌐 Seleccionar idioma',
      'en': '🌐 Select language',
    },
    '5nazloes': {
      'es': 'Bu..',
      'en': 'Bu..',
    },
    'u5rrhvjy': {
      'es': '🇪🇸 Español',
      'en': '🇪🇸 Spanish',
    },
    'zuesmriz': {
      'es': '🇬🇧 Inglés',
      'en': '🇬🇧 English',
    },
    'i92o0581': {
      'es': 'Filtros',
      'en': 'Filters',
    },
    'c4z90r4g': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // SettingsPreferencesPage
  {
    't95k8p0j': {
      'es': 'Configuración',
      'en': 'Configuration',
    },
    '6fn7xnp6': {
      'es': 'Personaliza tu experiencia y gestiona el sistema',
      'en': 'Personalize your experience and manage the system',
    },
    '4u7xlxme': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // Leads
  {
    'tb27dny4': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // Chats
  {
    '8m5qfej4': {
      'es': 'Chats',
      'en': 'Dashboard',
    },
    'mzaxxtz0': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // Profile
  {
    'csb5hwdd': {
      'es': 'Información Personal',
      'en': 'Personal Information',
    },
    'gu4u4wx5': {
      'es': 'Nombre completo',
      'en': 'Full name',
    },
    'v9ff0gmj': {
      'es': 'Ingresa tu nombre completo',
      'en': 'Enter your full name',
    },
    '9lpgd5nw': {
      'es': 'Email',
      'en': 'E-mail',
    },
    'd9youlzu': {
      'es': 'correo@ejemplo.com',
      'en': 'mail@example.com',
    },
    'b0jaqmuz': {
      'es': 'Teléfono',
      'en': 'Phone',
    },
    'tn5hcuwe': {
      'es': '+1 234 567 8900',
      'en': '+1 234 567 8900',
    },
    'p80wl8ck': {
      'es': 'Cargo',
      'en': 'Post',
    },
    '2y1d3lda': {
      'es': 'Tu posición o título',
      'en': 'Your position or title',
    },
    'o4ab4v9z': {
      'es': 'Ubicación',
      'en': 'Location',
    },
    'vg3q9fl3': {
      'es': 'Ciudad, País',
      'en': 'City, Country',
    },
    'k332f0vn': {
      'es': 'Biografía',
      'en': 'Biography',
    },
    'bvsu4u1h': {
      'es': 'Cuéntanos un poco sobre ti...',
      'en': 'Tell us a little about yourself...',
    },
    'urlc3g1u': {
      'es': 'Guardar cambios',
      'en': 'Save changes',
    },
  },
  // SettingsProfilePage
  {
    '3turmzex': {
      'es': 'Configuración',
      'en': 'Configuration',
    },
    'ni7m7326': {
      'es': 'Personaliza tu experiencia y gestiona el sistema',
      'en': 'Personalize your experience and manage the system',
    },
    'xj6u203e': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // SettingsNotificationPage
  {
    '3700rnb3': {
      'es': 'Configuración',
      'en': 'Configuration',
    },
    '2znacqc5': {
      'es': 'Personaliza tu experiencia y gestiona el sistema',
      'en': 'Personalize your experience and manage the system',
    },
    '80ywbgc2': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // SettingsDatabasePage
  {
    '2k5mj9yh': {
      'es': 'Configuración',
      'en': 'Configuration',
    },
    'r1wye3m3': {
      'es': 'Personaliza tu experiencia y gestiona el sistema',
      'en': 'Personalize your experience and manage the system',
    },
    'x2h85g6d': {
      'es': 'Home',
      'en': 'Home',
    },
  },
  // ContactsPage
  {
    's8sajhhr': {
      'es': 'Search contacts...',
      'en': '',
    },
    'rjchkg9u': {
      'es': 'AM',
      'en': '',
    },
    'bdv8tgur': {
      'es': 'Alice Martinez',
      'en': '',
    },
    'w0bdkx5a': {
      'es': '+1 (555) 123-4567',
      'en': '',
    },
    'ckzfxwlw': {
      'es': 'Hey! Are we still on for dinner tonight? I found this amazing...',
      'en': '',
    },
    '9cbqdq2f': {
      'es': '2:45 PM',
      'en': '',
    },
    'vcd169y5': {
      'es': '3',
      'en': '',
    },
    'tu8ec03p': {
      'es': 'BJ',
      'en': '',
    },
    'h6m2ifwg': {
      'es': 'Benjamin Johnson',
      'en': '',
    },
    'jr97uv7e': {
      'es': '+1 (555) 987-6543',
      'en': '',
    },
    'vvxmeavb': {
      'es': 'Thanks for the help with the project! Really appreciate it.',
      'en': '',
    },
    'zcxmrixw': {
      'es': '11:30 AM',
      'en': '',
    },
    '8o7gwwwb': {
      'es': 'CW',
      'en': '',
    },
    'nex8uxgl': {
      'es': 'Catherine Wilson',
      'en': '',
    },
    'svy4eczq': {
      'es': '+1 (555) 456-7890',
      'en': '',
    },
    '46jf035q': {
      'es': 'Can you send me the meeting notes from yesterday?',
      'en': '',
    },
    'u5lml7e8': {
      'es': 'Yesterday',
      'en': '',
    },
    'tibj5ctd': {
      'es': '1',
      'en': '',
    },
    'zq9pnx0v': {
      'es': 'DL',
      'en': '',
    },
    '8ofetjn4': {
      'es': 'David Lee',
      'en': '',
    },
    '6gchtb8d': {
      'es': '+1 (555) 321-0987',
      'en': '',
    },
    '3xcuh4l2': {
      'es': 'Perfect! See you at the coffee shop at 3 PM.',
      'en': '',
    },
    'u6izv6v0': {
      'es': 'Monday',
      'en': '',
    },
    'gzeujtcr': {
      'es': 'ES',
      'en': '',
    },
    'dbtkch5q': {
      'es': 'Emma Smith',
      'en': '',
    },
    's13u3zi8': {
      'es': '+1 (555) 654-3210',
      'en': '',
    },
    'y4r1gdm7': {
      'es': 'Happy birthday! Hope you have an amazing day!',
      'en': '',
    },
    'j8zs38sk': {
      'es': 'Sunday',
      'en': '',
    },
    'yyj9dajv': {
      'es': '5',
      'en': '',
    },
    'jrma1opm': {
      'es': 'MR',
      'en': '',
    },
    'oxgwucrb': {
      'es': 'Michael Rodriguez',
      'en': '',
    },
    '7mgjcfr0': {
      'es': '+1 (555) 789-0123',
      'en': '',
    },
    '8lor29c0': {
      'es': 'The game was incredible! Thanks for the tickets.',
      'en': '',
    },
    'k9k6gdt4': {
      'es': 'Friday',
      'en': '',
    },
    '3zfuznyl': {
      'es': 'Contacts',
      'en': '',
    },
  },
  // RecentActivityCard
  {
    'oeji0fuv': {
      'es': 'Actividad Reciente',
      'en': 'Recent Activity',
    },
    'bktp87pu': {
      'es': 'Ver Todo',
      'en': 'See All',
    },
  },
  // UserTasksGrid
  {
    's70nblgs': {
      'es': 'Tareas Rápidas',
      'en': 'Quick Tasks',
    },
  },
  // TaskCard
  {
    '7bgkif1k': {
      'es': 'HIGH',
      'en': 'HIGH',
    },
    '0niy30bm': {
      'es': 'Pendiente',
      'en': 'Earring',
    },
    'wvtl4vzd': {
      'es': 'Hoy 15:00',
      'en': 'Today 3:00 PM',
    },
  },
  // SalesFunnelChart
  {
    'pptkqcj0': {
      'es': 'Embudo de Ventas',
      'en': 'Sales Funnel',
    },
  },
  // FiltersPanel
  {
    '1qmncte0': {
      'es': 'Estado',
      'en': 'State',
    },
    '7ziap197': {
      'es': 'Todos',
      'en': 'All',
    },
    '2613v57x': {
      'es': 'Search...',
      'en': 'Search...',
    },
    '8o6p9e24': {
      'es': 'Activo',
      'en': 'Asset',
    },
    '1hmf2bow': {
      'es': 'Ganado',
      'en': 'Cattle',
    },
    'f2zfxumo': {
      'es': 'Perdido',
      'en': 'Lost',
    },
    'dwufjoww': {
      'es': 'Fuente',
      'en': 'Fountain',
    },
    'va0jef1v': {
      'es': 'Todos',
      'en': 'All',
    },
    'fpvbm947': {
      'es': 'Search...',
      'en': 'Search...',
    },
    'ikic1zcl': {
      'es': 'WhatsApp',
      'en': 'WhatsApp',
    },
    'jimf1gv5': {
      'es': 'QR Code',
      'en': 'QR Code',
    },
    '5jdzg9n9': {
      'es': 'Web Form',
      'en': 'Web Form',
    },
    'nfnkxdog': {
      'es': 'Email',
      'en': 'E-mail',
    },
    'oa5kvau5': {
      'es': 'Responsable',
      'en': 'Responsible',
    },
    '4qzofuyb': {
      'es': 'Todos',
      'en': 'All',
    },
    '6z15mp1k': {
      'es': 'Search...',
      'en': 'Search...',
    },
    'r0es426j': {
      'es': 'Juan Pérez',
      'en': 'Juan Pérez',
    },
    'x4w63y40': {
      'es': 'Ana Lopéz',
      'en': 'Ana López',
    },
    'hv0pvd7i': {
      'es': 'María García',
      'en': 'Maria Garcia',
    },
    'wxobx3g7': {
      'es': 'Período',
      'en': 'Period',
    },
    'hyfjbz2n': {
      'es': 'Todos',
      'en': 'All',
    },
    'xwxgj5wf': {
      'es': 'Search...',
      'en': 'Search...',
    },
    'pbrf3czi': {
      'es': 'Hoy',
      'en': 'Today',
    },
    '9kpepgxk': {
      'es': 'Semana',
      'en': 'Week',
    },
    'uaxpc5td': {
      'es': 'Mes',
      'en': 'Month',
    },
    'yv3tetz9': {
      'es': 'Personalizado',
      'en': 'Personalized',
    },
    'tfskz03w': {
      'es': 'Aplicar Filtros',
      'en': 'Apply Filters',
    },
  },
  // SettingsProfileForm
  {
    '9qfs5sgu': {
      'es': 'Información Personal',
      'en': 'Personal Information',
    },
    '7aaa638a': {
      'es': 'Foto de perfil',
      'en': 'Profile picture',
    },
    'idydoc3w': {
      'es': 'JPG, GIF o PNG. Máximo 1MB.',
      'en': 'JPG, GIF, or PNG. Maximum 1MB.',
    },
    'nwwbb4ql': {
      'es': 'Nombre completo',
      'en': 'Full name',
    },
    'kvzu33wb': {
      'es': 'Juan Pérez',
      'en': 'Juan Pérez',
    },
    'uygbwjqh': {
      'es': 'Email',
      'en': 'E-mail',
    },
    'xkjzvoks': {
      'es': 'juan.perez@email.com',
      'en': 'juan.perez@email.com',
    },
    'wi7c39s6': {
      'es': 'Teléfono',
      'en': 'Phone',
    },
    'pjhnn3vk': {
      'es': '+34 666 777 888',
      'en': '+34 666 777 888',
    },
    'tcl7slyf': {
      'es': 'Cargo',
      'en': 'Post',
    },
    'rctzdnb3': {
      'es': 'Gerente de Ventas',
      'en': 'Sales Manager',
    },
    'ttser6uw': {
      'es': 'Ubicación',
      'en': 'Location',
    },
    'kxii2jf6': {
      'es': 'Madrid, España',
      'en': 'Madrid, Spain',
    },
    'wjq0pv5j': {
      'es': 'Biografía',
      'en': 'Biography',
    },
    'ut8ljcj2': {
      'es':
          'Especialista en gestión de leads y conversiones con más de 5 años de experiencia.',
      'en':
          'Lead and conversion management specialist with over 5 years of experience.',
    },
    '5rj7rhld': {
      'es': 'Guardar cambios',
      'en': 'Save changes',
    },
  },
  // SettingsPreferences
  {
    'boompuzp': {
      'es': 'Preferencias de la Aplicación',
      'en': 'Application Preferences',
    },
    'p51g4it0': {
      'es': 'Idioma',
      'en': 'Language',
    },
    'psl4uxou': {
      'es': 'Español',
      'en': '',
    },
    'kd341cux': {
      'es': 'Inglés',
      'en': '',
    },
    'ggg8waia': {
      'es': 'Zona horaria',
      'en': 'Time zone',
    },
    'wtq0udl2': {
      'es': 'Madrid (GTM+1)',
      'en': '',
    },
    'ze2o7tqd': {
      'es': 'Londres (GTM+0)',
      'en': '',
    },
    'cgq7culv': {
      'es': 'Nueva York (GTM-5)',
      'en': '',
    },
    'w0bvlx3e': {
      'es': 'Tema',
      'en': 'Issue',
    },
    '6w5ni40w': {
      'es': 'Claro',
      'en': '',
    },
    '3wennxxj': {
      'es': 'Oscuro',
      'en': '',
    },
    '6apf0srm': {
      'es': 'Respuesta automática',
      'en': 'Automatic response',
    },
    'ges3k0sp': {
      'es': 'Enviar mensaje automático cuando no estés disponible',
      'en': 'Send automatic message when you are not available',
    },
    'gweh4vmh': {
      'es': 'Mostrar estado en línea',
      'en': 'Show online status',
    },
    'p0lzvvo9': {
      'es': 'Otros usuarios podrán ver cuando estés conectado',
      'en': 'Other users will be able to see when you are online',
    },
    '62s452ad': {
      'es': 'Guardar cambios',
      'en': 'Save changes',
    },
  },
  // Logo
  {
    'jg6eotrq': {
      'es': 'WhatsApp CRM',
      'en': 'WhatsApp CRM',
    },
    '0k7g4kyc': {
      'es': 'Gestión de Leads',
      'en': 'Lead Management',
    },
  },
  // LeadsHeader
  {
    'xmtiovp1': {
      'es': 'Leads',
      'en': '',
    },
    'gigswv1m': {
      'es': 'Gestiona tu pipeline de ventas',
      'en': '',
    },
    'tqa9lxga': {
      'es': '5 leads',
      'en': '',
    },
    'disb0j0y': {
      'es': '€78,500',
      'en': '',
    },
    'klp48fkm': {
      'es': '20.0%',
      'en': '',
    },
    'tvzbyauk': {
      'es': 'Pipeline de Ventas B2B',
      'en': '',
    },
    'z3xd4my6': {
      'es': 'Editar Pipeline',
      'en': '',
    },
    'ukq83lsp': {
      'es': 'Buscar leads…',
      'en': '',
    },
    'xqwopxsh': {
      'es': 'Kanban',
      'en': '',
    },
    't7la489q': {
      'es': 'Tabla',
      'en': '',
    },
  },
  // LeadHeader
  {
    '3ppt9uqm': {
      'es': 'Leads',
      'en': '',
    },
    'do1c5hq9': {
      'es': 'Gestiona tu pipeline de ventas',
      'en': '',
    },
    'lv5ms907': {
      'es': '5 leads',
      'en': '',
    },
    'tdhzgxzx': {
      'es': '€78,500',
      'en': '',
    },
    's4yk0tmp': {
      'es': '20.0%',
      'en': '',
    },
    'zdq312pa': {
      'es': 'Nuevo Lead',
      'en': '',
    },
    'rfzipntt': {
      'es': 'Select...',
      'en': '',
    },
    'evwvvyt0': {
      'es': 'Search...',
      'en': '',
    },
    '14yqf5g1': {
      'es': 'Option 1',
      'en': '',
    },
    'scb53usx': {
      'es': 'Option 2',
      'en': '',
    },
    'sz2tozs7': {
      'es': 'Option 3',
      'en': '',
    },
    'g0ab7fbu': {
      'es': 'Editar Pipeline',
      'en': '',
    },
    'u43mh2so': {
      'es': 'Buscar leads…',
      'en': '',
    },
  },
  // NewLeadDialog
  {
    'wp94qt29': {
      'es': 'Nuevo Lead',
      'en': '',
    },
    't4qnugpg': {
      'es': 'Nombre completo *',
      'en': '',
    },
    'kufx7r7d': {
      'es': 'Email',
      'en': 'E-mail',
    },
    'syo49lf9': {
      'es': 'Teléfono *',
      'en': '',
    },
    'we9ufaxf': {
      'es': 'Empresa',
      'en': '',
    },
    'q94yon8u': {
      'es': 'Cargo',
      'en': 'Post',
    },
    'd5yazml5': {
      'es': 'Valor estimado (€)',
      'en': '',
    },
    'vmt9cved': {
      'es': 'Prioridad',
      'en': '',
    },
    'e4f4huul': {
      'es': 'Baja',
      'en': '',
    },
    'tcy75vqk': {
      'es': 'Baja',
      'en': '',
    },
    '1h2t0wvi': {
      'es': 'Media',
      'en': '',
    },
    'idiiy1tu': {
      'es': 'Alta',
      'en': '',
    },
    'q879481c': {
      'es': 'Asignado a',
      'en': '',
    },
    '4f05t3u6': {
      'es': 'Seleccionar usuario',
      'en': '',
    },
    't8dm5t8y': {
      'es': 'Juan Pérez',
      'en': '',
    },
    'ub4nnaon': {
      'es': 'Ana López',
      'en': '',
    },
    'vqf1fv0a': {
      'es': 'Carlos Ruíz',
      'en': '',
    },
    't963d47b': {
      'es': 'Fase inicial',
      'en': '',
    },
    '864ohbqp': {
      'es': 'Lead Inicial',
      'en': '',
    },
    'uffeypo4': {
      'es': 'Lead Inicial',
      'en': '',
    },
    'qe6zdziu': {
      'es': 'Lead Inicial',
      'en': '',
    },
    'e687q4qz': {
      'es': 'Calificado',
      'en': '',
    },
    'keiep5n9': {
      'es': 'Propuesta Enviada',
      'en': '',
    },
    'ru768vlb': {
      'es': 'Negociación',
      'en': '',
    },
    '51rebvvl': {
      'es': 'Cerrado Ganado',
      'en': '',
    },
    'yodgn9v4': {
      'es': 'Cerrado Perdido',
      'en': '',
    },
    'ago26jcj': {
      'es': 'Origen',
      'en': '',
    },
    'ifpq90ud': {
      'es': 'WhatsApp',
      'en': '',
    },
    'ejzggzon': {
      'es': 'Origen',
      'en': '',
    },
    'kepkp4xf': {
      'es': 'WhatsApp',
      'en': '',
    },
    '3bh7b5vg': {
      'es': 'Página Web',
      'en': '',
    },
    'eho1gclg': {
      'es': 'Linkedin',
      'en': '',
    },
    '72o0iq2t': {
      'es': 'Referido',
      'en': '',
    },
    'ezlbh51i': {
      'es': 'Email',
      'en': 'E-mail',
    },
    'c8v35lq8': {
      'es': 'LLamada',
      'en': '',
    },
    'eefc8rwj': {
      'es': 'Etiquetas (separadas por comas)',
      'en': '',
    },
    'nisizqfv': {
      'es': 'Enterprise, Urgente, SaaS',
      'en': '',
    },
    'wfch5q1x': {
      'es': 'Notas',
      'en': '',
    },
    '325idzu7': {
      'es': 'Nombre completo es requerido',
      'en': '',
    },
    'k9y8hr5s': {
      'es': 'Nombre completo inválido',
      'en': '',
    },
    'mk45qkqd': {
      'es': 'Please choose an option from the dropdown',
      'en': '',
    },
    'em7e30rw': {
      'es': 'Ingrese un email válido',
      'en': '',
    },
    'gq82yvip': {
      'es': 'Ingrese un email válido',
      'en': '',
    },
    'ihabtnwf': {
      'es': 'Please choose an option from the dropdown',
      'en': '',
    },
    'rsct1jie': {
      'es': 'Field is required',
      'en': '',
    },
    '4uixbvrn': {
      'es': 'Please choose an option from the dropdown',
      'en': '',
    },
    '2z8iy8db': {
      'es': 'Field is required',
      'en': '',
    },
    'flran52m': {
      'es': 'Please choose an option from the dropdown',
      'en': '',
    },
    '54ksjsc6': {
      'es': 'Field is required',
      'en': '',
    },
    '6e5i0v7a': {
      'es': 'Please choose an option from the dropdown',
      'en': '',
    },
    'wcecghbs': {
      'es': 'Field is required',
      'en': '',
    },
    'ln013vlx': {
      'es': 'Please choose an option from the dropdown',
      'en': '',
    },
    'f6kjx89e': {
      'es': 'Enterprise, Urgente, SaaS is required',
      'en': '',
    },
    'ist8k8bc': {
      'es': 'Please choose an option from the dropdown',
      'en': '',
    },
    'id7w5u9m': {
      'es': 'Field is required',
      'en': '',
    },
    'w3gr3jmv': {
      'es': 'Please choose an option from the dropdown',
      'en': '',
    },
    '7nk1dryh': {
      'es': 'Cancelar',
      'en': '',
    },
    'ly6wobnb': {
      'es': 'Crear Lead',
      'en': '',
    },
  },
  // ViewToggle
  {
    'eha9i4rn': {
      'es': 'Kanban',
      'en': '',
    },
    'ci2tuecd': {
      'es': 'Tabla',
      'en': '',
    },
  },
  // LeadCard
  {
    'l49g11bh': {
      'es': 'JD',
      'en': '',
    },
    'f2g3lvor': {
      'es': 'Juan Pérez',
      'en': '',
    },
    '96o94die': {
      'es': 'Alta',
      'en': '',
    },
    'a39dc3gy': {
      'es': 'Empresa Tecnológica S.L.',
      'en': '',
    },
    '4p6lbw47': {
      'es': '€15,000',
      'en': '',
    },
    'tquc89b3': {
      'es': 'Prospecto',
      'en': '',
    },
    'h2soksjm': {
      'es': 'Tecnología',
      'en': '',
    },
    '9gy6hw6d': {
      'es': 'B2B',
      'en': '',
    },
    '5gc8gugq': {
      'es': 'Asignado a',
      'en': '',
    },
    't6ds75im': {
      'es': 'AM',
      'en': '',
    },
    'cpm29iu8': {
      'es': 'Ana Martín',
      'en': '',
    },
    '6r4aqq4c': {
      'es': 'Hace 2 días',
      'en': '',
    },
  },
  // PhaseColumn
  {
    'ielwhwjj': {
      'es': 'Prospecto Inicial',
      'en': '',
    },
    'mg46fmrf': {
      'es': '5',
      'en': '',
    },
  },
  // NotificationsSettingsCard
  {
    'he4yv7yd': {
      'es': 'Configuración de Notificaciones',
      'en': '',
    },
    'vza8murh': {
      'es': 'Elige qué notificaciones quieres recibir',
      'en': '',
    },
    'stnku8gi': {
      'es': 'Nuevo lead',
      'en': '',
    },
    'wjcqi6e8': {
      'es': 'Cuando se registre un nuevo lead',
      'en': '',
    },
    'xum38xbj': {
      'es': 'Nuevo mensaje',
      'en': '',
    },
    '2wlopbco': {
      'es': 'Cuando recibas un mensaje de WhatsApp',
      'en': '',
    },
    '9xic0gua': {
      'es': 'Cambio de estado',
      'en': '',
    },
    'gv1aig8f': {
      'es': 'Cuando un lead cambie de etapa',
      'en': '',
    },
    '6yw73xwe': {
      'es': 'Reporte diario',
      'en': '',
    },
    '943iwkkn': {
      'es': 'Resumen diario de actividad',
      'en': '',
    },
    'caehmhfl': {
      'es': 'Reporte semanal',
      'en': '',
    },
    'o51g0y2y': {
      'es': 'Resumen semanal de métricas',
      'en': '',
    },
    'uv6ogyrj': {
      'es': 'Guardar cambios',
      'en': 'Save changes',
    },
  },
  // ChatbotDatabaseManager
  {
    'fpjy24za': {
      'es': 'Base de Datos del Chatbot',
      'en': '',
    },
    '4hjny06r': {
      'es':
          'Gestiona las diferentes bases de datos que el bot utilizará para responder automáticamente',
      'en': '',
    },
    '22lo9k95': {
      'es': 'Productos/Servicios',
      'en': '',
    },
    'luvefsir': {
      'es': 'Onboarding',
      'en': '',
    },
    'dw2615ll': {
      'es': 'Soporte Técnico',
      'en': '',
    },
    'g5v190bk': {
      'es': 'Productos y Servicios',
      'en': '',
    },
    '5tgv0rbq': {
      'es': 'Base Cargada',
      'en': '',
    },
    'qskjoo78': {
      'es': 'Base cargada correctamente el 15/12/2024',
      'en': '',
    },
    'mqfkcq5b': {
      'es': 'Archivo',
      'en': '',
    },
    '70rmju7i': {
      'es': 'productos_servicios.csv',
      'en': '',
    },
    'r44zphcb': {
      'es': 'Registros',
      'en': '',
    },
    'jryeyz1b': {
      'es': '1,247',
      'en': '',
    },
    'yoiebnr7': {
      'es': 'Estado Bot',
      'en': '',
    },
    'rg4etqq5': {
      'es': 'Activo',
      'en': '',
    },
    '4wapr8nj': {
      'es': 'Tamaño',
      'en': '',
    },
    '1jaykc10': {
      'es': '2.4 MB',
      'en': '',
    },
    'y8z3ozkz': {
      'es': 'Ver Vista Previa',
      'en': '',
    },
    '9iq7auea': {
      'es': 'Refrescar Chatbot',
      'en': '',
    },
    'zla6f6kj': {
      'es': 'Cargar Nueva Base de Datos',
      'en': '',
    },
    '1gu02jkf': {
      'es': 'Descargar Plantilla CSV',
      'en': '',
    },
    't79yx3m3': {
      'es': 'Ver Estructura Esperada',
      'en': '',
    },
    'gjeb0t4y': {
      'es': 'Subir Archivo CSV o Excel',
      'en': '',
    },
    'ofs2rzzv': {
      'es':
          'Arrastra tu archivo aquí o haz clic para seleccionar — Formatos: .csv, .xlsx — Máximo: 10 MB',
      'en': '',
    },
    'laszssdg': {
      'es':
          'Importante: Para modificar tu base, sube nuevamente el archivo actualizado. Esta operación sobrescribirá los datos anteriores.',
      'en': '',
    },
    '9vy4g8fc': {
      'es': 'Subir y Reemplazar',
      'en': '',
    },
  },
  // Miscellaneous
  {
    'zptev18c': {
      'es': '',
      'en': '',
    },
    'oqs9t9tv': {
      'es': '',
      'en': '',
    },
    'pya4xmuf': {
      'es': '',
      'en': '',
    },
    '12vykj2q': {
      'es': '',
      'en': '',
    },
    'c4xatjfn': {
      'es': '',
      'en': '',
    },
    'pa8zsouw': {
      'es': '',
      'en': '',
    },
    'jg7vmar2': {
      'es': '',
      'en': '',
    },
    'hdzxrpq9': {
      'es': '',
      'en': '',
    },
    '14ni9lv6': {
      'es': '',
      'en': '',
    },
    '80oshh1n': {
      'es': '',
      'en': '',
    },
    '4i7e8c5w': {
      'es': '',
      'en': '',
    },
    'rn661y5q': {
      'es': '',
      'en': '',
    },
    'aafgu30r': {
      'es': '',
      'en': '',
    },
    'iyh70n9c': {
      'es': '',
      'en': '',
    },
    '09367tjc': {
      'es': '',
      'en': '',
    },
    '65odh9yu': {
      'es': '',
      'en': '',
    },
    'p5xqq0dl': {
      'es': '',
      'en': '',
    },
    'fbox7uia': {
      'es': '',
      'en': '',
    },
    'jmcpqe15': {
      'es': '',
      'en': '',
    },
    'rf2c3xul': {
      'es': '',
      'en': '',
    },
    'nxkc5ez8': {
      'es': '',
      'en': '',
    },
    'qylgnyfs': {
      'es': '',
      'en': '',
    },
    'a6e9syv5': {
      'es': '',
      'en': '',
    },
    'sf2uobc5': {
      'es': '',
      'en': '',
    },
    '3whqvxmy': {
      'es': '',
      'en': '',
    },
  },
].reduce((a, b) => a..addAll(b));
