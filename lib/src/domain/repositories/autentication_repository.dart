import 'package:dartz/dartz.dart';
import 'package:lingoacademy/src/common/failure.dart';
import 'package:lingoacademy/src/data/exceptions_handler/auth_exception_handler.dart';

abstract class AuthenticationRepository {
  Future<Either<Failure, AuthResultStatus?>> login(
      String email, String password);
  Future<Either<Failure, AuthResultStatus?>> signup(String email,
      String password, String name, String imgUrl, String fcmToken);
  Future<Either<Failure, AuthResultStatus?>> resetPassword(String email);
}
