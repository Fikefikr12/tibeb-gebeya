import 'package:ecommerce_frontend/core/util/common/widgets/custom_appbar.dart';
import 'package:ecommerce_frontend/features/shope/bloc/shope_bloc.dart';
import 'package:ecommerce_frontend/features/shope/bloc/shope_event.dart';
import 'package:ecommerce_frontend/features/shope/bloc/shope_state.dart';
import 'package:ecommerce_frontend/features/shope/view/loadData/widgets/upload_form.dart';
import 'package:ecommerce_frontend/features/shope/view/loadData/widgets/upload_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

class UploadBrandView extends StatefulWidget {
  const UploadBrandView({super.key});

  @override
  State<UploadBrandView> createState() => _UploadBrandViewState();
}

class _UploadBrandViewState extends State<UploadBrandView> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  bool _isFeatured = true;
  XFile? _image;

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

    context.read<ShopeBloc>().add(
      CreateBrandEvent(
        name: _nameCtrl.text.trim(),
        isFeatured: _isFeatured,
        image: _image,
      ),
    );
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ShopeBloc, ShopeState>(
      listener: (context, state) {
        // TODO: implement listener
      },
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            backgroundColor: kUploadBgColor,
            elevation: 0,
            title: const Text('Upload Brand'),
          ),
          body: SingleChildScrollView(
            padding: EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Brand Details',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 14),
                  const UploadSectionLabel('Brand Logo'),
                  Center(
                    child: SizedBox(
                      width: 190,
                      child: UploadImageBox(
                        imageFile: _image,
                        title: 'Upload Brand Logo',
                        subtitle: 'JPG, PNG up to 2MB',
                        onTap: _selectImage,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  const UploadSectionLabel('Brand Name'),
                  UploadInputField(
                    controller: _nameCtrl,
                    hint: 'Enter brand name (e.g. Nova Tech)',
                    prefixIcon: const Icon(
                      Icons.local_offer_outlined,
                      color: Color(0xFF2563EB),
                    ),
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'Required' : null,
                  ),
                  const SizedBox(height: 18),
                  UploadSwitchTile(
                    title: 'Featured Brand',
                    subtitle:
                        'Show this brand on the home screen featured section',
                    value: _isFeatured,
                    onChanged: (val) => setState(() => _isFeatured = val),
                  ),
                  const SizedBox(height: 28),
                  PrimaryUploadButton(
                    label: 'Upload Brand',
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
