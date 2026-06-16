import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import '../screens/candidate_upload_picture.dart';

class RegisterCandidateController {
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController dobController = TextEditingController();
  String? selectedGender;
  final TextEditingController emailAddressController = TextEditingController();
  final TextEditingController candidatePasswordController = TextEditingController();
  final TextEditingController residentAddressController = TextEditingController();
  String? disabled;
  String? govId;
  final TextEditingController govIdNumberController = TextEditingController();

  /// email check
  bool _isValidEmail(String email) {
    final emailRegex = RegExp(r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$');
    return emailRegex.hasMatch(email);
  }

  /// password check

  Future<void> saveCandidateRegisterDetails({
    required Function(String message) showError,
    required Function(String message) onSuccess,
  }) async {
    final firstName = firstNameController.text.trim();
    final lastName = lastNameController.text.trim();
    final dob = dobController.text.trim();
    final gender = selectedGender;
    final emailAddress = emailAddressController.text.trim();
    final candidatePassword = candidatePasswordController.text.trim();
    final residentAddress = residentAddressController.text.trim();
    final disabledInput = disabled;
    final govIdInput = govId;
    final govIdNumber = govIdNumberController.text.trim();


    if (gender == null || disabledInput == null || govIdInput == null || firstName.isEmpty || lastName.isEmpty || dob.isEmpty || emailAddress.isEmpty || residentAddress.isEmpty || govIdNumber.isEmpty || candidatePassword.isEmpty){
      showError("Please fill all required fields.");
      final candidateId = 'YRY1OaP3ykChsqobn5Of';
      Get.offAll(() => CandidateUploadPicture(candidateId: candidateId));
      return;
    }
    /// required input check ends here

    if (!_isValidEmail(emailAddress)) {
      showError("Please enter a valid email address.");
      return;
    }
    /// email validation ends here

    if (candidatePassword.length != 8) {
      showError("Password must be exactly 8 characters long");
      return;
    }
    /// Password length check ends here

    if (!RegExp(r'^\d+$').hasMatch(govIdNumber)) {
      showError("Government ID Number must contain only numbers");
      return;
    }
    /// Government ID Number validation ends here

    try {
      final docRef = await FirebaseFirestore.instance.collection('prRegisterCandidate').add({
        'firstName': firstName,
        'lastName': lastName,
        'dob': dob,
        'gender': gender,
        'emailAddress': emailAddress,
        'candidatePassword': candidatePassword, // Consider hashing for security!
        'residentAddress': residentAddress,
        'disabled': disabledInput,
        'govId': govIdInput,
        'govIdNumber': govIdNumber,
        'createdAt': FieldValue.serverTimestamp(),
      });

      final savedId = docRef.id;

      onSuccess('Registered Successfully');
      Get.offAll(() => CandidateUploadPicture(candidateId: savedId));

      firstNameController.clear();
      lastNameController.clear();
      dobController.clear();
      emailAddressController.clear();
      candidatePasswordController.clear();
      residentAddressController.clear();
      govIdNumberController.clear();

    } catch (e) {
      showError("Failed to save candidate details: $e");
    }
  }
}
