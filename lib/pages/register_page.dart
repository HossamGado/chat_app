import 'package:chat_app/constants/constant.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../widgets/custom_button.dart';
import '../widgets/text_field_widget.dart';

class RegisterPage extends StatelessWidget {
  RegisterPage({super.key});

  static const String routeName = "registerPage";
  String? email;
  String? password;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPrimaryColor,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Spacer(flex: 2),
            Image.asset("assets/scholar.png"),
            Text(
              "Scholar Chat",
              style: GoogleFonts.pacifico(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 24,
              ),
            ),
            Spacer(flex: 2),
            Row(
              children: [
                Text(
                  "Register",
                  style: TextStyle(color: Colors.white, fontSize: 24),
                ),
              ],
            ),
            SizedBox(height: 20),
            CustomTextField(
              onChanged: (data) {
                email = data;
              },
              hintText: "Email",
            ),
            SizedBox(height: 15),
            CustomTextField(
              onChanged: (data) {
                password = data;
              },
              hintText: "Password",
            ),
            SizedBox(height: 20),
            CustomButton(
              onTap: () async {
                try {
                  UserCredential user = await FirebaseAuth.instance
                      .createUserWithEmailAndPassword(
                        email: email!,
                        password: password!,
                      );
                  print(user.user!.displayName);
                } on FirebaseException catch (e) {
                  if (e.code == "weak-password") {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("the password is too weak")),
                    );
                  } else if (e.code == "email-already-in-use") {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("email already exists")),
                    );
                  }
                } catch (e) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text(e.toString())));
                }
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("success")),
                );
              },
              textName: "Register",
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Already have an account",
                  style: TextStyle(color: Colors.white),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text(
                    "Login",
                    style: TextStyle(color: Color(0xffc7EdE6)),
                  ),
                ),
              ],
            ),
            Spacer(flex: 3),
          ],
        ),
      ),
    );
  }
}
