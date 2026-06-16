import 'dart:io';
import 'package:default_theme/features/authentication/screens/widgets/RegisterCandidateAppBar.dart';
import 'package:default_theme/utils/contants/colors.dart';
import 'package:default_theme/utils/contants/size.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:get/get.dart';
import '../../../utils/upload_picture/upload_image_bottom_sheet.dart';
import '../../personalization/screens/candidate_main_dashboard.dart';
import '../controllers/candidate_upload_image_controller.dart';// adjust import path

class CandidateUploadPicture extends StatefulWidget {
  final String candidateId;
  const CandidateUploadPicture({
    super.key,
    required this.candidateId,
  });

  @override
  State<CandidateUploadPicture> createState() => _CandidateUploadPictureState();
}

class _CandidateUploadPictureState extends State<CandidateUploadPicture> {
  // Use GetX controller
  final UploadImageController imageController = Get.put(UploadImageController());

  bool isChecked = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const RegisterCandidateAppBar(title: 'Upload Picture'),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            const SizedBox(height: 70),

            /// Upload Picture Box (reactive)
            Center(
              child: Column(
                children: [
                  // Observe selectedImage with Obx
                  Obx(() {
                    final File? file = imageController.selectedImage.value;
                    return GestureDetector(
                      onTap: (){
                        ImageSourceSheet.show(context);
                      }, // tap container to pick
                      child: Container(
                        width: 200,
                        height: 200,
                        decoration: BoxDecoration(
                          color: file == null ? TColors.grey : Colors.transparent,
                          borderRadius: BorderRadius.circular(TSizes.cardRadiusMd),
                          image: file != null
                              ? DecorationImage(
                            image: FileImage(file),
                            fit: BoxFit.cover,
                          )
                              : null,
                        ),
                        child: file == null
                            ? const Padding(
                          padding: EdgeInsets.all(TSizes.defaultSpace),
                          child: Icon(
                            Iconsax.user,
                            size: 150,
                          ),
                        )
                            : null,
                      ),
                    );
                  }),

                  const SizedBox(height: 20),

                  SizedBox(
                    width: 200,
                    child: ElevatedButton(
                      onPressed: (){
                        ImageSourceSheet.show(context);
                      },
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 8),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        minimumSize: const Size(0, 0),
                      ),
                      child: Obx(() {
                        final bool picking = imageController.isLoading.value;
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(picking ? 'Picking...' : 'Upload Picture'),
                            const SizedBox(width: 8),
                            picking ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2)) : const Icon(Iconsax.picture_frame),
                          ],
                        );
                      }),
                    ),
                  ),
                ],
              ),
            ),

            // small controlled space
            const Spacer(flex: 1),

            /// Checkbox
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Checkbox(
                  value: isChecked,
                  onChanged: (value) {
                    setState(() {
                      isChecked = value!;
                    });
                  },
                ),
                const Flexible(
                  child: Text('I agree to the Terms & Conditions'),
                ),
              ],
            ),

            const SizedBox(height: 20),

            /// Continue Button (disabled until checked)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: isChecked
                    ? () async {
                  bool success =  await imageController.uploadAndSave(widget.candidateId);

                  if (success) {
                    Get.offAll(() => CandidateMainDashboard(candidateId: widget.candidateId,));
                  } else {
                    Get.snackbar("Error", "Image upload failed");
                  }

                }
                    : null,
                child: const Text("Continue"),
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
