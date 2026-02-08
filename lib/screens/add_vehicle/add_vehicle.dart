import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:flutter/material.dart';

import '../../common/widgets/app_text_field.dart';


/// =====================
/// ADD CAR SCREEN
/// =====================
class AddCarDetailsScreen extends StatefulWidget {
  const AddCarDetailsScreen({super.key});

  @override
  State<AddCarDetailsScreen> createState() => _AddCarDetailsScreenState();
}

class _AddCarDetailsScreenState extends State<AddCarDetailsScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController carMakeController = TextEditingController();
  final TextEditingController carYearController = TextEditingController();
  final TextEditingController carRegistrationController = TextEditingController();



  @override
  void dispose() {
    carMakeController.dispose();
    carYearController.dispose();
    carRegistrationController.dispose();
    super.dispose();
  }



  void _submit() {
    if (!_formKey.currentState!.validate()) return;



    // API / Bloc / Provider call will go here
    debugPrint('Pickup: ${carMakeController.text}');
    debugPrint('Dropoff: ${carYearController.text}');
    debugPrint('Route: ${carRegistrationController.text}');

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: const Text('Add Car Detail'),
        actions: [
          TextButton(onPressed: (){}, child: Text("Skip",style: TextStyle(color: Colors.white),))
        ],
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              AppTextField(
                controller: carMakeController,
                label: 'Car make. (e.g Toyotta, Alto Vxr)',
                icon: Icons.car_rental_rounded,
              ),
              const SizedBox(height: 16),
              AppTextField(
                controller: carYearController,
                label: 'Car Year. (e.g 2015,2026)',
                icon: Icons.calendar_month_outlined,
              ),
              const SizedBox(height: 16),
              AppTextField(
                controller: carYearController,
                label: 'Car Registration (e.g. LXR 1122 )',
                icon: Icons.app_registration,
              ),


              const SizedBox(height: 32),
              SizedBox(
                height: 50,
                child: FilledButton(
                  onPressed: _submit,
                  child: const Text('Save car detail'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}




