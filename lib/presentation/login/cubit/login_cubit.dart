import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../../core/constants/app_strings.dart';

// States
abstract class LoginState extends Equatable {
  const LoginState();

  @override
  List<Object?> get props => [];
}

class LoginInitial extends LoginState {}

class LoginLoading extends LoginState {}

class LoginSuccess extends LoginState {
  final User user;

  const LoginSuccess(this.user);

  @override
  List<Object?> get props => [user];
}

class LoginError extends LoginState {
  final String message;

  const LoginError(this.message);

  @override
  List<Object?> get props => [message];
}

// Cubit
@injectable
class LoginCubit extends Cubit<LoginState> {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  LoginCubit() : super(LoginInitial());

  Future<void> signInWithGoogle() async {
    try {
      emit(LoginLoading());
      print('🔐 Google Sign In başlatılıyor...');

      // Firebase Auth ile Google Sign In
      final GoogleAuthProvider googleProvider = GoogleAuthProvider();

      print('🚀 Firebase ile Google Sign In yapılıyor...');

      // En basit yöntem
      final UserCredential userCredential = await _auth.signInWithProvider(googleProvider);

      print('✅ Firebase giriş başarılı: ${userCredential.user?.email}');

      if (userCredential.user != null) {
        emit(LoginSuccess(userCredential.user!));
      } else {
        print('❌ Firebase user null');
        emit(const LoginError(AppStrings.googleSignInError));
      }
    } catch (e) {
      print('💥 Google Sign In Hatası: $e');
      print('Hata detayı: ${e.runtimeType}');

      String errorMessage = 'Google giriş hatası: $e';

      // Özel hata mesajları
      if (e.toString().contains('network_error')) {
        errorMessage = 'Ağ bağlantısı hatası. İnternet bağlantınızı kontrol edin.';
      } else if (e.toString().contains('sign_in_canceled')) {
        errorMessage = 'Giriş işlemi iptal edildi.';
      } else if (e.toString().contains('sign_in_failed')) {
        errorMessage = 'Giriş başarısız. Lütfen tekrar deneyin.';
      }

      emit(LoginError(errorMessage));
    }
  }

  Future<void> signOut() async {
    try {
      await _auth.signOut();
      emit(LoginInitial());
    } catch (e) {
      emit(LoginError('Çıkış hatası: $e'));
    }
  }

  User? getCurrentUser() {
    return _auth.currentUser;
  }

  bool get isLoggedIn => _auth.currentUser != null;
}
