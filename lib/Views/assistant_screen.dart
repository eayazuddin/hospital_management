import 'package:flutter/material.dart';
import '../controller/appointment_Controller.dart';
import '../gen/assets.gen.dart';

class AssistantScreen extends StatefulWidget {
  final DataRepository repo;

  const AssistantScreen({super.key, required this.repo});

  @override
  _AssistantScreenState createState() => _AssistantScreenState();
}

class _AssistantScreenState extends State<AssistantScreen> {
  @override
  Widget build(BuildContext context) {
    final appointments = widget.repo.getAllAppointments();

    return Scaffold(
      // backgroundColor: Color(0xffFAFBF9),
      appBar: AppBar(
          title: Text(
        'Assistant Portal',
        style: TextStyle(fontSize: 20),
      )),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        child: Column(
          children: [
            SizedBox(
              height: 400,
              child: ListView.builder(
                itemCount: appointments.length,
                itemBuilder: (context, index) {
                  final appt = appointments[index];
                  return Container(
                      height: 130,
                      width: double.infinity,
                      margin: EdgeInsets.only(bottom: 10),
                      decoration: BoxDecoration(
                          image: DecorationImage(
                              fit: BoxFit.cover,
                              image: AssetImage(Assets.images.back.path)),
                          borderRadius: BorderRadius.circular(12),
                          color: Colors.blue),
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Row(
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('Patient: ${appt.patientId}'),
                                    Text('Doctor: ${appt.doctor} at ${appt.time}'),
                                    Text('Status: ${appt.status}'),
                                    Text("Patient Name: ${appt.patientName}"),
                                    Text("Patient Age: ${appt.patientAge}")
                                  ],
                                ),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      if (appt.status != 'Cancelled')
                                        ElevatedButton(
                                          onPressed: () {
                                            setState(() {
                                              widget.repo.cancelAppointment(appt.id);
                                            });
                                          },
                                          style: ElevatedButton.styleFrom(
                                              fixedSize: Size(100, 30),
                                              alignment: Alignment.center,
                                              backgroundColor: Color(0xff115E59).withAlpha(130), // 100/255 opacity
                                              elevation: 3,
                                              shape: RoundedRectangleBorder(
                                                  borderRadius: BorderRadius.circular(10)
                                              )

                                            // optional
                                          ),
                                          child: const Text('Cancel',style: TextStyle(
                                            color: Colors.white
                                          ),),
                                        ),
                                    ],
                                  ),
                                )
                              ],
                            )


                          ],
                        ),
                      ));
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
