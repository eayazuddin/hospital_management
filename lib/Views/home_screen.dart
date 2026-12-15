import 'package:flutter/material.dart';
import '../controller/appointment_Controller.dart';
import 'patient_screen.dart';
import 'assistant_screen.dart';

class HomeScreen extends StatelessWidget {
  final DataRepository repo;
  const HomeScreen({super.key, required this.repo});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffFAFBF9),
      appBar: AppBar(
          title: Center(child: Text('Hospital Management',style: TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 24,
            color: Colors.black,
            letterSpacing: 0.6
          ),))),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  children: [
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        fixedSize: Size(155, 30),
                        alignment: Alignment.center,
                        backgroundColor: Color(0xff115E59),
                        elevation: 3,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)
                    )
                               ),
                      child: Text('Patient Portal',style: TextStyle(
                        color: Colors.white,
                      ),),
                      onPressed: () {
                        Navigator.push(context, MaterialPageRoute(
                          builder: (_) => PatientScreen(repo: repo),
                        ));
                      },
                    ),
                    SizedBox(width: 10),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          fixedSize: Size(155, 30),
                          alignment: Alignment.center,
                          backgroundColor: Color(0xff115E59),
                          elevation: 3,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10)
                          )
                      ),
                      child: Text('Assistant Portal',style: TextStyle(
                        color: Colors.white,
                      ),),
                      onPressed: () {
                        Navigator.push(context, MaterialPageRoute(
                          builder: (_) => AssistantScreen(repo: repo),
                        ));
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
