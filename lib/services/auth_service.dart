import 'package:firebase_auth/firebase_auth.dart' as fb;
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_model.dart';

class AuthService {
  final fb.FirebaseAuth _auth = fb.FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Stream<fb.User?> get authStateChanges => _auth.authStateChanges();

  fb.User? get firebaseUser => _auth.currentUser;

  Future<User> signIn(String email, String password) async {
    final credential = await _auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
    return _fetchUserProfile(credential.user!.uid);
  }

  Future<User> register(String name, String email, String password) async {
    final credential = await _auth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
    final uid = credential.user!.uid;
    final initials = _buildInitials(name);
    final newUser = User(
      id: uid,
      name: name.trim(),
      email: email.trim(),
      avatar: initials,
      bio: '',
      followers: 0,
      following: 0,
    );
    await _db.collection('users').doc(uid).set(newUser.toJson());
    return newUser;
  }

  Future<void> signOut() => _auth.signOut();

  Future<User> _fetchUserProfile(String uid) async {
    final doc = await _db.collection('users').doc(uid).get();
    if (!doc.exists) {
      throw Exception('Perfil de usuário não encontrado.');
    }
    return User.fromJson({'id': doc.id, ...doc.data()!});
  }

  Future<User?> getCurrentUserProfile() async {
    final user = _auth.currentUser;
    if (user == null) return null;
    try {
      return await _fetchUserProfile(user.uid);
    } catch (_) {
      return null;
    }
  }

  Future<void> updateProfile(String uid, {String? name, String? bio}) async {
    final data = <String, dynamic>{};
    if (name != null) data['name'] = name.trim();
    if (bio != null) data['bio'] = bio.trim();
    if (data.isNotEmpty) {
      await _db.collection('users').doc(uid).update(data);
    }
  }

  Future<void> updateAvatar(String uid, String avatarUrl) async {
    await _db.collection('users').doc(uid).update({'avatar': avatarUrl});
  }

  String _buildInitials(String name) {
    final parts = name.trim().split(' ');
    if (parts.length >= 2) {
      return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
    }
    return name.substring(0, name.length >= 2 ? 2 : 1).toUpperCase();
  }
}
