abstract class AuthCubit{}
class InitialAuth extends AuthCubit{}
class LoadingAuth extends AuthCubit{}
class LoadedAuth extends AuthCubit{}
class ErrorAuth extends AuthCubit{
  final String errorMsg;
  ErrorAuth({required this.errorMsg});
}