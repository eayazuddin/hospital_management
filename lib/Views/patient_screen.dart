import 'package:flutter/material.dart';
import 'package:hospital_management/widgets/custom_textfield.dart';
import '../controller/appointment_Controller.dart';
import '../models/patient.dart';

class PatientScreen extends StatefulWidget {
  final DataRepository repo;

  const PatientScreen({super.key, required this.repo});

  @override
  _PatientScreenState createState() => _PatientScreenState();
}

class _PatientScreenState extends State<PatientScreen> {
  final TextEditingController idController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController ageController = TextEditingController();

  String result = '';
  String bookedResult = '';

  void registerOrUpdate() {
    final id = idController.text.trim();
    final name = nameController.text.trim();
    final age = int.tryParse(ageController.text.trim()) ?? 0;

    if (id.isEmpty || name.isEmpty || age <= 0) {
      setState(() {
        result = 'Invalid data!';
      });
      return;
    }

    widget.repo.savePatient(Patient(id: id, name: name, age: age));
    setState(() {
      result = 'Registered/Updated!';
    });
  }

  void loadSlots() {
    final slots = widget.repo.getAvailableSlots();

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white, // Modal sheet background color
      elevation: 8, // Add shadow/elevation to modal
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(20), // Rounded top corners
        ),
      ),
      builder: (_) {
        return Padding(
          padding: const EdgeInsets.all(16.0), // Add padding around content
          child: ListView(
            children: slots.map((s) {
              return Card(
                margin: const EdgeInsets.symmetric(vertical: 8),
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  title: Text(
                    '${s.doctor} at ${s.time}',
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  trailing: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12), // Rounded button
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      elevation: 3,
                    ),
                    child: const Text('Book'),
                    onPressed: () {
                      try {
                        final appt = widget.repo.bookAppointment(
                          idController.text.trim(),
                          s.doctor,
                          s.time,
                        );
                        setState(() {
                          bookedResult = 'Appointment Confirmed: ID ${appt?.id}';
                        });
                        Navigator.pop(context);
                      } catch (e) {
                        setState(() {
                          bookedResult = 'Error: ${e.toString()}';
                        });
                      }
                    },
                  ),
                ),
              );
            }).toList(),
          ),
        );
      },
    );
  }


  // void loadSlots() {
  //   final slots = widget.repo.getAvailableSlots();
  //   showModalBottomSheet(
  //     context: context,
  //     builder: (_) {
  //       return ListView(
  //         children: slots.map((s) {
  //           return ListTile(
  //             title: Text('${s.doctor} at ${s.time}'),
  //             trailing: ElevatedButton(
  //               child: Text('Book'),
  //               onPressed: () {
  //                 try {
  //                   final appt = widget.repo.bookAppointment(
  //                     idController.text.trim(),
  //                     s.doctor,
  //                     s.time,
  //                   );
  //                   setState(() {
  //                     bookedResult = 'Appointment Confirmed: ID ${appt?.id}';
  //                   });
  //                   Navigator.pop(context);
  //                 } catch (e) {
  //                   setState(() {
  //                     bookedResult = 'Error: ${e.toString()}';
  //                   });
  //                 }
  //               },
  //             ),
  //           );
  //         }).toList(),
  //       );
  //     },
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffFAFBF9),
      appBar: AppBar(
          title: Text(
        'Patient Portal',
        style: TextStyle(
          fontSize: 20,
        ),
      )),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            SizedBox(
              height: 130,
            ),
            Text('Register / Update:',
                style: TextStyle(fontWeight: FontWeight.w500, fontSize: 18)),
            SizedBox(
              height: 10,
            ),
            CustomTextField(
              textEditingController: idController,
              hintText: "Patient ID",
              fillColor: Color(0xffE6F4F1),
              fieldBorderColor: Colors.white,
              focusBorderColor: Colors.white,
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 10),
            CustomTextField(
              textEditingController: nameController,
              hintText: "Name",
              fillColor: Color(0xffE6F4F1),
              fieldBorderColor: Colors.white,
              focusBorderColor: Colors.white,
              keyboardType: TextInputType.text,
            ),
            SizedBox(height: 10),
            CustomTextField(
              textEditingController: ageController,
              hintText: "Age",
              fillColor: Color(0xffE6F4F1),
              fieldBorderColor: Colors.white,
              focusBorderColor: Colors.white,
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              height: 40,
              child: ElevatedButton(
                onPressed: registerOrUpdate,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xff115E59),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text(
                  'Submit',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
            SizedBox(
              height: 15,
            ),
            Text(result, style: TextStyle(color: Colors.green)),
            Divider(),
            SizedBox(
              height: 10,
            ),
            SizedBox(
              width: double.infinity,
              height: 40,
              child: ElevatedButton(
                onPressed: loadSlots,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xff115E59),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text(
                  'View Available Slots & Book',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
            Text(bookedResult, style: TextStyle(color: Colors.blue)),
          ],
        ),
      ),
    );
  }
}
