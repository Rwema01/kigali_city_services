import 'package:flutter/material.dart';
import '../models/listing_model.dart';

class DetailScreen extends StatelessWidget {
  final Listing listing;

  const DetailScreen({super.key, required this.listing});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(listing.name)),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              listing.name,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            Text("Category: ${listing.category}"),

            Text("Address: ${listing.address}"),

            Text("Contact: ${listing.contact}"),

            const SizedBox(height: 20),

            Text(listing.description),

            const SizedBox(height: 20),

            Container(
              height: 200,
              color: Colors.grey[300],
              child: const Center(child: Text("Google Map will appear here")),
            ),
          ],
        ),
      ),
    );
  }
}
