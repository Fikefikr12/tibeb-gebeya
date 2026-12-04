import 'package:ecommerce_frontend/core/l10n/l10n.dart';
import 'package:flutter/material.dart';

class LoginHeader extends StatelessWidget {
  const LoginHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Image(
          height: 120,
          //width: 150,
          image: AssetImage("assets/logos/el.png"),
        ),
        Text(
          context.l10n.welcomeBack,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.black,
            fontSize: 24,
          ),
        ),
        Text(
          context.l10n.discoverlimitlesschoisesandunMatchedConvenience,
          style: TextStyle(color: Colors.black, fontSize: 16),
        ),
        SizedBox(height: 20),
      ],
    );
  }
}
