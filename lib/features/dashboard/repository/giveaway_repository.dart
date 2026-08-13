import 'dart:convert';
import 'dart:developer';

import 'package:claimit_app/features/dashboard/models/giveaway_model.dart';
import 'package:dio/dio.dart';
// import 'package:http/http.dart' as http;

class GiveawayAPI {
  int rescode = 500;

  static final Dio dio = Dio(
    BaseOptions(
      baseUrl: 'https://www.gamerpower.com/api',
      connectTimeout: Duration(seconds: 20),
      receiveTimeout: Duration(seconds: 20),
      headers: {'Content-Type': 'application/json'},
    ),
  );

  static Future<GiveawayModelHeader> getData() async {
    try {
      // final response = await http.get(
      //   Uri.parse('https://www.gamerpower.com/api/giveaways'),
      // );
      final response = await dio.get('/giveaways');

      log('Rescode -> ${response.statusCode}');

      if (response.statusCode == 200) {
        return GiveawayModelHeader.fromjson(
          jsonDecode(response.data),
          response.statusCode ?? 200,
        );
      } else {
        return GiveawayModelHeader.exception(
          jsonDecode(response.data),
          response.statusCode ?? 400,
        );
      }
    } on DioException catch (e) {
      log('GiveawayAPI DioException - ${e.message}');

      return GiveawayModelHeader.issue(
        // e.response?.data['message'] ?? '',
        e.message ?? '',
        e.response?.statusCode ?? 500,
      );
    } catch (e) {
      log('GiveawayAPI Catch - $e');
      return GiveawayModelHeader.issue(e.toString(), 500);
    }
  }
}
