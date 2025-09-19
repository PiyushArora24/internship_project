import 'package:flutter/material.dart';

class forgetpassword extends StatelessWidget {
  const forgetpassword({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body:SafeArea(

        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Align(alignment:Alignment.topCenter,
                  child: Text("forgot",
                    style: TextStyle(fontSize: 35,
                        fontWeight: FontWeight.bold),
                  )),
              Image.asset('assets/images/img.png'),
              
              Align(alignment:Alignment.topCenter,),
            ],
          ),
        ),
        )
    );
  }
}
