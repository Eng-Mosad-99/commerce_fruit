import 'package:dartz/dartz.dart';
import 'package:fruit_hub_ecommerce/features/auth/domain/entity/user_entity.dart';

import '../../../../core/errors/failures.dart';
import '../../domain/repo/auth_repo.dart';

class AuthRepoImpl extends AuthRepo {
  @override
  Future<Either<Failures, UserEntity>> createUserWithEmailAndPassword(
    String email,
    String password,
  ) {
    // TODO: implement createUserWithEmailAndPassword
    throw UnimplementedError();
  }
}
