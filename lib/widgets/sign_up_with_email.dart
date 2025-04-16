import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hostel/screen/homescreen.dart';

class SignUpWithEmail extends StatelessWidget {
  const SignUpWithEmail({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
          child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 40.0),
        child: Column(
          children: [
            Text(
              'Medium',
              style:
                  GoogleFonts.abrilFatface(fontSize: 20, color: Colors.white),
            ),
            SizedBox(
              height: 20,
            ),
            Text(
              'Sign up with email.',
              style: GoogleFonts.ptSerif(
                  fontSize: 30, color: Colors.grey.shade400),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 20, right: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Your full name',
                    style: TextStyle(fontSize: 10, color: Colors.grey.shade300),
                    // style: GoogleFonts.ptSerif(
                    //     fontSize: 10, color: Colors.grey.shade300),
                  ),
                  SizedBox(
                    height: 30,
                    child: TextField(
                      decoration: InputDecoration(
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 10,
                          ),
                          enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(5),
                              borderSide: BorderSide(color: Colors.black)),
                          filled: true,
                          fillColor: const Color.fromARGB(255, 31, 31, 31),
                          focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(5),
                              borderSide: BorderSide(color: Colors.white)),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(5),
                          ),
                          hintText: 'Jane Doe',
                          hintStyle:
                              TextStyle(fontSize: 12, color: Colors.grey)),
                    ),
                  ),
                  SizedBox(height: 30),
                  Text(
                    'Your email',
                    style: TextStyle(fontSize: 10, color: Colors.grey.shade300),
                  ),
                  SizedBox(
                    height: 30,
                    child: TextFormField(
                      style: TextStyle(height: 0.02),
                      decoration: InputDecoration(
                          contentPadding: EdgeInsets.symmetric(
                              horizontal: 10, vertical: 10),
                          enabledBorder: OutlineInputBorder(
                              // borderRadius: BorderRadius.circular(2),
                              borderSide: BorderSide(color: Colors.black)),
                          filled: true,
                          fillColor: const Color.fromARGB(255, 31, 31, 31),
                          focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(5),
                              borderSide: BorderSide(color: Colors.white)),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(5),
                          ),
                          hintText: 'janedoe@gmail.com',
                          hintStyle:
                              TextStyle(fontSize: 12, color: Colors.grey)),
                    ),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  ElevatedButton(
                      style: ButtonStyle(
                        backgroundColor: WidgetStateProperty.all<Color>(
                            const Color.fromARGB(255, 0, 130, 4)),
                      ),
                      onPressed: () {
                        Navigator.pushNamed(context, '/homescreen');
                      },
                      child: Center(
                          child: Text(
                        'Create account',
                        style: TextStyle(color: Colors.white),
                      ))),
                ],
              ),
            ),
            Expanded(
              child: Container(
                decoration: BoxDecoration(color: Colors.black),
              ),
            ),
            Text(
              'By signing up,you agree to our Terms of Service and ',
              style: TextStyle(fontSize: 10),
            ),
            Text(
              'acknowledge that our Privacy Policy. applies to you.',
              style: TextStyle(fontSize: 10),
            )
          ],
        ),
      )),
    );
  }
}
