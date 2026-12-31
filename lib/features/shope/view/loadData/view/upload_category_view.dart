import 'package:ecommerce_frontend/data/model/category.dart';
import 'package:ecommerce_frontend/features/shope/bloc/shope_bloc.dart';
import 'package:ecommerce_frontend/features/shope/bloc/shope_event.dart';
import 'package:ecommerce_frontend/features/shope/bloc/shope_state.dart';
import 'package:ecommerce_frontend/features/shope/view/loadData/widgets/upload_form.dart';
import 'package:ecommerce_frontend/features/shope/view/loadData/widgets/upload_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

class UploadCategoryView extends StatefulWidget {
  const UploadCategoryView({super.key});

  @override
  State<UploadCategoryView> createState() => _UploadCategoryViewState();
}

class _UploadCategoryViewState extends State<UploadCategoryView> {
  final _formKey = GlobalKey<FormState>();
  final _categoryNameCtrl = TextEditingController();
  final _categorydescCtrl = TextEditingController();
  String? _selectedParentId;
  bool _isActive = true;
  XFile? _image;

  @override
  void dispose() {
    _categoryNameCtrl.dispose();
    _categorydescCtrl.dispose();
    super.dispose();
  }

  Future<void> _selectImage() async {
    final picked = await pickUploadImage();
    if (picked != null && mounted) {
      setState(() {
        _image = picked;
      });
    }
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    if (_image == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a category image')),
      );
      return;
    }

    final category = CategoryModel(
      id: '',
      name: _categoryNameCtrl.text.trim(),
      description: _categorydescCtrl.text.trim(),
      image: const [],
      isActive: _isActive,
      parentId: _selectedParentId,
    );

    context.read<ShopeBloc>().add(
      CreateCategoryEvent(category: category, image: _image!),
    );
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
            title: const Text('Upload Categories'),
          ),
          body: SingleChildScrollView(
            padding: EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  UploadImageBox(
                    imageFile: _image,
                    title: 'Upload Category Icon / Image',
                    subtitle: 'Tap to select image (PNG, JPG)',
                    onTap: _selectImage,
                  ),
                  const SizedBox(height: 20),
                  const UploadSectionLabel('Category Name'),
                  UploadInputField(
                    controller: _categoryNameCtrl,
                    hint: 'Enter category name (e.g. Electronics, Fashion)',
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'Required' : null,
                  ),
                  const SizedBox(height: 16),
                  const UploadSectionLabel('Parent Category'),
                  const SizedBox(height: 8),

                  DropdownButtonFormField(
                    value: _selectedParentId,
                    isExpanded: true,
                    decoration: InputDecoration(
                      hintText: 'Select Parent Category',
                      prefixIcon: Icon(Icons.grid_view),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),

                    items: [
                      const DropdownMenuItem<String>(
                        value: null,
                        child: Text('None - Main Category'),
                      ),
                      ...state.categories
                          .where(
                            (category) =>
                                category.parentId == null && category.isActive,
                          )
                          .map((category) {
                            return DropdownMenuItem<String>(
                              value: category.id,
                              child: Text(category.name),
                            );
                          }),
                    ],
                    onChanged: (value) {
                      _selectedParentId = value;
                    },
                  ),
                  const SizedBox(height: 16),

                  const UploadSectionLabel('Description (Optional)'),
                  UploadInputField(
                    controller: _categorydescCtrl,
                    hint: 'Enter short category description...',
                    maxLines: 3,
                  ),
                  const SizedBox(height: 16),
                  UploadSwitchTile(
                    title: 'Is Active',
                    subtitle: 'Make this category visible in the app',
                    value: _isActive,
                    onChanged: (val) {
                      setState(() {
                        _isActive = val;
                      });
                    },
                  ),
                  const SizedBox(height: 16),

                  PrimaryUploadButton(
                    label: 'Upload Category',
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
