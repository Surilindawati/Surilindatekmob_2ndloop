import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class SellerPage extends StatefulWidget {
  const SellerPage({super.key});

  @override
  State<SellerPage> createState() => _SellerState();
}

class _SellerState extends State<SellerPage> {
  String selectedCategory = 'Elektronik';
  final TextEditingController nameController = TextEditingController();
  final TextEditingController priceController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();

  final ImagePicker _picker = ImagePicker();
  final List<XFile?> _images = List<XFile?>.filled(4, null, growable: false);

  final List<String> categories = [
    'Elektronik',
    'Fashion',
    'Makanan',
    'Kendaraan',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _sectionTitle('Foto'),
            Row(
              children: List.generate(4, (i) => _buildPhotoBox(i)),
            ),
            const SizedBox(height: 24),
            _sectionTitle('Kategori'),
            _buildCategoryDropdown(),
            const SizedBox(height: 24),
            _sectionTitle('Nama Produk'),
            _buildTextField(controller: nameController, hintText: 'Tambahkan nama produk'),
            const SizedBox(height: 24),
            _sectionTitle('Harga'),
            _buildTextField(
              controller: priceController,
              hintText: 'Tambahkan harga',
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 24),
            _sectionTitle('Alamat'),
            _buildTextField(controller: addressController, hintText: 'Tambahkan alamat'),
            const SizedBox(height: 24),
            _sectionTitle('Deskripsi'),
            _buildTextField(
              controller: descriptionController,
              hintText: 'Tambahkan deskripsi',
              maxLines: 5,
            ),
            const SizedBox(height: 40),
            _buildNextButton(),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  AppBar _buildAppBar() => AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Seller',
                style: TextStyle(
                    color: Colors.black,
                    fontSize: 20,
                    fontWeight: FontWeight.bold)),
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                  color: Colors.grey[200], shape: BoxShape.circle),
              child: IconButton(
                padding: EdgeInsets.zero,
                icon: const Icon(Icons.close, size: 18, color: Colors.black),
                onPressed: () => Navigator.pop(context),
              ),
            ),
          ],
        ),
      );

  Widget _buildPhotoBox(int index) {
    final img = _images[index];
    return Expanded(
      child: GestureDetector(
        onTap: () => _pickImage(index),
        child: AspectRatio(
          aspectRatio: 1,
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 4),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.black),
            ),
            child: Stack(
              fit: StackFit.expand,
              children: [
                if (img != null)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: kIsWeb
                        ? Image.network(img.path, fit: BoxFit.cover)
                        : Image.file(File(img.path), fit: BoxFit.cover),
                  ),
                if (img == null)
                  Icon(Icons.add_circle_outline,
                      color: Colors.grey[400], size: 28),
                if (img != null)
                  Positioned(
                    top: 4,
                    right: 4,
                    child: GestureDetector(
                      onTap: () => setState(() => _images[index] = null),
                      child: Container(
                        decoration: const BoxDecoration(
                          color: Colors.black54,
                          shape: BoxShape.circle,
                        ),
                        padding: const EdgeInsets.all(4),
                        child: const Icon(Icons.close, size: 16, color: Colors.white),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _pickImage(int index) async {
    final XFile? picked = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
    );
    if (picked != null) {
      setState(() => _images[index] = picked);
    }
  }

  Widget _sectionTitle(String t) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(t,
              style: const TextStyle(
                  fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black)),
          const SizedBox(height: 16),
        ],
      );

  Widget _buildCategoryDropdown() => Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.black),
        ),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            value: selectedCategory,
            isExpanded: true,
            items: categories
                .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                .toList(),
            onChanged: (v) => setState(() => selectedCategory = v!),
          ),
        ),
      );

  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
    int maxLines = 1,
    TextInputType keyboardType = TextInputType.text,
  }) =>
      Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(.05),
                blurRadius: 4,
                offset: const Offset(0, 2)),
          ],
        ),
        child: TextField(
          controller: controller,
          maxLines: maxLines,
          keyboardType: keyboardType,
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: TextStyle(color: Colors.grey[400], fontSize: 14),
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Colors.black)),
            enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Colors.black)),
            focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.brown[300]!, width: 2)),
            contentPadding: EdgeInsets.symmetric(
              horizontal: 16,
              vertical: maxLines > 1 ? 16 : 14,
            ),
          ),
        ),
      );

  Widget _buildNextButton() => SizedBox(
        width: double.infinity,
        height: 56,
        child: ElevatedButton(
          onPressed: _handleNextButton,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.brown[300],
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
            elevation: 0,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Text('Next',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600)),
              SizedBox(width: 8),
              Icon(Icons.arrow_forward, color: Colors.white, size: 18),
            ],
          ),
        ),
      );

  void _handleNextButton() {
    if (_images.every((img) => img == null)) return _showSnack('Minimal satu foto produk harus dipilih');
    if (nameController.text.isEmpty) return _showSnack('Nama produk harus diisi');
    if (priceController.text.isEmpty) return _showSnack('Harga harus diisi');
    if (addressController.text.isEmpty) return _showSnack('Alamat harus diisi');

    print('Nama      : ${nameController.text}');
    print('Harga     : ${priceController.text}');
    print('Alamat    : ${addressController.text}');
    print('Kategori  : $selectedCategory');
    print('Deskripsi : ${descriptionController.text}');
    print('Foto dipilih: ${_images.where((e) => e != null).length}');

    _showSnack('Data berhasil disimpan!');
  }

  void _showSnack(String msg) =>
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));

  @override
  void dispose() {
    nameController.dispose();
    priceController.dispose();
    addressController.dispose();
    descriptionController.dispose();
    super.dispose();
  }
}
