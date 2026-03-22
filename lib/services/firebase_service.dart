import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import '../models/task_model.dart';

class FirebaseService {
  static final FirebaseService _instance = FirebaseService._internal();

  late FirebaseAuth _auth;
  late FirebaseFirestore _firestore;
  late CollectionReference _tasksCollection;

  FirebaseService._internal();

  factory FirebaseService() {
    return _instance;
  }

  // Initialize Firebase
  Future<void> initialize() async {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );

    _auth = FirebaseAuth.instance;
    _firestore = FirebaseFirestore.instance;
    _tasksCollection = _firestore.collection('tasks');

    // Enable offline persistence
    try {
      await _firestore.enableNetwork();
    } catch (e) {
      print('Error enabling network: $e');
    }
  }

  // Authentication methods
  Future<UserCredential?> signUpWithEmail(String email, String password) async {
    try {
      final userCredential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      return userCredential;
    } on FirebaseAuthException catch (e) {
      throw _handleAuthException(e);
    }
  }

  Future<UserCredential?> signInWithEmail(String email, String password) async {
    try {
      final userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return userCredential;
    } on FirebaseAuthException catch (e) {
      throw _handleAuthException(e);
    }
  }

  Future<void> signOut() async {
    await _auth.signOut();
  }

  // Get current user
  User? getCurrentUser() {
    return _auth.currentUser;
  }

  // Get auth state stream
  Stream<User?> getAuthStateChanges() {
    return _auth.authStateChanges();
  }

  // Firestore - Create Task
  Future<String> addTask(Task task) async {
    try {
      final docRef = await _tasksCollection.add(task.toJson());
      return docRef.id;
    } on FirebaseException catch (e) {
      throw 'Error adding task: ${e.message}';
    }
  }

  // Firestore - Get All Tasks
  Future<List<Task>> getTasks() async {
    try {
      final snapshot = await _tasksCollection
          .orderBy('dateTime', descending: false)
          .get();

      return snapshot.docs
          .map((doc) => Task.fromJson({
                ...doc.data() as Map<String, dynamic>,
                'id': doc.id,
              }))
          .toList();
    } on FirebaseException catch (e) {
      throw 'Error fetching tasks: ${e.message}';
    }
  }

  // Firestore - Get Tasks Stream (Real-time updates)
  Stream<List<Task>> getTasksStream() {
    return _tasksCollection
        .orderBy('dateTime', descending: false)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => Task.fromJson({
                ...doc.data() as Map<String, dynamic>,
                'id': doc.id,
              }))
          .toList();
    });
  }

  // Firestore - Get Tasks by Type
  Stream<List<Task>> getTasksByTypeStream(String type) {
    return _tasksCollection
        .where('type', isEqualTo: type)
        .orderBy('dateTime', descending: false)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => Task.fromJson({
                ...doc.data() as Map<String, dynamic>,
                'id': doc.id,
              }))
          .toList();
    });
  }

  // Firestore - Get Task by ID
  Future<Task?> getTaskById(String taskId) async {
    try {
      final doc = await _tasksCollection.doc(taskId).get();
      if (doc.exists) {
        return Task.fromJson({
          ...doc.data() as Map<String, dynamic>,
          'id': doc.id,
        });
      }
      return null;
    } on FirebaseException catch (e) {
      throw 'Error fetching task: ${e.message}';
    }
  }

  // Firestore - Update Task
  Future<void> updateTask(Task task) async {
    try {
      await _tasksCollection.doc(task.id).update(task.toJson());
    } on FirebaseException catch (e) {
      throw 'Error updating task: ${e.message}';
    }
  }

  // Firestore - Delete Task
  Future<void> deleteTask(String taskId) async {
    try {
      await _tasksCollection.doc(taskId).delete();
    } on FirebaseException catch (e) {
      throw 'Error deleting task: ${e.message}';
    }
  }

  // Firestore - Mark Task as Completed
  Future<void> markTaskAsCompleted(String taskId, bool isCompleted) async {
    try {
      await _tasksCollection.doc(taskId).update({
        'isCompleted': isCompleted,
      });
    } on FirebaseException catch (e) {
      throw 'Error updating task: ${e.message}';
    }
  }

  // Firestore - Get Bills (tasks of type 'bill')
  Stream<List<Task>> getBillsStream() {
    return getTasksByTypeStream('bill');
  }

  // Firestore - Get Meetings (tasks of type 'meeting')
  Stream<List<Task>> getMeetingsStream() {
    return getTasksByTypeStream('meeting');
  }

  // Dispose resources
  Future<void> dispose() async {
    await _firestore.disableNetwork();
  }

  // Error handling
  String _handleAuthException(FirebaseAuthException e) {
    switch (e.code) {
      case 'weak-password':
        return 'The password provided is too weak.';
      case 'email-already-in-use':
        return 'An account already exists with that email.';
      case 'invalid-email':
        return 'The email address is not valid.';
      case 'operation-not-allowed':
        return 'Operation not allowed.';
      case 'user-disabled':
        return 'This user account has been disabled.';
      case 'user-not-found':
        return 'No account found with this email.';
      case 'wrong-password':
        return 'Incorrect password.';
      default:
        return 'An authentication error occurred: ${e.message}';
    }
  }
}
