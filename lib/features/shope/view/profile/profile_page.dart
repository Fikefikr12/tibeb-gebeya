import 'dart:typed_data';

import 'package:ecommerce_frontend/core/util/common/widgets/circular_image.dart';
import 'package:ecommerce_frontend/core/util/common/widgets/custom_appbar.dart';
import 'package:ecommerce_frontend/core/util/common/widgets/section_header.dart';
import 'package:ecommerce_frontend/features/login/views/login_page.dart';
import 'package:ecommerce_frontend/features/shope/bloc/shope_bloc.dart';
import 'package:ecommerce_frontend/features/shope/bloc/shope_event.dart';
import 'package:ecommerce_frontend/features/shope/bloc/shope_state.dart';
import 'package:ecommerce_frontend/features/shope/view/profile/widget/change_name.dart';
import 'package:ecommerce_frontend/features/shope/view/profile/widget/profile_menu.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:image_picker/image_picker.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final ImagePicker picker = ImagePicker();

  XFile? selectedImage;
  Uint8List? selectedImageBytes;

  Future<void> pickProfileImage(ImageSource source) async {
    try {
      final image = await picker.pickImage(
        source: source,
        imageQuality: 80,
        maxWidth: 800,
        maxHeight: 800,
      );

      if (image == null) return;

      final bytes = await image.readAsBytes();

      if (!mounted) return;
      if (image != null) {
        setState(() {
          selectedImage = image;
          selectedImageBytes = bytes;
        });
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Unable to select image: $e')));
    }
  }

  // Show Camera and Gallery options.
  void showProfileImageOptions() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade400,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Change Profile Photo',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: _imageOption(
                        icon: Icons.camera_alt_outlined,
                        title: 'Camera',
                        onTap: () {
                          Navigator.pop(sheetContext);
                          pickProfileImage(ImageSource.camera);
                        },
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: _imageOption(
                        icon: Icons.photo_library_outlined,
                        title: 'Gallery',
                        onTap: () {
                          Navigator.pop(sheetContext);
                          pickProfileImage(ImageSource.gallery);
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _imageOption({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 22),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            Icon(icon, size: 32),
            const SizedBox(height: 10),
            Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }

  // Upload selected image.
  void saveProfileImage() {
    final currentUser = context.read<ShopeBloc>().state.currentUser;

    if (currentUser == null ||
        currentUser.id == null ||
        selectedImage == null) {
      return;
    }

    context.read<ShopeBloc>().add(
      UpdateUserEvent(
        id: currentUser.id!,
        user: currentUser,
        imageFiles: [selectedImage!],
      ),
    );
  }

  // Display profile image.
  ImageProvider<Object> _getProfileImage(ShopeState state) {
    if (selectedImageBytes != null) {
      return MemoryImage(selectedImageBytes!);
    }

    final profileImages = state.currentUser?.profileImage;

    if (profileImages != null && profileImages.isNotEmpty) {
      return NetworkImage(profileImages.first);
    }

    return const AssetImage('assets/images/onbording/ep.jpg');
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ShopeBloc, ShopeState>(
      listener: (context, state) {
        // TODO: implement listener
      },
      builder: (context, state) {
        final user = state.currentUser;

        return Scaffold(
          appBar: CustomAppbar(title: Text("Profile"), showBackArrow: true),
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  // profile page screen
                  SizedBox(
                    width: double.infinity,
                    child: Column(
                      children: [
                        Stack(
                          alignment: Alignment.bottomRight,
                          children: [
                            GestureDetector(
                              onTap: state.isLoading
                                  ? null
                                  : showProfileImageOptions,
                              child: CircleAvatar(
                                radius: 58,
                                backgroundColor: Colors.grey.shade200,
                                backgroundImage: _getProfileImage(state),
                              ),
                            ),
                            Material(
                              color: Theme.of(context).colorScheme.primary,
                              shape: const CircleBorder(),
                              child: InkWell(
                                onTap: state.isLoading
                                    ? null
                                    : showProfileImageOptions,
                                customBorder: const CircleBorder(),
                                child: const Padding(
                                  padding: EdgeInsets.all(9),
                                  child: Icon(
                                    Icons.camera_alt,
                                    color: Colors.white,
                                    size: 20,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 12),
                        Text(
                          user?.name ?? 'Your Profile',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 12),
                        TextButton.icon(
                          onPressed: state.isLoading
                              ? null
                              : showProfileImageOptions,
                          icon: Icon(Icons.edit, size: 18),
                          label: Text("Change Profile Picture"),
                        ),

                        // preview action
                        if (selectedImage != null) ...[
                          const SizedBox(height: 8),
                          SizedBox(
                            width: 180,
                            child: ElevatedButton.icon(
                              onPressed: state.isLoading
                                  ? null
                                  : saveProfileImage,
                              icon: state.isLoading
                                  ? const SizedBox(
                                      width: 18,
                                      height: 18,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        color: Colors.white,
                                      ),
                                    )
                                  : const Icon(Icons.cloud_upload_outlined),
                              label: Text(
                                state.isLoading ? 'Saving...' : 'Save Photo',
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  SizedBox(height: 8),
                  Divider(),
                  SizedBox(height: 16),
                  SectionHeader(
                    title: "Profile Information",
                    ShowActionButton: false,
                  ),
                  SizedBox(height: 16),
                  ProfileMenu(
                    title: 'Name',
                    value: state.currentUser?.name ?? '',
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) {
                            return ChangeName();
                          },
                        ),
                      );
                    },
                  ),
                  ProfileMenu(
                    title: 'User Name',
                    value: state.currentUser?.username ?? '',
                    onPressed: () {},
                  ),

                  const SizedBox(height: 16),
                  const Divider(),
                  const SizedBox(height: 16),

                  /// Heading Personal Info
                  const SectionHeader(
                    title: 'Personal Information',
                    ShowActionButton: false,
                  ),
                  const SizedBox(height: 16),

                  ProfileMenu(
                    title: 'User ID',
                    value: state.currentUser?.id ?? '',
                    onPressed: () {},
                    icon: Icons.copy,
                  ),
                  ProfileMenu(
                    title: 'E-mail',
                    value: state.currentUser?.email ?? '',
                    onPressed: () {},
                  ),
                  ProfileMenu(
                    title: 'Phone Number',
                    value: state.currentUser?.phone ?? '',
                    onPressed: () {},
                  ),
                  ProfileMenu(title: 'Gender', value: 'Male', onPressed: () {}),
                  ProfileMenu(
                    title: 'Date of Birth',
                    value: '10 Oct, 1994',
                    onPressed: () {},
                  ),
                  Divider(),
                  SizedBox(height: 16),
                  Center(
                    child: TextButton(
                      onPressed: () async {
                        final currentUser = context
                            .read<ShopeBloc>()
                            .state
                            .currentUser;

                        if (currentUser == null) return;

                        context.read<ShopeBloc>().add(
                          DeleteUserEvent(id: currentUser.id!),
                        );

                        await FirebaseAuth.instance.signOut();

                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => LoginPage()),
                        );
                      },
                      child: Text(
                        'Delete Account',
                        style: TextStyle(color: Colors.red),
                      ),
                    ),
                  ),
                  SizedBox(height: 16),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
// rasun lebaljeraw kesmiset belay fkr yelem
