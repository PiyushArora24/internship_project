import 'package:flutter/material.dart';
import 'package:intl_phone_field/intl_phone_field.dart';

import 'buttonfile.dart';

class registerpage extends StatefulWidget {
   registerpage({super.key});

  @override
  State<registerpage> createState() => _registerpageState();
}

class _registerpageState extends State<registerpage> {
  bool isPassVisible = true;

  TextEditingController mobileController = TextEditingController();

  TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
            
              children: [
            
                Center(
                  child: Text("Register",
                    style: TextStyle(fontSize: 35,fontWeight: FontWeight.bold,),
                  ),
                ),
            
                SizedBox(height: 50,),
            
            
                //Mobile no.
                Container(margin: EdgeInsets.only(left:20,bottom: 10),
                    child: Text("Enter your mobile number")),
            
            
                Container(margin: EdgeInsets.only(left: 20,right: 20),
                  child: IntlPhoneField(
            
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
                ),
                SizedBox(height: 5,),
            
                Align(alignment: Alignment.topLeft,
                    child: Container(margin:EdgeInsets.only(left: 20,bottom: 10),
                        child: Text("Enter your email")
                    )),
            
                Container(margin: EdgeInsets.only(left: 20,right: 20),
                  child: TextField(
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12)
                      )
                    ),
                  ),
                ),
            
                SizedBox(height: 25,),
                /// Password Input
                Align(
                  alignment: Alignment.centerLeft,
                  child: Container(margin:EdgeInsets.only(left: 20,bottom: 10, ),
                      child: Text("Enter your password")),
                ),
            
                Container(
                  margin: EdgeInsets.only(left: 20,right: 20),
                  child: TextField(
                    controller: passwordController,
                    obscureText: isPassVisible,
                    decoration: InputDecoration(
                      hintText: "***********",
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
                ),
            
                SizedBox(height: 25,),
            
                Align(
                  alignment: Alignment.centerLeft,
                  child: Container(
                      margin:EdgeInsets.only(left: 20,bottom: 10,),
                      child: Text("Re-Enter your password")),
                ),
            
                Container(
                  margin: EdgeInsets.only(left: 20,right: 20,bottom: 10),
                  child: TextField(
                    controller: passwordController,
                    obscureText: isPassVisible,
                    decoration: InputDecoration(
                      hintText: "***********",
            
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
                ),
                SizedBox(height: 20,),
                Padding(
                  padding: const EdgeInsets.only(right: 20,left: 20),
                  child: CustomButton(text: 'Sign Up',color: Colors.black, onPressed: () {  },),
                ),
            
                SizedBox(height: 35,),
            
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("Don't have an account? "),
                    GestureDetector(
                      onTap: () {
            
                      },
                      child: Text(
                        "Sign in",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    )
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Center(child: Text("or")),
                )
            
              ],
            ),
          ),
        ),
      )
    );
  }
}
