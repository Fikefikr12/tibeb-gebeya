import 'package:ecommerce_frontend/data/model/product_model.dart';
import 'package:ecommerce_frontend/features/shope/bloc/shope_bloc.dart';
import 'package:ecommerce_frontend/features/shope/bloc/shope_event.dart';
import 'package:ecommerce_frontend/features/shope/bloc/shope_state.dart';
import 'package:ecommerce_frontend/features/shope/view/loadData/widgets/upload_form.dart';
import 'package:ecommerce_frontend/features/shope/view/loadData/widgets/upload_helper.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

class UploadProductView extends StatefulWidget {
  const UploadProductView({super.key});

  @override
  State<UploadProductView> createState() => _UploadProductViewState();
}

class _UploadProductViewState extends State<UploadProductView> {
  final _formKey = GlobalKey<FormState>();
  final _titleCtrl = TextEditingController();
  final _nameCtrl = TextEditingController();
  final _brandCtrl = TextEditingController();
  final _priceCtrl = TextEditingController();
  final _salePriceCtrl = TextEditingController();
  final _stockCtrl = TextEditingController();
  final _skuCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  XFile? _thumbnail;
  final List<XFile> _galleryImages = [];
  String? _selectedMainCategoryId;
  String? _selectedSubCategoryId;

  Future<void> _selectThumbnail() async {
    final picked = await pickUploadImage();

    if (picked != null && mounted) {
      setState(() {
        _thumbnail = picked;
      });
    }
  }

  Future<void> _selectGalleryImages() async {
    final picked = await ImagePicker().pickMultiImage(imageQuality: 85);
    if (picked.isNotEmpty && mounted) {
      setState(() {
        _galleryImages.addAll(picked);
      });
    }
  }

  void _removeGalleryImage(int index) {
    setState(() {
      _galleryImages.removeAt(index);
    });
  }

  void _submit() {
    if (_thumbnail == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a main product thumbnail')),
      );
      return;
    }

    if (!_formKey.currentState!.validate()) return;

    // Use the selected subcategory ID when available.
    // Otherwise, use the main category ID.
    final selectedCategoryId =
        _selectedSubCategoryId ?? _selectedMainCategoryId;

    if (selectedCategoryId == null) return;

    final product = Product(
      id: '',
      name: _nameCtrl.text.trim(),
      title: _titleCtrl.text.trim(),
      category: selectedCategoryId,
      brand: _brandCtrl.text.trim(),
      price: double.tryParse(_priceCtrl.text.trim()) ?? 0,
      salePrice: double.tryParse(_salePriceCtrl.text.trim()) ?? 0,
      stock: int.tryParse(_stockCtrl.text.trim()) ?? 0,
      sku: _skuCtrl.text.trim(),
      description: _descCtrl.text.trim(),
    );
    context.read<ShopeBloc>().add(
      CreateProductEvent(product: product, image: _thumbnail),
    );
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _nameCtrl.dispose();
    _brandCtrl.dispose();
    _priceCtrl.dispose();
    _salePriceCtrl.dispose();
    _stockCtrl.dispose();
    _skuCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ShopeBloc, ShopeState>(
      listener: listenToUploadState,
      builder: (context, state) {
        final categories = state.categories.where(
          (category) => category.parentId == null,
        );
        final mainCategories = state.categories
            .where((category) => category.parentId == null && category.isActive)
            .toList();

        final subCategories = state.categories
            .where(
              (category) =>
                  category.parentId == _selectedMainCategoryId &&
                  category.isActive,
            )
            .toList();

        return Scaffold(
          appBar: AppBar(
            backgroundColor: kUploadBgColor,
            elevation: 0,
            title: const Text('Upload Product'),
          ),
          body: SingleChildScrollView(
            padding: EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Product Images',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),

                  UploadImageBox(
                    imageFile: _thumbnail,
                    title: 'Main Thumbnail',
                    subtitle: 'Tap to select product photo',
                    onTap: _selectThumbnail,
                  ),
                  const SizedBox(height: 16),
                  const UploadSectionLabel('Product Name'),
                  UploadInputField(
                    controller: _nameCtrl,
                    hint: 'e.g. Wireless Noise-Canceling Earbuds Pro',
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'Required' : null,
                  ),

                  const SizedBox(height: 16),
                  const UploadSectionLabel('Product Title'),
                  const SizedBox(height: 14),

                  UploadInputField(
                    controller: _titleCtrl,
                    hint: 'e.g. Wireless Noise-Canceling Earbuds Pro',
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'Required' : null,
                  ),
                  const SizedBox(height: 14),
                  const UploadSectionLabel('Category'),
                  DropdownButtonFormField<String>(
                    value: _selectedMainCategoryId,
                    isExpanded: true,
                    decoration: InputDecoration(
                      hintText: 'Select Product Category',
                      prefixIcon: Icon(Icons.grid_view_outlined),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),

                    items: mainCategories.map((category) {
                      return DropdownMenuItem<String>(
                        value: category.id,
                        child: Text(category.name),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        _selectedMainCategoryId = value;
                      });
                    },
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please select a main category';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 14),

                  const UploadSectionLabel('Subcategory'),
                  const SizedBox(height: 8),
                  DropdownButtonFormField(
                    value: _selectedSubCategoryId,
                    isExpanded: true,
                    decoration: InputDecoration(
                      hintText: _selectedMainCategoryId == null
                          ? 'Select a main bategory first'
                          : subCategories.isEmpty
                          ? 'No subcategories awailable'
                          : 'Select SubCategory',
                      prefixIcon: Icon(Icons.account_tree_outlined),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),

                    items: subCategories.map((category) {
                      return DropdownMenuItem<String>(
                        value: category.id,
                        child: Text(category.name),
                      );
                    }).toList(),
                    onChanged: (value) {
                      subCategories.isEmpty
                          ? null
                          : setState(() {
                              _selectedSubCategoryId = value;
                            });
                    },
                    validator: (value) {
                      // A subcategory is required only when the selected
                      // main category has available subcategories.
                      if (subCategories.isNotEmpty &&
                          (value == null || value.isEmpty)) {
                        return 'Please select a subcategory';
                      }
                      return null;
                    },
                  ),
                  const UploadSectionLabel('Brand'),
                  UploadInputField(
                    controller: _brandCtrl,
                    hint: 'Select or enter brand (e.g. Nova Tech)',
                    prefixIcon: const Icon(
                      Icons.bookmark_border,
                      color: Color(0xFF2563EB),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            UploadSectionLabel('Price (ETB)'),
                            UploadInputField(
                              controller: _priceCtrl,
                              hint: 'e.g. 2500',
                              keyboardType: TextInputType.number,
                              validator: (v) => (v == null || v.trim().isEmpty)
                                  ? 'Required'
                                  : null,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const UploadSectionLabel('Sale Price (ETB)'),
                            UploadInputField(
                              controller: _salePriceCtrl,
                              hint: 'e.g. 2100',
                              keyboardType: TextInputType.number,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const UploadSectionLabel('Stock'),
                            UploadInputField(
                              controller: _stockCtrl,
                              hint: 'e.g. 20',
                              keyboardType: TextInputType.number,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const UploadSectionLabel('SKU'),
                            UploadInputField(
                              controller: _skuCtrl,
                              hint: 'e.g. SKU-EAR-001',
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  const UploadSectionLabel('Description'),
                  UploadInputField(
                    controller: _descCtrl,
                    hint: 'Enter product description and specifications...',
                    maxLines: 3,
                  ),
                  const SizedBox(height: 24),
                  PrimaryUploadButton(
                    label: 'Upload Product',
                    isLoading: state.isLoading,
                    onPressed: _submit,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
