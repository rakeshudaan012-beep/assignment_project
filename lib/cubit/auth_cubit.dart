import 'package:assigment_project/cubit/auth_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CubitScreen extends Cubit<AuthCubit>{
  CubitScreen():super (InitialAuth());

}