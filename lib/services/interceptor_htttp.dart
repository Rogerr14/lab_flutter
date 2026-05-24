import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:get/get.dart';
import 'package:lab_flutter/env/environment.dart';
import 'package:http/http.dart' as http;
import 'package:lab_flutter/services/modal_service.dart';

class InterceptorHtttp {
  String get _baseUrl => Environment().config?.apiBaseUrl ?? '';

  Future<Map<String, dynamic>?> request(
    String method,
    String endpoint,
    dynamic body, {
    Map<String, dynamic>? queryParameters,
    bool showLoading = true,
    Set<int> silentStatusCodes = const <int>{},
  }) async {


    String url = "$_baseUrl$endpoint?${Uri(queryParameters: queryParameters).query}";

    try {
      final headers = {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      };
      http.Response response;

      Uri uri = Uri.parse(url);

      int responseStatusCode = 0;
      switch (method) {
        case "POST":
          response = await http
              .post(
                uri,
                headers: headers,
                body: body != null ? jsonEncode(body) : null,
              )
              .timeout(const Duration(seconds: 30));
          break;
        case "GET":
          response = await http
              .get(uri, headers: headers)
              .timeout(const Duration(seconds: 30));
          break;
        default:
           response = await http
              .post(
                uri,
                headers: headers,
                body: body != null ? jsonEncode(body) : null,
              )
              .timeout(const Duration(seconds: 30));
          break;
      }
      dynamic decodedBody;
      if (response.body.isNotEmpty) {
        try {
          decodedBody = jsonDecode(response.body);
        } on FormatException {
          decodedBody = null;
        }
      }

      final responseBody = decodedBody is Map<String, dynamic>
          ? decodedBody
          : <String, dynamic>{};

      if (response.statusCode >= 200 && response.statusCode < 300) {
        if (decodedBody is! Map<String, dynamic>) {
          _showError('La respuesta del servidor no tiene un formato válido.');
          return null;
        }
        return responseBody as Map<String, dynamic>;
      }

      if (silentStatusCodes.contains(response.statusCode)) {
        return null;
      }

      _handleStatusCode(response.statusCode, responseBody);
      return null;
    } on TimeoutException {
      _showError('Tiempo de espera agotado.');
      return null;
    } on SocketException {
      _showError('Verifica tu conexión a internet.');
      return null;
    } catch (e) {
      _showError('Ocurrió un error inesperado.');
      return null;
    } finally {
      if (showLoading) {
        ModalService.hideLoading();
      }
    }
  }

void _handleStatusCode(
    int statusCode,
    Map<String, dynamic> responseBody,
  ) {
    final message = responseBody['message'] ??
        responseBody['mensaje'] ??
        'Ocurrió un error.';

    switch (statusCode) {
      case 400:
        _showError(message);
        break;

      case 401:
        _showError('Tu sesión ha caducado.');
        Get.offAllNamed('/login');
        break;

      case 403:
        _showError('No tienes permisos para realizar esta acción.');
        break;

      case 404:
        _showError('No se encontró el recurso solicitado.');
        break;

      case 500:
        _showError('Error interno del servidor.');
        break;

      default:
        _showError(message);
    }
  }
    void _showError(String message) {
    ModalService.showError(
      title: 'Error',
      message: message,
    );
  }
}
