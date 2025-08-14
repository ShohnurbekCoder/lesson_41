import 'package:flutter/material.dart';
import '../../../core/utils/colors.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignupPage> {
  TextEditingController confirmpasswordcontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();
  TextEditingController fullnamecontroller = TextEditingController();
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController birthdatecontroller = TextEditingController();
  TextEditingController phonecontroller = TextEditingController();

  bool isPasswordVisible = false;

  @override
  void dispose() {
    confirmpasswordcontroller.dispose();
    passwordcontroller.dispose();
    fullnamecontroller.dispose();
    emailcontroller.dispose();
    birthdatecontroller.dispose();
    phonecontroller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors().background,
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: AppColors().ochroqpink),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        backgroundColor: AppColors().background,
        centerTitle: true,
        title: Text(
          'Login',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: AppColors().ochroqpink,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 50),
                Text(
                  'Full name',
                  style: TextStyle(
                    fontSize: 15,
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w600,
                    color: AppColors().white,
                  ),
                ),
                SizedBox(height: 12),
                TextField(
                  controller: fullnamecontroller,
                  style: TextStyle(color: AppColors().white),
                  decoration: InputDecoration(
                    hintText: 'Full name',
                    hintStyle: TextStyle(
                      fontSize: 15,
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w600,
                      color: Colors.black26,
                    ),
                    filled: true,
                    fillColor: AppColors().ochroqpink,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(18),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                SizedBox(height: 12),
                Text(
                  'Email',
                  style: TextStyle(
                    fontSize: 15,
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w600,
                    color: AppColors().white,
                  ),
                ),
                SizedBox(height: 12),
                TextField(
                  controller: emailcontroller,
                  style: TextStyle(color: AppColors().white),
                  decoration: InputDecoration(
                    hintText: 'example@example.com',
                    hintStyle: TextStyle(
                      fontSize: 15,
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w600,
                      color: Colors.black26,
                    ),
                    filled: true,
                    fillColor: AppColors().ochroqpink,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(18),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                SizedBox(height: 12),
                Text(
                  'Birth date',
                  style: TextStyle(
                    fontSize: 15,
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w600,
                    color: AppColors().white,
                  ),
                ),
                SizedBox(height: 12),
                TextField(
                  controller: birthdatecontroller,
                  style: TextStyle(color: AppColors().white),
                  keyboardType: TextInputType.datetime,
                  decoration: InputDecoration(
                    hintText: 'dd/mm/yyyy',
                    hintStyle: TextStyle(
                      fontSize: 15,
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w600,
                      color: Colors.black26,
                    ),
                    filled: true,
                    fillColor: AppColors().ochroqpink,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(18),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                SizedBox(height: 12),
                Text(
                  'Phone number',
                  style: TextStyle(
                    fontSize: 15,
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w600,
                    color: AppColors().white,
                  ),
                ),
                SizedBox(height: 12),
                TextField(
                  controller: phonecontroller,
                  style: TextStyle(color: AppColors().white),
                  keyboardType: TextInputType.phone,
                  decoration: InputDecoration(
                    hintText: 'phone number',
                    hintStyle: TextStyle(
                      fontSize: 15,
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w600,
                      color: Colors.black26,
                    ),
                    filled: true,
                    fillColor: AppColors().ochroqpink,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(18),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                SizedBox(height: 12),
                Text(
                  'Password',
                  style: TextStyle(
                    fontSize: 15,
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w600,
                    color: AppColors().white,
                  ),
                ),
                SizedBox(height: 12),
                TextField(
                  controller: passwordcontroller,
                  obscureText: !isPasswordVisible,
                  style: TextStyle(color: AppColors().white),
                  decoration: InputDecoration(
                    hintText: 'password',
                    hintStyle: TextStyle(
                      fontSize: 15,
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w600,
                      color: Colors.black26,
                    ),
                    filled: true,
                    fillColor: AppColors().ochroqpink,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(18),
                      borderSide: BorderSide.none,
                    ),
                    suffixIcon: IconButton(
                      onPressed: () {
                        setState(() {
                          isPasswordVisible = !isPasswordVisible;
                        });
                      },
                      icon: Icon(
                        isPasswordVisible
                            ? Icons.visibility
                            : Icons.visibility_off,
                        color: AppColors().white,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 12),
                Text(
                  'Confirm Password',
                  style: TextStyle(
                    fontSize: 15,
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w600,
                    color: AppColors().white,
                  ),
                ),
                SizedBox(height: 12),
                TextField(
                  controller: confirmpasswordcontroller,
                  obscureText: !isPasswordVisible,
                  style: TextStyle(color: AppColors().white),
                  decoration: InputDecoration(
                    hintText: 'confirm password',
                    hintStyle: TextStyle(
                      fontSize: 15,
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w600,
                      color: Colors.black26,
                    ),
                    filled: true,
                    fillColor: AppColors().ochroqpink,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(18),
                      borderSide: BorderSide.none,
                    ),
                    suffixIcon: IconButton(
                      onPressed: () {
                        setState(() {
                          isPasswordVisible = !isPasswordVisible;
                        });
                      },
                      icon: Icon(
                        isPasswordVisible
                            ? Icons.visibility
                            : Icons.visibility_off,
                        color: AppColors().white,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 70),
                Center(
                  child: Column(
                    children: [
                      SizedBox(height: 20),
                      TextButton(
                        onPressed: () {},
                        style: TextButton.styleFrom(
                          backgroundColor: AppColors().redpink,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          padding: EdgeInsets.symmetric(
                            horizontal: 41,
                            vertical: 10,
                          ),
                        ),
                        child: Text(
                          'Sign Up',
                          style: TextStyle(
                            fontSize: 20,
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w700,
                            color: AppColors().pink,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
