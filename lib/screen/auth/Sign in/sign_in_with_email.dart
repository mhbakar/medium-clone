import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hostel/screen/home/feedScreen.dart';

class SignInWithEmail extends StatelessWidget {
  const SignInWithEmail({super.key});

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
              'Sign in  with email.',
              style: GoogleFonts.ptSerif(
                  fontSize: 30, color: Colors.grey.shade400),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Your email',
                  style: TextStyle(fontSize: 10, color: Colors.grey[390]),
                ),
                SizedBox(
                  height: 30,
                  child: TextFormField(
                    style: TextStyle(height: 0.02),
                    decoration: InputDecoration(
                        contentPadding:
                            EdgeInsets.symmetric(horizontal: 10, vertical: 10),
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
                        hintStyle: TextStyle(fontSize: 12, color: Colors.grey)),
                  ),
                ),
              ],
            ),
            SizedBox(
              height: 20,
            ),
            ElevatedButton(
                style: ButtonStyle(
                  backgroundColor: WidgetStateProperty.all<Color>(Colors.green),
                ),
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => FeedScreen(),
                    ),
                  );
                },
                child: Center(
                    child: Text(
                  'Continue',
                  style: TextStyle(color: Colors.white),
                )))
            // Container(
            //   height: 35,
            //   width: 300,
            //   decoration: BoxDecoration(color: CupertinoColors.activeGreen),
            // )
          ],
        ),
      )),
    );
  }
}
