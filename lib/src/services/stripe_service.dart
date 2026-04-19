import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_stripe/flutter_stripe.dart';

final stripeServiceProvider = Provider((ref) => StripeService());

class StripeService {
  static const String _serverUrl = "http://192.168.100.13:3000";
  static const String _merchantName = "Tosiq";
  static const String _currency = "usd";
  final Dio _dio = Dio();

  Future<void> makePayment({
    required int amount,
    String currency = _currency,
    String merchantName = _merchantName,
  }) async {
    try {
      String clientSecret = await _createPaymentIntent(amount, currency);
      await _initPaymentSheet(clientSecret, merchantName);
      await _processPayment();
    } catch (e) {
      rethrow;
    }
  }

  Future<String> _createPaymentIntent(int amount, String currency) async {
    final response = await _dio.post(
      "$_serverUrl/create-payment-intent",
      options: Options(headers: {"Content-Type": "application/json"}),
      data: {"amount": amount, "currency": currency},
    );

    if (response.statusCode == 200) {
      return response.data["clientSecret"];
    } else {
      throw Exception("Failed to create payment intent");
    }
  }

  Future<void> _initPaymentSheet(
    String clientSecret,
    String merchantName,
  ) async {
    await Stripe.instance.initPaymentSheet(
      paymentSheetParameters: SetupPaymentSheetParameters(
        paymentIntentClientSecret: clientSecret,
        merchantDisplayName: merchantName,
      ),
    );
  }

  Future<void> _processPayment() async {
    await Stripe.instance.presentPaymentSheet();
  }
}
