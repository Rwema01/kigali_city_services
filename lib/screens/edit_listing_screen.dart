import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/listing_model.dart';

class EditListingScreen extends StatefulWidget {

  final Listing listing;

  const EditListingScreen({
    super.key,
    required this.listing,
  });

  @override
  State<EditListingScreen> createState() => _EditListingScreenState();
}

class _EditListingScreenState extends State<EditListingScreen> {

  final _formKey = GlobalKey<FormState>();

  late TextEditingController nameController;
  late TextEditingController addressController;
  late TextEditingController contactController;
  late TextEditingController descriptionController;

  late String category;

  final List<String> categories = [
    "Hospital",
    "Police Station",
    "Library",
    "Restaurant",
    "Cafe",
    "Park",
    "Tourist Attraction"
  ];

  @override
  void initState() {
    super.initState();

    nameController = TextEditingController(text: widget.listing.name);
    addressController = TextEditingController(text: widget.listing.address);
    contactController = TextEditingController(text: widget.listing.contact);
    descriptionController = TextEditingController(text: widget.listing.description);

    category = widget.listing.category;
  }

  Future<void> updateListing() async {

    await FirebaseFirestore.instance
        .collection('listings')
        .doc(widget.listing.id)
        .update({

      'name': nameController.text,
      'category': category,
      'address': addressController.text,
      'contact': contactController.text,
      'description': descriptionController.text,

    });

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Edit Listing"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Form(
          key: _formKey,

          child: ListView(
            children: [

              TextFormField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: "Place Name",
                ),
              ),

              const SizedBox(height: 10),

              DropdownButtonFormField<String>(
                value: category,
                items: categories.map((cat) {

                  return DropdownMenuItem(
                    value: cat,
                    child: Text(cat),
                  );

                }).toList(),

                onChanged: (value) {
                  setState(() {
                    category = value!;
                  });
                },

                decoration: const InputDecoration(
                  labelText: "Category",
                ),
              ),

              const SizedBox(height: 10),

              TextFormField(
                controller: addressController,
                decoration: const InputDecoration(
                  labelText: "Address",
                ),
              ),

              const SizedBox(height: 10),

              TextFormField(
                controller: contactController,
                decoration: const InputDecoration(
                  labelText: "Contact Number",
                ),
              ),

              const SizedBox(height: 10),

              TextFormField(
                controller: descriptionController,
                decoration: const InputDecoration(
                  labelText: "Description",
                ),
                maxLines: 3,
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: updateListing,
                child: const Text("Update Listing"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}