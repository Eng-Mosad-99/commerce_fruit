import 'package:get_it/get_it.dart';

import '../../features/auth/data/repos/auth_repo_impl.dart';
import '../../features/auth/domain/repo/auth_repo.dart';
import '../../features/auth/presentation/managers/sign_in_cubit/sign_in_cubit.dart';
import '../../features/auth/presentation/managers/signup_cubit/sign_up_cubit.dart';
import '../services/database_service.dart';
import '../services/firebase_auth_service.dart';
import '../services/firestore_service.dart';

final getIt = GetIt.instance;

Future<void> setupServiceLocator() async {
  getIt.registerLazySingleton<FirebaseAuthService>(() => FirebaseAuthService());
  getIt.registerLazySingleton<DatabaseService>(() => FirestoreService());
  getIt.registerLazySingleton<AuthRepo>(
    () => AuthRepoImpl(
       getIt<FirebaseAuthService>(),
       getIt<DatabaseService>(),
     
    ),
  );

  getIt.registerFactory(() => SignUpCubit(getIt<AuthRepo>()));

  getIt.registerFactory(() => SignInCubit(getIt<AuthRepo>()));
 
}