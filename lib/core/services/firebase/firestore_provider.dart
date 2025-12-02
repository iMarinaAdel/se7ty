import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:se7ety/features/auth/data/models/doctor_model.dart';
import 'package:se7ety/features/auth/data/models/patient_model.dart';
import 'package:se7ety/features/auth/data/models/specializations.dart';

class FirestoreProvider {
  static var firestore = FirebaseFirestore.instance;
  static var patientsCollection = FirebaseFirestore.instance.collection(
    "patients",
  );
  static var doctorsCollection = FirebaseFirestore.instance.collection(
    "doctors",
  );

  static var specializationsCollection = FirebaseFirestore.instance.collection(
    "specializations",
  );

  static Future<void> setSpecializations() async {
    await specializationsCollection
        .doc("specializations")
        .set(Specializations.toJson());
  }

  static Future<void> getSpecializations() async {
    await specializationsCollection.doc("specializations").get().then((doc) {
      if (doc.exists) {
        Specializations.fromJson(doc.data()!);
      }
    });
  }

  static Future<void> addPatient(PatientModel patientModel) async {
    await patientsCollection.doc(patientModel.uid).set(patientModel.toJson());
  }

  static Future<void> updateDoctor(DoctorModel doctorModel) async {
    await doctorsCollection
        .doc(doctorModel.uid)
        .update(doctorModel.toUpdateData());
  }

  static Future<void> addDoctor(DoctorModel doctorModel) async {
    await doctorsCollection.doc(doctorModel.uid).set(doctorModel.toJson());
  }

  static Future<PatientModel?>? getPatient(String uid) async {
    var doc = await patientsCollection.doc(uid).get();
    if (doc.exists) {
      return PatientModel.fromJson(doc.data()!);
    } else {
      return null;
    }
  }

  static Future<PatientModel?>? getDoctor(String uid) async {
    var doc = await doctorsCollection.doc(uid).get();
    if (doc.exists) {
      return PatientModel.fromJson(doc.data()!);
    } else {
      return null;
    }
  }
}
