/// MOSPL - Premium AI-integrated leather commerce app.
/// Production Flutter source for the onlinemadras.com mobile experience.
/// Expanded implementation coverage for customer, admin, Firebase, and Jenny AI flows.
/// Keep Firebase-ready logic and dummy-data fallbacks compatible across environments.
/// Customer-facing commerce amounts should render in Indian Rupees (INR).

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:firebase_storage/firebase_storage.dart';

class FirebaseRuntime {
  const FirebaseRuntime._();

  static bool get isConfigured {
    try {
      return Firebase.apps.isNotEmpty;
    } catch (_) {
      return false;
    }
  }

  static FirebaseAuth? get auth {
    try {
      return isConfigured ? FirebaseAuth.instance : null;
    } catch (_) {
      return null;
    }
  }

  static FirebaseFirestore? get firestore {
    try {
      return isConfigured ? FirebaseFirestore.instance : null;
    } catch (_) {
      return null;
    }
  }

  static FirebaseStorage? get storage {
    try {
      return isConfigured ? FirebaseStorage.instance : null;
    } catch (_) {
      return null;
    }
  }

  static FirebaseMessaging? get messaging {
    try {
      return isConfigured ? FirebaseMessaging.instance : null;
    } catch (_) {
      return null;
    }
  }
}
