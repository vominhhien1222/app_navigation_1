import 'package:flutter/material.dart';

// 🔹 ShippingAddressScreen: skeleton quản lý địa chỉ
//  - Back → về Home
class ShippingAddressScreen extends StatelessWidget {
  const ShippingAddressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Shipping Address"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pushReplacementNamed(context, "/home"); // về Home
          },
        ),
      ),
      body: const Center(child: Text("Shipping Address Screen (skeleton)")),
    );
  }
}
