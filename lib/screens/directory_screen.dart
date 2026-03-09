import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/listing_provider.dart';
import '../widgets/listing_card.dart';
import 'add_listing_screen.dart';

class DirectoryScreen extends StatefulWidget {
  const DirectoryScreen({super.key});

  @override
  State<DirectoryScreen> createState() => _DirectoryScreenState();
}

class _DirectoryScreenState extends State<DirectoryScreen> {

  final searchController = TextEditingController();

  String selectedCategory = "All";

  final categories = [
    "All",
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

    final provider = Provider.of<ListingProvider>(context);

    var listings = provider.listings.where((listing) {

      final matchesSearch = listing.name
          .toLowerCase()
          .contains(searchController.text.toLowerCase());

      final matchesCategory =
          selectedCategory == "All" || listing.category == selectedCategory;

      return matchesSearch && matchesCategory;

    }).toList();

    return Scaffold(

      appBar: AppBar(
        title: const Text("Directory"),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {

          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const AddListingScreen(),
            ),
          );

        },
        child: const Icon(Icons.add),
      ),

      body: Padding(
        padding: const EdgeInsets.all(12),

        child: Column(
          children: [

            /// SEARCH BAR
            TextField(
              controller: searchController,
              decoration: InputDecoration(
                hintText: "Search for service",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onChanged: (value) {
                setState(() {});
              },
            ),

            const SizedBox(height: 15),

            /// CATEGORY FILTER
            SizedBox(
              height: 40,

              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,

                itemBuilder: (context, index) {

                  final category = categories[index];

                  final isSelected = selectedCategory == category;

                  return Padding(
                    padding: const EdgeInsets.only(right: 8),

                    child: ChoiceChip(
                      label: Text(category),
                      selected: isSelected,

                      onSelected: (value) {

                        setState(() {
                          selectedCategory = category;
                        });

                      },
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 20),

            /// LISTINGS
            Expanded(

              child: listings.isEmpty
                  ? const Center(
                      child: Text("No places found"),
                    )
                  : ListView.builder(

                      itemCount: listings.length,

                      itemBuilder: (context, index) {

                        final listing = listings[index];

                        return ListingCard(
                          listing: listing,
                          onTap: () {},
                        );

                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}