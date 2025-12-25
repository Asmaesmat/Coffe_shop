import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:gradution_project/core/firebase/models/user_model.dart';


// class FirebaseDB {
//   // Firebase instances
//   final FirebaseAuth _auth = FirebaseAuth.instance;
//   final FirebaseFirestore _firestore = FirebaseFirestore.instance;


//   Future<void> signup({
//     required String email,
//     required String password,
//     required String name,
//   }) async {
//     try {
//       UserCredential userCredential =
//           await _auth.createUserWithEmailAndPassword(
//         email: email,
//         password: password,
//       );

//       await _firestore
//           .collection('users')
//           .doc(userCredential.user!.uid)
//           .set({
//         'uid': userCredential.user!.uid,
//         'name': name,
//         'email': email,
//         'createdAt': FieldValue.serverTimestamp(),
//       });
//     } catch (e) {
//       throw Exception(e.toString());
//     }
//   }

//   // ---------------- LOGIN ----------------
//   Future<User?> login({
//     required String email,
//     required String password, required String name,
//   }) async {
//     try {
//       UserCredential userCredential =
//           await _auth.signInWithEmailAndPassword(
//         email: email,
//         password: password,
//       );

//       return userCredential.user;
//     } catch (e) {
//       throw Exception(e.toString());
//     }
//   }

//   // ---------------- GET USER DATA ----------------
//   Future<DocumentSnapshot<Map<String, dynamic>>> getUserData(
//       String uid) async {
//     return await _firestore.collection('users').doc(uid).get();
//   }
// }

class FirebaseDB {
  //auth
  final FirebaseAuth auth = FirebaseAuth.instance;
  //firestore
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  //sign up
  Future<void> signUp(String email, String password, String name) async {
    UserCredential userCredential = await auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    UserModel userModel = UserModel(
      name: name,
      email: email,
      password: password,
      favoriteMeals: [],
    );
    try {
      await firestore
          .collection('Users')
          .doc(userCredential.user!.uid)
          .set(userModel.toJson());
      print('User registered successfully');
    } catch (e) {
      print('Error registering user: $e');
    }
  }

  //login
  Future<UserModel> login(String email, String password) async {
    UserCredential userCredential = await auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    try {
      DocumentSnapshot userDoc = await firestore
          .collection('Users')
          .doc(userCredential.user!.uid)
          .get();
      print('User logged in successfully');
      return UserModel.fromJson(userDoc.data() as Map<String, dynamic>);
    } catch (e) {
      print('Error logging in user: $e');
    }
    return UserModel(email: '', password: '', name: '', favoriteMeals: []);
  }
}
