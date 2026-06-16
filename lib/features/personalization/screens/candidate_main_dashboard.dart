import 'package:default_theme/utils/contants/colors.dart';
import 'package:default_theme/utils/contants/size.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'dart:io';
import '../../authentication/screens/widgets/RegisterCandidateAppBar.dart';
import '../controllers/candidate_details_controller.dart';

class CandidateMainDashboard extends StatelessWidget {
  final String candidateId;

  const CandidateMainDashboard({
    super.key,
    required this.candidateId,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(CandidateDashboardController(candidateId));

    return Scaffold(
      appBar: const RegisterCandidateAppBar(title: 'Profile Details'),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        final data = controller.candidate.value;

        if (data == null) {
          return const Center(child: Text("No candidate data found"));
        }

        final String imagePath = data['picture'] ?? '';
        final File imageFile = File(imagePath);

        return Padding(
          padding: const EdgeInsets.all(TSizes.defaultSpace),
          child: Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: imagePath.isNotEmpty && imageFile.existsSync()
                          ? Image.file(
                        imageFile,
                        fit: BoxFit.cover,
                        // If it exists but fails to render (corrupt file)
                        errorBuilder: (context, error, stackTrace) => const Icon(Icons.broken_image),
                      )
                          : const Icon(Icons.person, size: 50, color: Colors.grey),
                    ),
                  ),
                  SizedBox(width: TSizes.spaceBtwItems,),
                  Icon(Iconsax.edit)
                ],
              ),

              SizedBox(height: TSizes.defaultSpace,),

              Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        style: Theme.of(context).textTheme.titleLarge,
                          'Full Name',
                      ),
                      Icon(Iconsax.edit),
                    ]
                  ),

                  SizedBox(height: 5,),
                  Container(
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                      color: TColors.grey,
                    ),
                    width: double.infinity,
                    height: 50,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 13, left: 13,),
                      child: Text(
                        style: Theme.of(context).textTheme.bodyMedium,
                          'Akindele Samuel',
                      ),
                    ),
                  )
                ],
              ),


            ],
          ),

        );
      }),
    );
  }
}