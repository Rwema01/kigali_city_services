import 'package:flutter/material.dart';
import '../models/listing_model.dart';
import '../services/firestore_service.dart';

class ListingProvider extends ChangeNotifier {

  final FirestoreService _service = FirestoreService();

  List<Listing> listings = [];

  /// LISTEN TO FIRESTORE
  void listenListings() {

    _service.getListings().listen((data) {

      listings = data;
      notifyListeners();

    });
  }

  /// ADD NEW LISTING
  Future<void> addListing(Listing listing) async {

    await _service.addListing(listing);

  }

  /// DELETE LISTING
  Future<void> deleteListing(String id) async {

    await _service.deleteListing(id);

  }

}