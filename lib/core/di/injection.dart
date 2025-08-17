import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../data/services/travel_service.dart';
import '../../presentation/login/cubit/login_cubit.dart';
import '../../presentation/home/cubit/home_cubit.dart';
import 'injection.config.dart';

final getIt = GetIt.instance;

@InjectableInit()
Future<void> configureDependencies() async {
  await getIt.init();

  // Singleton pattern ile manuel kayıt
  _registerSingletons();
}

// Singleton pattern için private fonksiyon
void _registerSingletons() {
  // Firebase Auth singleton
  if (!getIt.isRegistered<FirebaseAuth>()) {
    getIt.registerLazySingleton<FirebaseAuth>(() => FirebaseAuth.instance);
  }

  // Service singleton'ları
  if (!getIt.isRegistered<TravelService>()) {
    getIt.registerLazySingleton<TravelService>(() => TravelService());
  }

  // Cubit singleton'ları
  if (!getIt.isRegistered<LoginCubit>()) {
    getIt.registerLazySingleton<LoginCubit>(() => LoginCubit());
  }

  if (!getIt.isRegistered<HomeCubit>()) {
    getIt.registerLazySingleton<HomeCubit>(
      () => HomeCubit(getIt<TravelService>()),
    );
  }
}
