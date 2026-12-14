import 'package:ecommerce_fashion_store/const/app_color.dart';
import 'package:flutter/material.dart';

class BtnCus extends StatelessWidget {
  const BtnCus({super.key, required this.icon, this.isGlow = false});
  final IconData icon;
  final bool isGlow;
  @override

  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: Stack(
        children: [
          IconButton(
            onPressed: () {},
            icon: Icon(icon, color: mainColor),
            style: ButtonStyle(
              backgroundColor: WidgetStatePropertyAll(btnColor),
            ),
          ),
          if (!isGlow)
            Positioned(
              right: 2,
              top: 2,
              child: Icon(Icons.circle, color: mainColor, size: 12),
            ),
        ],
      ),
    );
  }
}
