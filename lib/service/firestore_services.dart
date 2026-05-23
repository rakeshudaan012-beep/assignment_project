import 'package:assigment_project/model/user_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';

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

  Future<void> loginUser(String email ,String pass)async{

    try{
      var userLogin=await _firebaseAuth.signInWithEmailAndPassword(
          email: email,
          password: pass
      );

      if(userLogin.user !=null){
        var pref=await SharedPreferences.getInstance();
        await pref.setString(prefKey,userLogin.user!.uid);
      }

    }on FirebaseException catch(e){
      throw Exception(e.message ?? 'Something went wrong?');
    }
    catch(e){
      rethrow;
    }
  }
}
