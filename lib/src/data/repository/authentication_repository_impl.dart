import 'dart:developer';
import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:lingoacademy/src/common/exception.dart';
import 'package:lingoacademy/src/common/failure.dart';
import 'package:lingoacademy/src/data/datasource/authentication_remote_data_source.dart';
import 'package:lingoacademy/src/data/exceptions_handler/auth_exception_handler.dart';
import 'package:lingoacademy/src/domain/repositories/autentication_repository.dart';

class AuthenticationRepositoryImpl extends AuthenticationRepository {
  AuthenticationRepositoryImpl(this.dataSource);
  final AuthenticationRemoteDataSource dataSource;

  @override
  Future<Either<Failure, AuthResultStatus?>> login(
    String email,
    String password,
  ) async {
    try {
      final result = await dataSource.login(email, password);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on SocketException {
      return const Left(
        ConnectionFailure('No internet connection'),
      );
    }
  }

  @override
  Future<Either<Failure, AuthResultStatus?>> signup(
    String email,
    String password,
    String name,
    String imgUrl,
    String fcmToken,
  ) async {
    try {
      final result =
          await dataSource.signup(email, password, name, imgUrl, fcmToken);
      log('result qqq: $result');
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on SocketException {
      return const Left(
        ConnectionFailure('No internet connection'),
      );
    }
  }

  @override
  Future<Either<Failure, AuthResultStatus?>> resetPassword(String email) async {
    try {
      final result = await dataSource.resetPassword(email);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on SocketException {
      return const Left(
        ConnectionFailure('No internet connection'),
      );
    }
  }
}
