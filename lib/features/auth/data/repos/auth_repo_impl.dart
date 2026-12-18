import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:fruit_hub_ecommerce/core/utils/backend_endpoints.dart';
import 'package:fruit_hub_ecommerce/features/auth/domain/entity/user_entity.dart';

import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/services/database_service.dart';
import '../../../../core/services/firebase_auth_service.dart';
import '../../domain/repo/auth_repo.dart';
import '../models/user_model.dart';

class AuthRepoImpl extends AuthRepo {
  final FirebaseAuthService _firebaseAuthService;
  final DatabaseService _databaseService;

  AuthRepoImpl(this._firebaseAuthService, this._databaseService);

  @override
  Future<Either<Failures, UserEntity>> createUserWithEmailAndPassword({
    required String email,
    required String password,
    required String name,
  }) async {
    User? user;
    try {
      user = await _firebaseAuthService.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      var userEntity = UserEntity(uId: user.uid, name: name, email: email);
      await addUserData(user: userEntity);
      return Right(userEntity);
    } on CustomException catch (e) {
      await deleteUser(user);
      return Left(ServerFailure(message: e.message));
    } catch (e) {
      if (user != null) {
        await _firebaseAuthService.deleteUser();
      }
      return Left(
        ServerFailure(
          message: 'An unknown error occurred in createUserWithEmailAndPassword ==> ${e.toString()}',
        ),
      );
    }
  }

 Future<void> deleteUser(User? user) async {
    if (user != null) {
      await _firebaseAuthService.deleteUser();
    }
  }
  @override
  Future<Either<Failures, UserEntity>> signInWithEmailAndPassword(
    String email,
    String password,
  ) async {
    try {
      final user = await _firebaseAuthService.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      return Right(UserModel.fromFirebaseUser(user));
    } on CustomException catch (e) {
      return Left(ServerFailure(message: e.message));
    } catch (e) {
      return Left(ServerFailure(message: 'لقد حدث خطأ ما. ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failures, UserEntity>> signInWithGoogle() async {
    User? user;
    try {
      user = await _firebaseAuthService.signInWithGoogle();
      UserModel userModel = UserModel.fromFirebaseUser(user);
      return Right(userModel);
    } on CustomException catch (e) {
      log('Custom Exception in signInWithGoogle ==> ${e.message}');

      return Left(ServerFailure(message: e.message));
    } catch (e) {
      log('Error in signInWithGoogle ==> ${e.toString()}');

      return Left(
        ServerFailure(
          message:
              'An unknown error occurred in signInWithGoogle ==> ${e.toString()}',
        ),
      );
    }
  }

  @override
  Future<Either<Failures, UserEntity>> signInWithFacebook() async {
    User? user;
    try {
      user = await _firebaseAuthService.signInWithFacebook();
      UserModel userModel = UserModel.fromFirebaseUser(user);
      return Right(userModel);
    } on CustomException catch (e) {
      log('Custom Exception in signInWithFacebook ==> ${e.message}');

      return Left(ServerFailure(message: e.message));
    } catch (e) {
      log('Error in signInWithFacebook ==> ${e.toString()}');

      return Left(
        ServerFailure(
          message:
              'An unknown error occurred in signInWithFacebook ==> ${e.toString()}',
        ),
      );
    }
  }

  @override
  Future<void> addUserData({required UserEntity user}) async {
    await _databaseService.addData(
      path: BackendEndpoints.addUserData,
      data: user.toMap(),
      documentID: user.uId,
    );
  }
}
