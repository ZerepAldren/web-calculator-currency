import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/currency_model.dart';

class ApiService {
  static const String _apiKey = 'fb60f95043f59f36a022d1a36995e50c';

  Future<CurrencyModel> fetchRates() async {
    // ⚠️ Changed to /live, added access_key, and removed the base parameter 
    final url = Uri.parse('https://api.exchangerate.host/live?access_key=$_apiKey&symbols=PHP');

    try {
      final response = await http.get(url);

      if (response.statusCode != 200) {
        throw Exception('Failed to load exchange rates');
      }

      final data = jsonDecode(response.body);
      
      // APILayer returns success: false if you hit an error or your 100-request limit
      if (data['success'] == false) {
        throw Exception(data['error']['info'] ?? 'API Error');
      }

      print('API Response: $data'); 

      return CurrencyModel.fromJson(data);
    } catch (e) {
      throw Exception('Error fetching data: $e');
    }
  }
}