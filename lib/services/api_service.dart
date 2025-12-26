import 'dart:convert';
import 'package:flutter/services.dart';

class ApiService {
  Future<List<dynamic>> getSeries() async {
    final String response = await rootBundle.loadString('assets/series.json');
    final data = await json.decode(response);
    return data['series'];
  }
}
