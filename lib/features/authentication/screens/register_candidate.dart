import 'package:default_theme/features/authentication/screens/widgets/RegisterCandidateAppBar.dart';
import 'package:default_theme/utils/contants/size.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import '../../../utils/message/success_message.dart';
import '../controllers/register_candidate_controller.dart';
import '../../../utils/message/error_message.dart';


class RegisterCandidate extends StatefulWidget {
  const RegisterCandidate({super.key});

  @override
  State<RegisterCandidate> createState() => _RegisterCandidateState();
}

class _RegisterCandidateState extends State<RegisterCandidate> {
  bool _obscurePassword = true;
  final registerCandidateController = RegisterCandidateController();

  void _showTopError(String message) {
    TopErrorMessage.show(context, message);
  }

  void _showTopSuccess(String message){
    TopSuccessMessage.show(context, message);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: const RegisterCandidateAppBar(title: 'Register Candidate',),

        /// AppBar End
        body: SingleChildScrollView(
          child: Form(
              child: Padding(
                padding: const EdgeInsets.all(TSizes.defaultSpace),
                child: Column(
                  children: [

                    SizedBox(height: TSizes.spaceBtwInputFields,),

                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            controller: registerCandidateController.firstNameController,
                            decoration: InputDecoration(
                              prefixIcon: Icon(Iconsax.user),
                              labelText: "First Name",
                              labelStyle: Theme.of(context).textTheme.bodySmall,
                              floatingLabelStyle: Theme.of(context).textTheme.bodySmall,
                            ),
                          ),
                        ),
          
                        SizedBox(width: TSizes.spaceBtwInputFields,),
          
                        Expanded(
                          child: TextFormField(
                            controller: registerCandidateController.lastNameController,
                            decoration: InputDecoration(
                              prefixIcon: Icon(Iconsax.user),
                              labelText: 'Last Name',
                              labelStyle: Theme.of(context).textTheme.bodySmall, // Normal label
                              floatingLabelStyle: Theme.of(context).textTheme.bodySmall,
                            ),
                          ),
                        ),
                      ],
                    ),
                    /// Names row ends here
          
                    SizedBox(height: TSizes.spaceBtwInputFields,),
          
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            controller: registerCandidateController.dobController,
                            readOnly: true,
                            onTap: () async {
                              DateTime? pickedDate = await showDatePicker(
                                context: context,
                                initialDate: DateTime.now(),
                                firstDate: DateTime(1960),
                                lastDate: DateTime.now(),
                              );

                              if (pickedDate != null) {
                                setState(() {
                                  registerCandidateController.dobController.text =
                                  "${pickedDate.day}/${pickedDate.month}/${pickedDate.year}";
                                });
                              }
                            },
                            decoration: InputDecoration(
                              labelText: "Date Of Birth",
                              suffixIcon: const Icon(Iconsax.calendar),
                              labelStyle: Theme.of(context).textTheme.bodySmall,
                              floatingLabelStyle: Theme.of(context).textTheme.bodySmall,
                            ),
                          ),
                        ),
          
                        SizedBox(width: TSizes.spaceBtwInputFields,),
          
                        Expanded(
                          child: DropdownButtonFormField<String>(
                            value: registerCandidateController.selectedGender,
                            items: const [
                              DropdownMenuItem(
                                  value: "Male", child: Text("Male")),
                              DropdownMenuItem(
                                  value: "Female", child: Text("Female")),
                            ],
                            onChanged: (value) {
                              setState(() {
                                registerCandidateController.selectedGender = value;
                              });
                            },
                            decoration: InputDecoration(
                              prefixIcon: const Icon(Iconsax.user),
                              labelText: 'Gender',
                              labelStyle: Theme.of(context).textTheme.bodySmall, // Normal label
                              floatingLabelStyle: Theme.of(context).textTheme.bodySmall,
                            ),
                          ),
                        ),
                      ],
                    ),
                    /// bod & gender row end here
          
                    SizedBox(height: TSizes.spaceBtwInputFields,),
          
                    TextFormField(
                      controller: registerCandidateController.emailAddressController,
                        decoration: InputDecoration(
                          prefixIcon: Icon(Iconsax.direct_inbox),
                          labelText: "Email Address",
                          labelStyle: Theme.of(context).textTheme.bodySmall,
                          floatingLabelStyle: Theme.of(context).textTheme.bodySmall,
                        ),
                      ),
                    /// Email textFormField Ends here
          
                    SizedBox(height: TSizes.spaceBtwInputFields,),
          
                    TextFormField(
                      controller: registerCandidateController.candidatePasswordController,
                      obscureText: _obscurePassword,
                      decoration: InputDecoration(
                          prefixIcon: Icon(Iconsax.password_check),
                          labelText: "Password",
                          labelStyle: Theme.of(context).textTheme.bodySmall,
                          floatingLabelStyle: Theme.of(context).textTheme.bodySmall,
                        
                        suffixIcon: IconButton(
                          onPressed: (){
                            setState(() {
                              _obscurePassword = !_obscurePassword;
                            });
                          },
                          icon: Icon(
                          _obscurePassword ? Iconsax.eye_slash : Iconsax.eye,
                          ),
                        ),
                      ),
                    ),
                    /// Password textFormField Ends here
          
                    SizedBox(height: TSizes.spaceBtwInputFields,),
          
                    TextFormField(
                      controller: registerCandidateController.residentAddressController,
                      decoration: InputDecoration(
                        prefixIcon: Icon(Iconsax.location),
                        labelText: "Resident Address",
                        labelStyle: Theme.of(context).textTheme.bodySmall,
                        floatingLabelStyle: Theme.of(context).textTheme.bodySmall,
                      ),
                      keyboardType: TextInputType.multiline,
                      minLines: 2, // minimum lines to display
                      maxLines: 4,
                    ),
                    /// Resident Address textFormField Ends here
          
                    SizedBox(height: TSizes.spaceBtwInputFields,),
          
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                            'Disabled?',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        Row(
                          children: [
                            Text(
                                "Yes",
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                            Radio(
                                value: "Yes",
                                groupValue: registerCandidateController.disabled,
                                onChanged: (value){
                                setState(() {
                                  registerCandidateController.disabled = value;
                                });
                                }
                            ),
          
                            Text(
                              "No",
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                            Radio(
                                value: "No",
                                groupValue: registerCandidateController.disabled,
                                onChanged: (value){
                                  setState(() {
                                    registerCandidateController.disabled = value;
                                  });
                                }
                            ),
          
                          ],
                        ),
                      ],
                    ),
                    /// disabled row end here
          
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                            'Gov ID?',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        Row(
                          children: [
                            Text(
                               "NIN",
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                            Radio(
                                value: "NIN",
                                groupValue: registerCandidateController.govId,
                                onChanged: (value){
                                  setState(() {
                                    registerCandidateController.govId = value;
                                  });
                                }
                            ),
          
                            Text(
                                "BIV",
                            style: Theme.of(context).textTheme.bodyMedium,
                            ),
                            Radio(
                                value: "BVN",
                                groupValue: registerCandidateController.govId,
                                onChanged: (value){
                                  setState(() {
                                    registerCandidateController.govId = value;
                                  });
                                }
                            ),
          
                          ],
                        ),
                      ],
                    ),
                    /// Gov id means row end here
          
                    SizedBox(height: TSizes.spaceBtwInputFields,),
          
                    TextFormField(
                      controller: registerCandidateController.govIdNumberController,
                      decoration: InputDecoration(
                        prefixIcon: Icon(Iconsax.note),
                        labelText: "Gov ID Number",
                        labelStyle: Theme.of(context).textTheme.bodySmall,
                        floatingLabelStyle: Theme.of(context).textTheme.bodySmall,
                      ),
                    ),
                    /// Resident Address textFormField Ends
          
                    SizedBox(height: TSizes.spaceBtwInputFields,),
          
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed:() {
                          registerCandidateController.saveCandidateRegisterDetails(
                            showError: _showTopError,
                              onSuccess: _showTopSuccess,
                          );
                        },
                        child: Text('Create'),
                      ),
                    )


                    
                  ],
                ),
              )
          ),
        )
    );
  }


}