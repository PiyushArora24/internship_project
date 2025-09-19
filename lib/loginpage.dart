import 'package:flutter/material.dart';
import 'package:internship_project/buttonfile.dart';
import 'package:internship_project/dashboard.dart';
import 'package:internship_project/forgetpage.dart';
import 'package:internship_project/registerpage.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
class login extends StatefulWidget {


  login({super.key});

  @override
  State<login> createState() => _loginState();
}

class _loginState extends State<login> {
  bool isPassVisible = true;

  TextEditingController mobileController = TextEditingController();

  TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: SafeArea(
        child: Padding(
          padding:  EdgeInsets.all(24),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              
              children: [
            
                Center(
                  child: Text("Login",
                    style: TextStyle(fontSize: 35,fontWeight: FontWeight.bold,),
                              ),
                ),
            
                SizedBox(height: 150,),
            
            
                //Mobile no.
                Text("Enter your mobile no."),
                SizedBox(height: 15),
                IntlPhoneField(
                  decoration: InputDecoration(
                    labelText: 'Mobile Number',
                    border: OutlineInputBorder(
                      borderSide: BorderSide(),
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  initialCountryCode: 'IN',
                  keyboardType: TextInputType.number,
                  onChanged: (phone) {
                    print(phone.completeNumber); // full number with +91
                    print(phone.number); // only number part
                  },
                  onCountryChanged: (country) {
                    print('Country changed to: ${country.name}');
                  },
                  validator: (value) {
                    if (value == null || value.number.length != 10) {
                      return 'Enter a valid 10-digit number';
                    }
                    return null;
                  },
                ),
            
                SizedBox(height: 15,),
                /// Password Input
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text("Enter your password"),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: passwordController,
                  obscureText: isPassVisible,
                  decoration: InputDecoration(
                    hintText: "********",
                    prefixIcon: Icon(Icons.lock),
                    suffixIcon: GestureDetector( onTap:() {
                      setState(() {
                        isPassVisible == true ? isPassVisible = false : isPassVisible = true;
                      });
                    },child: isPassVisible == true ? Icon(Icons.visibility) : Icon(Icons.visibility_off)),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
            
                SizedBox(height: 10,),
            
                GestureDetector( onTap: (){},
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(onPressed: () {
                      Navigator.push(context,
                          MaterialPageRoute(builder: (context) => forgetpassword())
                      );
                    }, child: Text("forget password ?",style: TextStyle(color: Colors.black87),),),
                  ),
                ),
            
                    CustomButton(text: 'Login',color: Colors.black, onPressed: () {
                      Navigator.push(context,
                        MaterialPageRoute(builder: (context) => DashboardScreen())
                    ); },),
                SizedBox(height: 35,),
            
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("Don't have an account? "),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(context,
                          MaterialPageRoute(builder: (context) => registerpage())
                        );
                      },
                      child: Text(
                        "Sign Up",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    )
                  ],
                ),
            
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Center(child: Text("or")),
                ),
                Center(
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(context,
                          MaterialPageRoute(builder: (context) => DashboardScreen())
                      );
                    },
                    child: Text(
                      "Continue as Guest",
                      style: TextStyle(
                        decoration: TextDecoration.underline
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),

    );
  }
}
