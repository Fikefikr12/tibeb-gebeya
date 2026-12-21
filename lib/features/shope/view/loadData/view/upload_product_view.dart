import 'package:ecommerce_frontend/data/model/product_model.dart';
import 'package:ecommerce_frontend/features/shope/bloc/shope_bloc.dart';
import 'package:ecommerce_frontend/features/shope/bloc/shope_event.dart';
import 'package:ecommerce_frontend/features/shope/bloc/shope_state.dart';
import 'package:ecommerce_frontend/features/shope/view/loadData/widgets/upload_form.dart';
import 'package:ecommerce_frontend/features/shope/view/loadData/widgets/upload_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

class UploadProductView extends StatefulWidget {
  const UploadProductView({super.key});

  @override
  State<UploadProductView> createState() => _UploadProductViewState();
}

class _UploadProductViewState extends State<UploadProductView> {
  final _formCtrl = GlobalKey<FormState>();
  final _formKey = GlobalKey<FormState>();
  final _titleCtrl = TextEditingController();
  final _categoryCtrl = TextEditingController();
  final _brandCtrl = TextEditingController();
  final _priceCtrl = TextEditingController();
  final _salePriceCtrl = TextEditingController();
  final _stockCtrl = TextEditingController();
  final _skuCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  XFile? _thumbnail;

  Future<void> _selectThumbnail() async {
    final picked = await pickUploadImage();

    if (picked != null && mounted) {
      setState(() {
        _thumbnail = picked;
      });
    }
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    final title = _titleCtrl.text.trim();
    final product = Product(
      id: '',
      name: title,
      title: title,
      category: _categoryCtrl.text.trim(),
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
    _categoryCtrl.dispose();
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
                  const UploadSectionLabel('Product Title'),
                  UploadInputField(
                    controller: _titleCtrl,
                    hint: 'e.g. Wireless Noise-Canceling Earbuds Pro',
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'Required' : null,
                  ),
                  const SizedBox(height: 14),
                  const UploadSectionLabel('Category'),
                  UploadInputField(
                    controller: _categoryCtrl,
                    hint: 'Select or enter category (e.g. Electronics)',
                    prefixIcon: const Icon(
                      Icons.grid_view_outlined,
                      color: Color(0xFF2563EB),
                    ),
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'Required' : null,
                  ),
                  const SizedBox(height: 14),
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
