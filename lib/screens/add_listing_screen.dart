import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/listing_model.dart';
import '../providers/listing_provider.dart';

class AddListingScreen extends StatefulWidget {
  const AddListingScreen({super.key});

  @override
  State<AddListingScreen> createState() => _AddListingScreenState();
}

class _AddListingScreenState extends State<AddListingScreen> {

  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final addressController = TextEditingController();
  final contactController = TextEditingController();
  final descriptionController = TextEditingController();

  String category = "Hospital";

  final categories = [
    "Hospital",
    "Police Station",
    "Library",
    "Restaurant",
    "Cafe",
    "Park",
    "Tourist Attraction"
  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: const Text("Add Listing")),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Form(
          key: _formKey,
          child: ListView(
            children: [

              TextFormField(
                controller: nameController,
                decoration: const InputDecoration(labelText: "Place Name"),
              ),

              DropdownButtonFormField(
                value: category,
                items: categories
                    .map((e) => DropdownMenuItem(
                          value: e,
                          child: Text(e),
                        ))
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    category = value!;
                  });
                },
              ),

              TextFormField(
                controller: addressController,
                decoration: const InputDecoration(labelText: "Address"),
              ),

              TextFormField(
                controller: contactController,
                decoration: const InputDecoration(labelText: "Contact"),
              ),

              TextFormField(
                controller: descriptionController,
                decoration: const InputDecoration(labelText: "Description"),
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                child: const Text("Save Listing"),
                onPressed: () async {

                  final user = FirebaseAuth.instance.currentUser;

                  final listing = Listing(
                    id: "",
                    name: nameController.text,
                    category: category,
                    address: addressController.text,
                    contact: contactController.text,
                    description: descriptionController.text,
                    latitude: -1.9441,
                    longitude: 30.0619,
                    createdBy: user!.uid,
                    timestamp: Timestamp.now(),
                  );

                  await Provider.of<ListingProvider>(context, listen: false)
                      .addListing(listing);

                  Navigator.pop(context);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}