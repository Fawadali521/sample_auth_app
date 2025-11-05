import 'package:dartz/dartz.dart';
import 'package:lingoacademy/src/common/failure.dart';
import 'package:lingoacademy/src/data/exceptions_handler/auth_exception_handler.dart';
import 'package:lingoacademy/src/domain/repositories/autentication_repository.dart';

class SignUp {
  SignUp(this._repository);
  final AuthenticationRepository _repository;

  Future<Either<Failure, AuthResultStatus?>> execute(
      String email, String password, String name) async {
    return await _repository.signup(email, password, name, "", "");
  }
}
