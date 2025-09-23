import 'dart:convert';
import 'dart:typed_data';
import '../schema/structs/index.dart';

import 'package:flutter/foundation.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'api_manager.dart';

export 'api_manager.dart' show ApiCallResponse;

const _kPrivateApiFunctionName = 'ffPrivateApiCall';

/// Start API CRM API Group Group Code

class APICRMAPIGroupGroup {
  static String getBaseUrl({
    String? token = '',
  }) =>
      'http://api-crm.fish-dorian.ts.net:8000';
  static Map<String, String> headers = {
    'Authorization': 'Bearer [token]',
    'Accept': 'application/json',
  };
  static GetWhatsAppChannelCall getWhatsAppChannelCall =
      GetWhatsAppChannelCall();
  static GetWhatsAppContactsCall getWhatsAppContactsCall =
      GetWhatsAppContactsCall();
  static GetWhatsAppMessagesCall getWhatsAppMessagesCall =
      GetWhatsAppMessagesCall();
  static GetWhatsappMessagesCall getWhatsappMessagesCall =
      GetWhatsappMessagesCall();
  static CheckDocumentationAccessCall checkDocumentationAccessCall =
      CheckDocumentationAccessCall();
  static GetSystemInfoCall getSystemInfoCall = GetSystemInfoCall();
  static GetWhatsAppChannelsCall getWhatsAppChannelsCall =
      GetWhatsAppChannelsCall();
  static GetWhatsAppsStatusChannelsCall getWhatsAppsStatusChannelsCall =
      GetWhatsAppsStatusChannelsCall();
  static GetWhasAppContactsCall getWhasAppContactsCall =
      GetWhasAppContactsCall();
  static GetWhatsAppContactStatusCall getWhatsAppContactStatusCall =
      GetWhatsAppContactStatusCall();
}

class GetWhatsAppChannelCall {
  Future<ApiCallResponse> call({
    String? token = '',
  }) async {
    final baseUrl = APICRMAPIGroupGroup.getBaseUrl(
      token: token,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'Get WhatsApp Channel',
      apiUrl: '${baseUrl}/whatsapp/channel/',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${token}',
        'Accept': 'application/json',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class GetWhatsAppContactsCall {
  Future<ApiCallResponse> call({
    String? token = '',
  }) async {
    final baseUrl = APICRMAPIGroupGroup.getBaseUrl(
      token: token,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'Get WhatsApp contacts',
      apiUrl: '${baseUrl}/whatsapp/contacts/',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${token}',
        'Accept': 'application/json',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class GetWhatsAppMessagesCall {
  Future<ApiCallResponse> call({
    String? token = '',
  }) async {
    final baseUrl = APICRMAPIGroupGroup.getBaseUrl(
      token: token,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'Get WhatsApp messages',
      apiUrl: '${baseUrl}/whatsapp/messages/',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${token}',
        'Accept': 'application/json',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class GetWhatsappMessagesCall {
  Future<ApiCallResponse> call({
    String? token = '',
  }) async {
    final baseUrl = APICRMAPIGroupGroup.getBaseUrl(
      token: token,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'Get Whatsapp messages',
      apiUrl: '${baseUrl}/whatsapp/providers/',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${token}',
        'Accept': 'application/json',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class CheckDocumentationAccessCall {
  Future<ApiCallResponse> call({
    String? token = '',
  }) async {
    final baseUrl = APICRMAPIGroupGroup.getBaseUrl(
      token: token,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'Check Documentation Access',
      apiUrl: '${baseUrl}/api/documentation-access-check/',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${token}',
        'Accept': 'application/json',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class GetSystemInfoCall {
  Future<ApiCallResponse> call({
    String? token = '',
  }) async {
    final baseUrl = APICRMAPIGroupGroup.getBaseUrl(
      token: token,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'Get System Info',
      apiUrl: '${baseUrl}/api/info/',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${token}',
        'Accept': 'application/json',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class GetWhatsAppChannelsCall {
  Future<ApiCallResponse> call({
    String? token = '',
  }) async {
    final baseUrl = APICRMAPIGroupGroup.getBaseUrl(
      token: token,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'Get WhatsApp Channels',
      apiUrl: '${baseUrl}/whatsapp/channels/',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${token}',
        'Accept': 'application/json',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class GetWhatsAppsStatusChannelsCall {
  Future<ApiCallResponse> call({
    String? token = '',
  }) async {
    final baseUrl = APICRMAPIGroupGroup.getBaseUrl(
      token: token,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'Get WhatsApps status channels',
      apiUrl: '${baseUrl}/whatsapp/channel-status/',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${token}',
        'Accept': 'application/json',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class GetWhasAppContactsCall {
  Future<ApiCallResponse> call({
    String? token = '',
  }) async {
    final baseUrl = APICRMAPIGroupGroup.getBaseUrl(
      token: token,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'Get WhasApp contacts',
      apiUrl: '${baseUrl}/whatsapp/contacts-model/',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${token}',
        'Accept': 'application/json',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class GetWhatsAppContactStatusCall {
  Future<ApiCallResponse> call({
    String? token = '',
  }) async {
    final baseUrl = APICRMAPIGroupGroup.getBaseUrl(
      token: token,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'Get WhatsApp contact status',
      apiUrl: '${baseUrl}/whatsapp/contact-status/',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${token}',
        'Accept': 'application/json',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

/// End API CRM API Group Group Code

class ApiPagingParams {
  int nextPageNumber = 0;
  int numItems = 0;
  dynamic lastResponse;

  ApiPagingParams({
    required this.nextPageNumber,
    required this.numItems,
    required this.lastResponse,
  });

  @override
  String toString() =>
      'PagingParams(nextPageNumber: $nextPageNumber, numItems: $numItems, lastResponse: $lastResponse,)';
}

String _toEncodable(dynamic item) {
  return item;
}

String _serializeList(List? list) {
  list ??= <String>[];
  try {
    return json.encode(list, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("List serialization failed. Returning empty list.");
    }
    return '[]';
  }
}

String _serializeJson(dynamic jsonVar, [bool isList = false]) {
  jsonVar ??= (isList ? [] : {});
  try {
    return json.encode(jsonVar, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("Json serialization failed. Returning empty json.");
    }
    return isList ? '[]' : '{}';
  }
}
