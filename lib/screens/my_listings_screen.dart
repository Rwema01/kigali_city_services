import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../providers/listing_provider.dart';
import '../widgets/listing_card.dart';
import 'edit_listing_screen.dart';

class MyListingsScreen extends StatelessWidget {

  const MyListingsScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final provider = Provider.of<ListingProvider>(context);
    final user = FirebaseAuth.instance.currentUser;

    final myListings = provider.listings
        .where((listing) => listing.createdBy == user!.uid)
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Listings"),
      ),

      body: ListView.builder(
        itemCount: myListings.length,
        itemBuilder: (context, index) {

          final listing = myListings[index];

          return Card(
            child: ListTile(

              title: Text(listing.name),
              subtitle: Text(listing.category),

              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [

                  IconButton(
                    icon: const Icon(Icons.edit),
                    onPressed: () {

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              EditListingScreen(listing: listing),
                        ),
                      );

                    },
                  ),

                  IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () {

                      provider.deleteListing(listing.id);

                    },
                  ),

                ],
              ),
            ),
          );
        },
      ),
    );
  }
}