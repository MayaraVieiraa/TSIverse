import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';

class StorageService {
  final FirebaseStorage _storage = FirebaseStorage.instance;
  final ImagePicker _picker = ImagePicker();

  Future<XFile?> pickImage() async {
    return _picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 1280,
      maxHeight: 720,
      imageQuality: 85,
    );
  }

  Future<String> uploadCoverImage(XFile file, String articleId) async {
    final extension = _getFileExtension(file.name);
    final ref = _storage.ref().child('covers/$articleId$extension');
    final bytes = await file.readAsBytes();
    final metadata = SettableMetadata(contentType: _getContentType(extension));
    final snapshot = await ref.putData(bytes, metadata);
    return snapshot.ref.getDownloadURL();
  }

  Future<String> uploadAvatar(XFile file, String userId) async {
    final extension = _getFileExtension(file.name);
    final ref = _storage.ref().child('avatars/$userId$extension');
    final bytes = await file.readAsBytes();
    final metadata = SettableMetadata(contentType: _getContentType(extension));
    final snapshot = await ref.putData(bytes, metadata);
    return snapshot.ref.getDownloadURL();
  }

  String _getFileExtension(String fileName) {
    final index = fileName.lastIndexOf('.');
    if (index == -1 || index == fileName.length - 1) return '.jpg';
    return fileName.substring(index).toLowerCase();
  }

  String _getContentType(String extension) {
    switch (extension) {
      case '.png':
        return 'image/png';
      case '.gif':
        return 'image/gif';
      case '.webp':
        return 'image/webp';
      default:
        return 'image/jpeg';
    }
  }

  Future<void> deleteFile(String path) async {
    await _storage.ref(path).delete();
  }
}
