import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import '../models/portfolio_model.dart';

class PortfolioService {
  static const String _assetPath = 'assets/data/portfolio.json';

  /// Load and parse portfolio data from JSON asset file.
  /// Returns a [Portfolio] object or throws an exception.
  static Future<Portfolio> loadPortfolio() async {
    final jsonString = await rootBundle.loadString(_assetPath);
    final Map<String, dynamic> jsonMap =
        json.decode(jsonString) as Map<String, dynamic>;
    return Portfolio.fromJson(jsonMap);
  }
}
