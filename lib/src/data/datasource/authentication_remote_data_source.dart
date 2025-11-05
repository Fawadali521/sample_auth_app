import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:lingoacademy/injection.dart';
import 'package:lingoacademy/src/common/collection_constant.dart';
import 'package:lingoacademy/src/data/exceptions_handler/auth_exception_handler.dart';
import 'package:lingoacademy/src/data/models/user_model/user_model.dart';
import 'package:lingoacademy/src/services/local_storage_service.dart';
import 'package:lingoacademy/src/utilities/logger_customizations/custom_logger.dart';

abstract class AuthenticationRemoteDataSource {
  Future<AuthResultStatus?> login(String email, String password);
  Future<AuthResultStatus?> signup(String email, String password, String name,
      String imgUrl, String fcmToken);
  Future<AuthResultStatus?> resetPassword(String email);
  UserModel? userModel;
  Future<void> getUser();
}

class AuthenticationRemoteDataSourceImpl
    implements AuthenticationRemoteDataSource {
  final log = CustomLogger(className: 'AuthenticationRemoteDataSource');
  final localStorage = locator<LocalStorageService>();
  final auth = FirebaseAuth.instance;
  final db = FirebaseFirestore.instance;
  AuthResultStatus? status;

  @override
  UserModel? userModel;
  @override
  Future<AuthResultStatus?> login(String email, String password) async {
    try {
      final authResult = await auth
          .signInWithEmailAndPassword(
        email: email,
        password: password,
      )
          .timeout(const Duration(seconds: 30), onTimeout: () {
        throw ();
      });
      User? user = auth.currentUser;
      log.w('user: ${user?.uid}');
      if (authResult.user != null) {
        final snapshot = await db
            .collection(CollectionConstant.usersCollection)
            .doc(authResult.user!.uid)
            .get();
        if (snapshot.exists) {
          userModel =
              UserModel.fromJson(snapshot.data() as Map<String, dynamic>);
          status = AuthResultStatus.successful;
        } else {
          status = AuthResultStatus.undefined;
        }
      }
    } on FirebaseAuthException catch (e) {
      status = AuthExceptionHandler.handleException(e);
    } catch (e) {
      log.e('Error in authentication sign in: $e');
      status = AuthResultStatus.undefined;
    }
    return Future.value(status);
  }

  @override
  Future<AuthResultStatus?> signup(String email, String password, String name,
      String imgUrl, String fcmToken) async {
    log.d('email: $email, password: $password, $name: <=');
    try {
      UserCredential authResult = await auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      User? user = auth.currentUser;
      log.w('user: ${user?.uid}');
      if (user != null) {
        log.w('user 9999: ${user.uid}');
        UserModel userModel = UserModel(
          uid: user.uid,
          email: user.email,
          name: name,
          imageUrl: imgUrl,
          fcmToken: fcmToken,
          createdAt: Timestamp.now(),
          updatedAt: Timestamp.now(),
        );
        log.w("userModel: ${userModel.toJson()}");
        try {
          await db
              .collection(CollectionConstant.usersCollection)
              .doc(user.uid)
              .set(userModel.toJson());
          if (authResult.user != null) {
            final snapshot = await db
                .collection(CollectionConstant.usersCollection)
                .doc(authResult.user!.uid)
                .get();
            if (snapshot.exists) {
              userModel =
                  UserModel.fromJson(snapshot.data() as Map<String, dynamic>);
              status = AuthResultStatus.successful;
            } else {
              status = AuthResultStatus.undefined;
            }
          }
        } catch (e) {
          log.e('Error saving user data: $e');
          status = AuthResultStatus.undefined;
          rethrow;
        }
        log.w("last");
      }
    } on FirebaseAuthException catch (e) {
      status = AuthExceptionHandler.handleException(e);
    } catch (e) {
      log.e('Error in authentication: $e');
      status = AuthResultStatus.undefined;
    }
    return Future.value(status);
  }

  @override
  Future<AuthResultStatus?> resetPassword(String email) async {
    log.d('email: $email <=');
    try {
      await auth.sendPasswordResetEmail(email: email).then((_) {
        status = AuthResultStatus.successful;
      });
    } on FirebaseAuthException catch (e) {
      status = AuthExceptionHandler.handleException(e);
    } catch (e) {
      log.e('Error in authentication: $e');
      status = AuthResultStatus.undefined;
    }
    return Future.value(status);
  }

  @override
  Future<void> getUser() async {
    try {
      final snapshot = await db
          .collection(CollectionConstant.usersCollection)
          .doc(FirebaseAuth.instance.currentUser!.uid)
          .get();
      if (snapshot.exists) {
        userModel = UserModel.fromJson(snapshot.data() as Map<String, dynamic>);
        log.w('userModel found: ${userModel?.toJson()}');
      } else {
        log.e('User not found in Firestore');
        userModel = null;
      }
    } catch (e) {
      log.e('Error in authentication get user: $e');
      rethrow;
    }
  }
}
