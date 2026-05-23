import 'package:assigment_project/cubit/auth_state.dart';
import 'package:assigment_project/model/user_model.dart';
import 'package:assigment_project/service/firestore_services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CubitScreen extends Cubit<AuthCubit>{

 final FirebaseRepository repository;
  CubitScreen({required this.repository}):super (InitialAuth());

  //Create User
  Future<void> resisterUser( UserModel user, String pass)async{
    emit(LoadingAuth());

    try{
      await repository.createUser(user: user, pass: pass);

      emit(LoadedAuth());
    }catch(e){
      emit(ErrorAuth(errorMsg: e.toString()));
    }
  }

  //Authentication User
  Future<void> loginUser(String email,String pass) async{
    emit(LoadingAuth());

    try{
      await repository.loginUser(email, pass);
      emit(LoadedAuth());
    }catch(e){
      emit(ErrorAuth(errorMsg: e.toString()));
    }
  }
}