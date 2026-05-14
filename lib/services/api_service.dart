import 'dart:convert';
import 'package:http/http.dart' as http;
import '../constants/app_constants.dart';
import '../models/product.dart';

class ApiService {
  ApiService({http.Client? client}) : _client = client ?? http.Client();
  final http.Client _client;

  Future<List<Product>> fetchProducts({String? category, String? query}) async {
    final uri = Uri.parse('${AppConstants.apiBaseUrl}/products').replace(queryParameters: {
      if (category != null) 'category': category,
      if (query != null) 'q': query,
    });
    final response = await _client.get(uri);
    if (response.statusCode >= 400) {
      throw Exception('Unable to load products: ${response.statusCode}');
    }
    final body = jsonDecode(response.body) as Map<String, dynamic>;
    return (body['data'] as List).map((item) => Product.fromJson(item as Map<String, dynamic>)).toList();
  }

  Future<List<Product>> recommendations(String userId) async {
    final response = await _client.get(Uri.parse('${AppConstants.apiBaseUrl}/ai/recommendations/$userId'));
    if (response.statusCode >= 400) throw Exception('Unable to load AI recommendations');
    final body = jsonDecode(response.body) as Map<String, dynamic>;
    return (body['data'] as List).map((item) => Product.fromJson(item as Map<String, dynamic>)).toList();
  }

  Future<String> chat(String message) async {
    final response = await _client.post(
      Uri.parse('${AppConstants.apiBaseUrl}/ai/chat'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'message': message}),
    );
    if (response.statusCode >= 400) throw Exception('Chat assistant unavailable');
    return (jsonDecode(response.body) as Map<String, dynamic>)['reply'] as String;
  }
}
