import 'package:ecommerce_frontend/data/model/banner.dart';
import 'package:ecommerce_frontend/features/shope/bloc/shope_bloc.dart';
import 'package:ecommerce_frontend/features/shope/bloc/shope_event.dart';
import 'package:ecommerce_frontend/features/shope/bloc/shope_state.dart';
import 'package:ecommerce_frontend/features/shope/view/loadData/widgets/upload_form.dart';
import 'package:ecommerce_frontend/features/shope/view/loadData/widgets/upload_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

class UploadBannerView extends StatefulWidget {
  const UploadBannerView({super.key});

  @override
  State<UploadBannerView> createState() => _UploadBannerViewState();
}

class _UploadBannerViewState extends State<UploadBannerView> {
  static const List<String> _targetScreens = [
    'cart',
    'checkout',
    'favorites',
    'settings',
  ];
  String _selectedTarget = 'cart';
  bool _isActive = true;
  XFile? _image;

  Future<void> _selectImage() async {
    final picked = await pickUploadImage();
    if (picked != null && mounted) {
      setState(() => _image = picked);
    }
  }

  void _submit() {
    if (_image == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a banner image')),
      );
      return;
    }

    final now = DateTime.now();
    final banner = BannerModel(
      id: '',
      imageUrl: '',
      isActive: _isActive,
      targetScreen: _selectedTarget,
      createdAt: now,
      updatedAt: now,
    );

    context.read<ShopeBloc>().add(
      CreateBannerEvent(banner: banner, image: _image!),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ShopeBloc, ShopeState>(
      listener: (context, state) {
        if (!state.isLoading &&
            state.errorMessage == null &&
            state.selectedBanner != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Banner uploaded successfully')),
          );
          Navigator.of(context).pop(state.selectedBanner);
        } else if (!state.isLoading && state.errorMessage != null) {}
      },
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            backgroundColor: kUploadBgColor,
            elevation: 0,
            title: Text('Upload Banners'),
          ),
          body: SingleChildScrollView(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const UploadSectionLabel('Banner Image'),
                UploadImageBox(
                  imageFile: _image,
                  title: 'Upload Banner Image',
                  subtitle: 'Recommended ratio: full width x 170 px (PNG, JPG)',
                  height: 170,
                  onTap: _selectImage,
                ),
                const SizedBox(height: 20),
                const UploadSectionLabel('Target Screen'),
                DropdownButtonFormField(
                  value: _selectedTarget,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 14,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Color(0xFFD1D5DB)),
                    ),
                  ),
                  items: _targetScreens
                      .map(
                        (screen) => DropdownMenuItem(
                          value: screen,
                          child: Text(screen),
                        ),
                      )
                      .toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() {
                        _selectedTarget = value;
                      });
                    }
                  },
                ),
                const SizedBox(height: 6),
                const Text(
                  'Matches ImageSlider routes: cart, checkout, favorites, settings',
                  style: TextStyle(fontSize: 12, color: Color(0xFF6B7280)),
                ),
                const SizedBox(height: 18),
                UploadSwitchTile(
                  title: 'Is Active',
                  subtitle: 'Show this banner on the home screen carousel',
                  value: _isActive,
                  onChanged: (val) => setState(() => _isActive = val),
                ),
                const SizedBox(height: 28),
                PrimaryUploadButton(
                  label: 'Upload Banner',
                  isLoading: state.isLoading,
                  onPressed: _submit,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
