import 'dart:convert';
import 'package:http/http.dart' as http;
class ApiClient {
static const String baseUrl = "http://localhost:5000/api";
static Future<http.Response> post(
String endpoint,
Map<String, dynamic> body,
String token,
) {
return http.post(
Uri.parse(baseUrl + endpoint),
headers: {
"Content-Type": "application/json",
"Authorization": "Bearer $token"
},
body: jsonEncode(body),
);
}
}