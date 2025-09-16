import 'dart:typed_data';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:firebase_analytics/firebase_analytics.dart';

class FirebaseService {
  static FirebaseService? _instance;
  static FirebaseService get instance => _instance ??= FirebaseService._();
  FirebaseService._();

  // Firebase instances
  FirebaseAuth get auth => FirebaseAuth.instance;
  FirebaseFirestore get firestore => FirebaseFirestore.instance;
  FirebaseStorage get storage => FirebaseStorage.instance;
  FirebaseMessaging get messaging => FirebaseMessaging.instance;
  FirebaseAnalytics get analytics => FirebaseAnalytics.instance;

  // Collections
  CollectionReference get users => firestore.collection('users');
  CollectionReference get teams => firestore.collection('teams');
  CollectionReference get athletes => firestore.collection('athletes');
  CollectionReference get challenges => firestore.collection('challenges');
  CollectionReference get bets => firestore.collection('bets');
  CollectionReference get liveStreams => firestore.collection('liveStreams');
  CollectionReference get chatMessages => firestore.collection('chatMessages');

  // Initialize Firebase
  static Future<void> initialize() async {
    await Firebase.initializeApp();
    
    // Configure Firebase Messaging
    await _configureMessaging();
    
    // Enable Firestore offline persistence
   // await FirebaseFirestore.instance.enablePersistence();
  }

  // Configure Firebase Messaging
  static Future<void> _configureMessaging() async {
    final messaging = FirebaseMessaging.instance;
    
    // Request permission for notifications
    await messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
      provisional: false,
    );

    // Handle background messages
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
    
    // Handle foreground messages
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      // Handle foreground message
      print('Received foreground message: ${message.notification?.title}');
    });
  }

  // Get FCM token
  Future<String?> getFCMToken() async {
    try {
      return await messaging.getToken();
    } catch (e) {
      print('Error getting FCM token: $e');
      return null;
    }
  }

  // Log analytics event
  Future<void> logEvent(String name, Map<String, dynamic>? parameters) async {
    try {
      await analytics.logEvent(name: name, parameters: parameters);
    } catch (e) {
      print('Error logging analytics event: $e');
    }
  }

  // Upload file to Firebase Storage
  Future<String?> uploadFile(String path, List<int> bytes, String contentType) async {
    try {
      final ref = storage.ref().child(path);
      final uint8List = Uint8List.fromList(bytes);
      final uploadTask = ref.putData(uint8List, SettableMetadata(contentType: contentType));
      final snapshot = await uploadTask;
      return await snapshot.ref.getDownloadURL();
    } catch (e) {
      print('Error uploading file: $e');
      return null;
    }
  }

  // Delete file from Firebase Storage
  Future<bool> deleteFile(String url) async {
    try {
      final ref = storage.refFromURL(url);
      await ref.delete();
      return true;
    } catch (e) {
      print('Error deleting file: $e');
      return false;
    }
  }

  // Batch write operations
  WriteBatch batch() => firestore.batch();

  // Transaction operations
  Future<T> runTransaction<T>(TransactionHandler<T> updateFunction) {
    return firestore.runTransaction(updateFunction);
  }
}

// Background message handler
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  print('Handling background message: ${message.messageId}');
}
