import 'package:dartz/dartz.dart';
import 'package:lingoacademy/src/common/failure.dart';
import 'package:lingoacademy/src/data/exceptions_handler/auth_exception_handler.dart';
import 'package:lingoacademy/src/domain/repositories/autentication_repository.dart';

class SignIn {
  SignIn(this._repository);
  final AuthenticationRepository _repository;

  Future<Either<Failure, AuthResultStatus?>> execute(
      String email, String password) async {
    return await _repository.login(email, password);
  }
}
