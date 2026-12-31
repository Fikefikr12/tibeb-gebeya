import 'package:ecommerce_frontend/features/shope/bloc/shope_state.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

const Color kUploadBgColor = Color(0xFFF6F5FB);

Future<XFile?> pickUploadImage() async {
  return ImagePicker().pickImage(source: ImageSource.gallery, imageQuality: 85);
}

void listenToUploadState(BuildContext context, ShopeState state) {
  if (state.errorMessage != null && state.errorMessage!.isNotEmpty) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(state.errorMessage!)));
  } else if (!state.isLoading &&
      state.message != null &&
      state.message!.isNotEmpty) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(state.message!)));
  }
}
