import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:se7ety/core/services/firebase/firestore_provider.dart';
import 'package:se7ety/core/services/local/shared_pref.dart';
import 'package:se7ety/features/auth/data/models/doctor_model.dart';
import 'package:se7ety/features/auth/data/models/patient_model.dart';
import 'package:se7ety/features/auth/data/models/user_type_enum.dart';

class AuthRepo {
  
  static Future<Either<String, UserTypeEnum>> register({
    required String name,
    required String email,
    required String password,
    required UserTypeEnum userType,
  }) async {
    try {
      var userCredential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);
      // to add display name in firebase auth
      User user = userCredential.user!;
      user.updateDisplayName(name);
      SharedPref.setUserId(user.uid);
      // store userData in fireStore
      if (userType == UserTypeEnum.doctor) {
        user.updatePhotoURL("2");
        var doctorModel = DoctorModel(uid: user.uid, name: name, email: email);
        await FirestoreProvider.addDoctor(doctorModel);
        return Right(userType);
      } else {
        user.updatePhotoURL("1");
        var patientModel = PatientModel(
          uid: user.uid,
          name: name,
          email: email,
        );
        await FirestoreProvider.addPatient(patientModel);
        return Right(userType);
      }
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        return Left('كلمة المرور ضعيفه');
      } else if (e.code == 'email-already-in-use') {
        return Left('البريد الالكتروني مستخدم بالفعل');
      } else {
        return Left('حدث خطأ ما، حاول مرة اخرى');
      }
    } catch (e) {
      return Left('حدث خطأ ما، حاول مرة اخرى');
    }
  }

  static Future<Either<String, UserTypeEnum>> signIn({
    required String name,
    required String email,
    required String password,
    required UserTypeEnum userType,
  }) async {
    try {
      final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      User user = credential.user!;
      SharedPref.setUserId(user.uid);
      if (user.photoURL == "1") {
        return Right(userType);
      } else {
        return Right(userType);
      }
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        return Left('لا يوجد مستخدم بهذا البريد الالكتروني ');
      } else if (e.code == 'wrong-password') {
        return Left('كلمه المرور غير صحيحه');
      } else {
        return Left('حدث خطأ ما، حاول مرة اخرى');
      }
    }
  }

  static Future<Either<String, bool>> update(DoctorModel model) async {
    try {
      await FirestoreProvider.updateDoctor(model);
      return Right(true);
    } catch (e) {
      return Left("حدث خطأ ما حاول مره اخرى");
    }
  }
}
