import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:get/get.dart';
import '../../features/authentication/controllers/candidate_upload_image_controller.dart';

class ImageSourceSheet {
  static void show(BuildContext context) {
    final UploadImageController imageController = Get.find<UploadImageController>();

    showModalBottomSheet(
      context: context,
      builder: (_) {
        return SafeArea(
          child: Wrap(
            children: [
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: const Text('Choose from Gallery'),
                onTap: () {
                  Navigator.pop(context);
                  imageController.pickImage(ImageSource.gallery);
                },
              ),
              ListTile(
                leading: const Icon(Icons.camera_alt),
                title: const Text('Take a Photo'),
                onTap: () {
                  Navigator.pop(context);
                  imageController.pickImage(ImageSource.camera);
                },
              ),

              if (imageController.selectedImage.value != null)
                ListTile(
                  leading: const Icon(Icons.delete),
                  title: const Text('Remove Photo'),
                  onTap: () {
                    Navigator.pop(context);
                    imageController.removeImage();
                  },
                ),
            ],
          ),
        );
      },
    );
  }
}