import 'dart:io';
import 'dart:math';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../personalization/screens/candidate_main_dashboard.dart';

class UploadImageController extends GetxController {
  final ImagePicker _picker = ImagePicker();

  final Rxn<File> selectedImage = Rxn<File>();
  final RxBool isLoading = false.obs;

  /// PICK IMAGE FROM GALLERY OR CAMERA
  Future<void> pickImage(ImageSource source) async {
    try {
      isLoading.value = true;

      final XFile? picked = await _picker.pickImage(
        source: source,
        maxWidth: 1200,
        maxHeight: 1200,
        imageQuality: 80,
      );

      if (picked != null) {
        selectedImage.value = File(picked.path);
      }
    } catch (e) {
      Get.snackbar('Error', 'Image Pick Error: $e"');
    } finally {
      isLoading.value = false;
    }
  }

  /// REMOVE IMAGE
  void removeImage() {
    selectedImage.value = null;
  }

  /// SAVE IMAGE LOCALLY + STORE PATH IN FIRESTORE
  Future<bool> uploadAndSave(String candidateId) async {
    if (selectedImage.value == null){
      Get.offAll(() => CandidateMainDashboard(candidateId: 'YRY1OaP3ykChsqobn5Of',));
      return false;
    } /// return false;

    try {
      isLoading.value = true;

      final file = selectedImage.value!;

      ///Get app document directory
      final Directory appDir = await getApplicationDocumentsDirectory();

      ///Create folder "candidate_picture"
      final Directory imageDir =
      Directory('${appDir.path}/candidate_picture');

      if (!await imageDir.exists()) {
        await imageDir.create(recursive: true);
      }

      ///Generate file name
      final fileName =
          '${candidateId}_${DateTime.now().millisecondsSinceEpoch}_${Random().nextInt(9999)}.jpg';

      ///Final file path
      final File savedImage =
      File('${imageDir.path}/$fileName');

      ///Copy image to this folder
      await file.copy(savedImage.path);

      ///Save path in Firestore
      await FirebaseFirestore.instance
          .collection('prRegisterCandidate')
          .doc(candidateId)
          .update({
        'picture': savedImage.path,
        'pictureName': fileName,
      });

      return true;
    } catch (e) {
      Get.snackbar("Error", e.toString());
      return false;
    } finally {
      isLoading.value = false;
    }
  }
}
