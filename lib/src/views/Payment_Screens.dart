import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:payment_gateway/src/services/stripe_service.dart";

class PaymentScreens extends ConsumerWidget {
  const PaymentScreens({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stripeService = ref.read(stripeServiceProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("Payment")),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: ElevatedButton(
            onPressed: () async {
              await stripeService.makePayment(
                amount: 1000,
                currency: "usd",
                merchantName: "Tosiq",
              );
            },
            style: ElevatedButton.styleFrom(
              minimumSize: const Size(double.infinity, 50),
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
            ),
            child: const Text("Pay Now", style: TextStyle(fontSize: 18)),
          ),
        ),
      ),
    );
  }
}
