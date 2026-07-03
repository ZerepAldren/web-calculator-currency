import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/currency_model.dart';

class CurrencyScreen extends StatefulWidget {
  const CurrencyScreen({super.key});

  @override
  State<CurrencyScreen> createState() => _CurrencyScreenState();
}

class _CurrencyScreenState extends State<CurrencyScreen> {
  double? rate;
  String? errorMessage;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadRate();
  }

  Future<void> _loadRate() async {
    try {
      final api = ApiService();
      final result = await api.fetchRates();
      setState(() {
        // The model has stripped the prefix, so looking up 'PHP' works now!
        rate = result.rates['PHP'];
        isLoading = false;
      });
    } catch (e) {
      print('UI State Error caught: $e'); // Visual debug aid
      setState(() {
        errorMessage = e.toString();
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Currency Converter')),
      body: Center(
        child: isLoading
            ? const CircularProgressIndicator()
            : errorMessage != null
                ? Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Text(
                      errorMessage!,
                      style: const TextStyle(color: Colors.red, fontSize: 18),
                      textAlign: TextAlign.center,
                    ),
                  )
                : rate == null
                    ? const Text('No rate data available')
                    : Text(
                        '💵 1 USD = $rate PHP',
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.blueAccent,
                        ),
                      ),
      ),
    );
  }
}