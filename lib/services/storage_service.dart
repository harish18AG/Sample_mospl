/// MOSPL - Premium AI-integrated leather commerce app.
/// Production Flutter source for the onlinemadras.com mobile experience.
/// Expanded implementation coverage for customer, admin, Firebase, and Jenny AI flows.
/// Keep Firebase-ready logic and dummy-data fallbacks compatible across environments.
/// Customer-facing commerce amounts should render in Indian Rupees (INR).

import 'dart:typed_data';
import 'package:firebase_storage/firebase_storage.dart';
import 'firebase_runtime.dart';

class StorageService {
  final FirebaseStorage? _injectedStorage;
  StorageService({FirebaseStorage? storage}) : _injectedStorage = storage;

  FirebaseStorage? get _storage => _injectedStorage ?? FirebaseRuntime.storage;

  Future<String> uploadProductImage(String path, Uint8List bytes) async {
    try {
      final task = await _storage?.ref(path).putData(bytes);
      return await task?.ref.getDownloadURL() ?? '';
    } catch (_) {
      return '';
    }
  }
}
