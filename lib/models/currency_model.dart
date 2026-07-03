class CurrencyModel {
  final String base;
  final Map<String, double> rates;

  CurrencyModel({required this.base, required this.rates});

  factory CurrencyModel.fromJson(Map<String, dynamic> json) {
    // 1. Extract raw rates from 'quotes' or 'rates'
    final Map<String, dynamic> rawRates = json['rates'] ?? json['quotes'] ?? {};
    
    // 2. Extract base currency from 'base' or 'source' (defaults to 'USD')
    final String baseCurrency = json['base'] ?? json['source'] ?? 'USD';
    final Map<String, double> parsedRates = {};

    // 3. Normalize keys and safely convert types
    rawRates.forEach((key, value) {
      String normalizedKey = key;
      
      // If the key is 'USDPHP', strip the 'USD' prefix to leave just 'PHP'
      if (key.startsWith(baseCurrency) && key.length > baseCurrency.length) {
        normalizedKey = key.substring(baseCurrency.length);
      }
      
      // Safely convert whole integers or doubles into standard doubles
      if (value is num) {
        parsedRates[normalizedKey] = value.toDouble();
      }
    });

    return CurrencyModel(
      base: baseCurrency,
      rates: parsedRates,
    );
  }
}