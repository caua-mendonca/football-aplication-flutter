import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart' as firebase_core;
import '../../../../core/constants/app_constants.dart';
import '../../../../core/exceptions/app_exceptions.dart' as app_ex;
import '../../../movies/data/models/movie_model.dart';
import '../../domain/repositories/favorites_repository.dart';

/// Firestore Favorites Data Source
class FirestoreFavoritesDatasource implements FavoritesRepository {
  final FirebaseFirestore _firestore;

  FirestoreFavoritesDatasource({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  @override
  Future<void> addFavorite({
    required String userId,
    required int movieId,
    required Map<String, dynamic> movieData,
  }) async {
    try {
      final docRef = _firestore
          .collection(AppConstants.usersCollection)
          .doc(userId)
          .collection(AppConstants.favoritesCollection)
          .doc(movieId.toString());

      await docRef.set({
        ...movieData,
        'addedAt': FieldValue.serverTimestamp(),
      });
    } on Exception catch (e) {
      throw app_ex.FirebaseException('Failed to add favorite: $e');
    }
  }

  @override
  Future<void> removeFavorite({
    required String userId,
    required int movieId,
  }) async {
    try {
      await _firestore
          .collection(AppConstants.usersCollection)
          .doc(userId)
          .collection(AppConstants.favoritesCollection)
          .doc(movieId.toString())
          .delete();
    } on Exception catch (e) {
      throw app_ex.FirebaseException('Failed to remove favorite: $e');
    }
  }

  @override
  Future<bool> isFavorite({
    required String userId,
    required int movieId,
  }) async {
    try {
      final doc = await _firestore
          .collection(AppConstants.usersCollection)
          .doc(userId)
          .collection(AppConstants.favoritesCollection)
          .doc(movieId.toString())
          .get();

      return doc.exists;
    } on Exception catch (e) {
      throw app_ex.FirebaseException('Failed to check favorite: $e');
    }
  }

  @override
  Stream<List<Map<String, dynamic>>> getFavorites(String userId) {
    try {
      return _firestore
          .collection(AppConstants.usersCollection)
          .doc(userId)
          .collection(AppConstants.favoritesCollection)
          .orderBy('addedAt', descending: true)
          .snapshots()
          .map((snapshot) {
        return snapshot.docs.map((doc) => doc.data()).toList();
      }).handleError((e) {
        throw app_ex.FirebaseException('Failed to get favorites: $e');
      });
    } catch (e) {
      throw app_ex.FirebaseException('Failed to get favorites: $e');
    }
  }
}
