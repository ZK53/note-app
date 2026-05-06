import 'dart:convert';

import 'package:http/http.dart' as http;

class Crud {
  static Future<Map<String, dynamic>> getRequest(String url) async {
    try {
      var response = await http
          .get(Uri.parse(url))
          .timeout(Duration(seconds: 10));

      print("Get URL: $url");
      print("Get STATUS: ${response.statusCode}");
      print("Get BODY: ${response.body}");

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        return {
          "status": "failed",
          "message": "Server Error ${response.statusCode}",
        };
      }
    } catch (e) {
      print("Error $e");
      return {"status": "failed", "message": "Connection error"};
    }
  }

  static Future<Map<String, dynamic>> postRequest(String url, Map data) async {
    try {
      var response = await http
          .post(Uri.parse(url), body: data)
          .timeout(Duration(seconds: 10));

      print("POST URL: $url");
      print("POST DATA: $data");
      print("POST STATUS: ${response.statusCode}");
      print("POST BODY: ${response.body}");

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        return {
          "status": "failed",
          "message": "Server Error ${response.statusCode}",
        };
      }
    } catch (e) {
      print("Error $e");
      return {"status": "failed", "message": "Connection error"};
    }
  }
}
