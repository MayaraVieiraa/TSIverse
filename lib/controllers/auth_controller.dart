import 'package:firebase_auth/firebase_auth.dart' as fb;
import 'package:get/get.dart';
import '../models/user_model.dart';
import '../services/auth_service.dart';
import '../services/storage_service.dart';
import 'article_controller.dart';

class AuthController extends GetxController {
  final AuthService _authService = AuthService();
  final StorageService _storageService = StorageService();

  final Rx<User?> currentUser = Rx(null);
  final RxBool isAuthenticated = false.obs;
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    _authService.authStateChanges.listen(_onAuthStateChanged);
  }

  Future<void> _onAuthStateChanged(fb.User? firebaseUser) async {
    if (firebaseUser == null) {
      Get.find<ArticleController>().unsubscribeFavorites();
      currentUser.value = null;
      isAuthenticated.value = false;
    } else {
      final profile = await _authService.getCurrentUserProfile();
      currentUser.value = profile;
      isAuthenticated.value = profile != null;
      if (profile != null) {
        Get.find<ArticleController>().subscribeToFavorites(profile.id);
      }
    }
  }

  Future<void> login(String email, String password) async {
    isLoading.value = true;
    try {
      final user = await _authService.signIn(email, password);
      currentUser.value = user;
      isAuthenticated.value = true;
    } on fb.FirebaseAuthException catch (e) {
      Get.snackbar(
        'Erro ao entrar',
        _friendlyAuthError(e.code),
        snackPosition: SnackPosition.BOTTOM,
      );
      rethrow;
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> register(String name, String email, String password) async {
    isLoading.value = true;
    try {
      final user = await _authService.register(name, email, password);
      currentUser.value = user;
      isAuthenticated.value = true;
    } on fb.FirebaseAuthException catch (e) {
      Get.snackbar(
        'Erro ao criar conta',
        _friendlyAuthError(e.code),
        snackPosition: SnackPosition.BOTTOM,
      );
      rethrow;
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> logout() async {
    await _authService.signOut();
    currentUser.value = null;
    isAuthenticated.value = false;
  }

  Future<void> updateProfile({required String name, required String bio}) async {
    final uid = currentUser.value?.id;
    if (uid == null) return;
    await _authService.updateProfile(uid, name: name, bio: bio);
    currentUser.value = currentUser.value?.copyWith(name: name, bio: bio);
  }

  Future<void> updateAvatar() async {
    final uid = currentUser.value?.id;
    if (uid == null) return;
    final file = await _storageService.pickImage();
    if (file == null) return;
    isLoading.value = true;
    try {
      final url = await _storageService.uploadAvatar(file, uid);
      await _authService.updateAvatar(uid, url);
      currentUser.value = currentUser.value?.copyWith(avatar: url);
    } catch (e) {
      Get.snackbar('Erro', 'Não foi possível atualizar a foto.');
    } finally {
      isLoading.value = false;
    }
  }

  String _friendlyAuthError(String code) {
    switch (code) {
      case 'user-not-found':
        return 'Usuário não encontrado.';
      case 'wrong-password':
        return 'Senha incorreta.';
      case 'email-already-in-use':
        return 'Este e-mail já está em uso.';
      case 'weak-password':
        return 'A senha deve ter pelo menos 6 caracteres.';
      case 'invalid-email':
        return 'E-mail inválido.';
      case 'too-many-requests':
        return 'Muitas tentativas. Tente novamente mais tarde.';
      default:
        return 'Ocorreu um erro. Tente novamente.';
    }
  }
}
