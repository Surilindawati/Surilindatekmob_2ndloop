import 'package:flutter/material.dart';

class ShopPage extends StatelessWidget {
  const ShopPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    "Shop",
                    style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                  ),
                  Icon(Icons.notifications_none, color: Colors.black54),
                ],
              ),
            ),

            // Search bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: TextField(
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.search, color: Colors.grey),
                  hintText: "Cari produk",
                  filled: true,
                  fillColor: const Color.fromRGBO(166, 142, 115, 0.6),
                  contentPadding: const EdgeInsets.symmetric(vertical: 12),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Kategori cards
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                children: const [
                  CategoryCard(
                    imagePath: 'assets/images/sepatu.png',
                    label: 'Sepatu & Sandal',
                  ),
                  CategoryCard(
                    imagePath: 'assets/images/pakaian.png',
                    label: 'Pakaian',
                  ),
                  CategoryCard(
                    imagePath: 'assets/images/elektronik.png',
                    label: 'Elektronik',
                  ),
                  CategoryCard(
                    imagePath: 'assets/images/dekorasi.png',
                    label: 'Dekorasi',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      // Footer / Bottom Nav Bar 
      bottomNavigationBar: Container(
        height: 70,
        margin: const EdgeInsets.fromLTRB(25, 0, 25, 20),
        decoration: BoxDecoration(
          color: const Color.fromRGBO(166, 142, 115, 0.9),
          borderRadius: BorderRadius.circular(50),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: const [
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.home, color: Colors.white),
                Text("Home", style: TextStyle(color: Colors.white, fontSize: 12)),
              ],
            ),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.shopping_cart, color: Color.fromRGBO(129, 120, 120, 1)),
                Text("Shop", style: TextStyle(color: Color.fromRGBO(129, 120, 120, 1), fontSize: 12)),
              ],
            ),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.store, color: Colors.white),
                Text("Seller", style: TextStyle(color: Colors.white, fontSize: 12)),
              ],
            ),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.person, color: Colors.white),
                Text("Profil", style: TextStyle(color: Colors.white, fontSize: 12)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class CategoryCard extends StatelessWidget {
  final String imagePath;
  final String label;

  const CategoryCard({super.key, required this.imagePath, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 120,
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        image: DecorationImage(
          image: AssetImage(imagePath),
          fit: BoxFit.cover,
        ),
      ),
      alignment: Alignment.bottomLeft,
      padding: const EdgeInsets.all(12),
      child: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.bold,
          shadows: [
            Shadow(color: Color.fromARGB(137, 199, 199, 199), offset: Offset(1, 1), blurRadius: 2)
          ],
        ),
      ),
    );
  }
}
