import 'package:assigment_project/model/user_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirebaseRepository {
  static final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  static final FirebaseFirestore _firebaseFirestore =
      FirebaseFirestore.instance;

  static final String collection = 'Users';
  static final String prefKey = 'pref_key';

  Future<void> createUser({
    required UserModel user,
    required String pass,
  }) async {
    try {
      var userCreated=await _firebaseAuth.createUserWithEmailAndPassword(
          email: user.email,
          password: pass
      );


      if(userCreated.user !=null){
        user.userid = userCreated.user!.uid;

        await _firebaseFirestore
            .collection(collection)
            .doc(userCreated.user!.uid)
            .set(user.toMap());
      }
    } on FirebaseAuthException catch (e){
      throw Exception(e.message ?? 'Authentication error');
    } catch (e) {
      rethrow;
    }
  }
}
