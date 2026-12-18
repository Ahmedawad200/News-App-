import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:news_app/core/api/api_result.dart';

Future<ResultApi<T>> getApi<T>({
  required String url,
  required T Function(dynamic json) fromJson,
}) async {
  try {
    final response = await http.get(Uri.parse(url));

    if (response.statusCode >= 200 && response.statusCode < 300) {
      final json = jsonDecode(response.body);
      return Success(fromJson(json));
    } else {
      return Error('Error from server. try again.....');
    }
  } on SocketException {
    return Error('Error from internet. try again.....');
  } catch (e) {
    return Error('Error $e');
  }
}
