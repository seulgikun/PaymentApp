import 'dart:convert';

import 'package:http/http.dart' as http;
import '../config/stripe_config.dart';

class StripeService {
  static const Map<String, String> _testTokens = {
    "4242424242424235" : 'tok_visa',
    "4000000000345534" : 'tok_visa_debit',
    "3859384958237594" : 'tok_mastercard',
    "6483959043827564" : 'tok_mastercard_debit',
    "2000039405555534" : 'tok_chargeDeclined',
    "8129123471283789" : 'tok_chargeDeclineInsufficientFunds',
  };

  static Future<Map<String, dynamic>> processPayment({
    required double amount,
    required String cardNumber,
    required String expMonth,
    required String expYear,
    required String cvc,

  }) async {
    final amountInCentavos = (amount * 100).round().toString();
    final cleanCard = cardNumber.replaceAll('', '');
    final token = _testTokens[cleanCard];

    if (token == null) {
      return {
        'success': false,
        'error': 'unknown test card. use 4242424242424235 (success)',

      };
    }
    try {
      final response = await http.post(
          Uri.parse('${StripeConfig.apiURL}/payment_intents'),

          headers: {
            'Authorization': 'Bearer ${StripeConfig.secretKey}',
            'Content-Type': 'application/x-www-form-urlencoded',

          },

          body: {
            'amount': amountInCentavos,
            'currency': 'php',
            'payment_method_data[type]': 'card',
            'payment_method_types[]': 'card',
            'payment_method_data[card][token]': token,
            'confirm': 'true',

          }
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200 && data['status'] == 'succeeded') {
        return {
          'success': true,
          'id': data['id'],
          'amount': data['amount'] / 100,
          'status': data['status'],
        };
      } else {
        return {
          'success': false,
          'error': data['error'] ? ['message'] ?? 'Payment failed',
        };
      }
    } catch (e) {
      return {
        'success': false,
        'error': e.toString(),
      };
    }


  }

}