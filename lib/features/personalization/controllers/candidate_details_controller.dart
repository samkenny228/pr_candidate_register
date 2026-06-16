import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class CandidateDashboardController extends GetxController {
  final String candidateId;

  CandidateDashboardController(this.candidateId);

  final Rxn<Map<String, dynamic>> candidate = Rxn();
  final RxBool isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    fetchCandidate();
  }

  Future<void> fetchCandidate() async {
    try {
      isLoading.value = true;

      final doc = await FirebaseFirestore.instance
          .collection('prRegisterCandidate')
          .doc(candidateId)
          .get();

      if (doc.exists) {
        candidate.value = doc.data();
      }
    } catch (e) {
      Get.snackbar("Error", "Failed to load candidate data");
    } finally {
      isLoading.value = false;
    }
  }
}
