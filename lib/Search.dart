import 'package:flutter/material.dart';

class Search extends StatefulWidget {
  const Search({super.key});

  @override
  State<Search> createState() => _SearchState();
}

class _SearchState extends State<Search> {
  final TextEditingController _searchController = TextEditingController();

  final List<Map<String, String>> _phones = [
    {
      "name": "iPhone 15 Pro",
      "specs": "6.1\" Retina XDR, A17 Pro Chip, 8GB RAM, 256GB",
      "price": "SAR 4899",
    },
    {
      "name": "Galaxy S24 Ultra",
      "specs": "6.8\" AMOLED, Snapdragon 8 Gen 3, 12GB RAM, 256GB",
      "price": "SAR 4699",
    },
    {
      "name": "Pixel 8 Pro",
      "specs": "6.7\" OLED, Tensor G3, 12GB RAM, 128GB",
      "price": "SAR 3999",
    },
    {
      "name": "OnePlus 12",
      "specs": "6.7\" AMOLED, Snap 8 Gen 3, 16GB RAM, 512GB",
      "price": "SAR 3299",
    },
    {
      "name": "Xiaomi 14 Ultra",
      "specs": "6.73\" AMOLED, Snap 8 Gen 3, 16GB RAM, 512GB",
      "price": "SAR 3099",
    },
  ];

  String _searchText = "";

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      setState(() {
        _searchText = _searchController.text.toLowerCase();
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final filteredPhones = _phones
        .where(
          (p) =>
              p["name"]!.toLowerCase().contains(_searchText) ||
              p["specs"]!.toLowerCase().contains(_searchText),
        )
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Search Phones"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      backgroundColor: Colors.blue.shade50,
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search, color: Colors.blue),
                hintText: "Search smartphone...",
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(
                    color: Colors.blueAccent,
                    width: 2,
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: filteredPhones.isEmpty
                ? const Center(
                    child: Text(
                      "No results found",
                      style: TextStyle(color: Colors.grey),
                    ),
                  )
                : ListView.builder(
                    itemCount: filteredPhones.length,
                    itemBuilder: (context, index) {
                      final phone = filteredPhones[index];
                      return Card(
                        color: Colors.white,
                        elevation: 3,
                        margin: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: ListTile(
                          title: Text(
                            phone["name"]!,
                            style: const TextStyle(
                              color: Colors.blue,
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                          subtitle: Padding(
                            padding: const EdgeInsets.only(top: 6),
                            child: Text(phone["specs"]!),
                          ),
                          trailing: Text(
                            phone["price"]!,
                            style: const TextStyle(
                              color: Colors.indigo,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}
