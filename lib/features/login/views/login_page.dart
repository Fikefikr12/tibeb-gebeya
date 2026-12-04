import 'package:ecommerce_frontend/core/l10n/l10n.dart';
import 'package:ecommerce_frontend/features/login/views/test_mode.dart';
import 'package:ecommerce_frontend/features/login/widget/login_form.dart';
import 'package:ecommerce_frontend/features/login/widget/login_form_divider.dart';
import 'package:ecommerce_frontend/features/login/widget/login_header.dart';
import 'package:ecommerce_frontend/features/login/widget/pdf_print_format.dart';
import 'package:ecommerce_frontend/features/login/widget/social_buttons.dart';
import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(top: 50.0, left: 20),
          child: Column(
            children: [
              LoginHeader(),
              LoginForm(),
              LoginFormDivider(dividerText: context.l10n.orSigninWith),
              SizedBox(height: 20),
              SocialButtons(),
              ElevatedButton(
                onPressed: () {
                  //  Navigator.push(context, MaterialPageRoute(builder: (context)=>TestMode()));
                },
                child: Text("test Mode"),
              ),
              ElevatedButton(
                onPressed: () {
                  Share.share("Hey, This message from fikade App");
                },
                child: Text("share Text"),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => PdfPrintFormat()),
                  );
                },
                child: Text("Pdf Print Package"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
