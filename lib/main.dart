import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/di/injection.dart';
import 'core/theme/app_theme.dart';
import 'core/constants/app_strings.dart';
import 'core/constants/app_constants.dart';
import 'presentation/login/view/login_view.dart';
import 'presentation/main/main_screen.dart';
import 'presentation/login/cubit/login_cubit.dart';
import 'presentation/home/cubit/home_cubit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  await configureDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        // Singleton instance'ları kullan
        BlocProvider<LoginCubit>.value(value: getIt<LoginCubit>()),
        BlocProvider<HomeCubit>.value(value: getIt<HomeCubit>()..loadTravels()),
      ],
      child: MaterialApp(
        title: AppStrings.appName,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.light,
        debugShowCheckedModeBanner: false,
        initialRoute: AppConstants.loginRoute,
        routes: {
          AppConstants.loginRoute: (context) => const LoginView(),
          AppConstants.homeRoute: (context) => const MainScreen(),
        },
      ),
    );
  }
}
