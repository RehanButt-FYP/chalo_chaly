import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:flutter/material.dart';

import '../../common/widgets/app_text_field.dart';
import '../../common/widgets/custom_snackbar.dart';
import 'components/time_tile.dart';



/// =====================
/// ADD RIDE SCREEN
/// =====================
class AddRideScreen extends StatefulWidget {
  const AddRideScreen({super.key});

  @override
  State<AddRideScreen> createState() => _AddRideScreenState();
}

class _AddRideScreenState extends State<AddRideScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController pickupController = TextEditingController();
  final TextEditingController dropoffController = TextEditingController();
  final TextEditingController routeController = TextEditingController();

  DateTime? leavingTime;
  DateTime? arrivalTime;

  @override
  void dispose() {
    pickupController.dispose();
    dropoffController.dispose();
    routeController.dispose();
    super.dispose();
  }

  Future<void> _pickDateTime({required bool isLeaving}) async {
    final date = await showDatePicker(
      context: context,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );

    if (date == null) return;

    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (time == null) return;

    final dateTime = DateTime(
      date.year,
      date.month,
      date.day,
      time.hour,
      time.minute,
    );

    setState(() {
      if (isLeaving) {
        leavingTime = dateTime;
      } else {
        arrivalTime = dateTime;
      }
    });
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    if (leavingTime == null || arrivalTime == null) {
      return SnackbarUtils.showSnackbar(title: 'Yoh! 🤨', message: 'Please select leaving & arrival time.', contentType: ContentType.warning);
    }

    // API / Bloc / Provider call will go here
    debugPrint('Pickup: ${pickupController.text}');
    debugPrint('Dropoff: ${dropoffController.text}');
    debugPrint('Route: ${routeController.text}');
    debugPrint('Leaving: $leavingTime');
    debugPrint('Arrival: $arrivalTime');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Ride')),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              AppTextField(
                controller: pickupController,
                label: 'Pickup Location',
                icon: Icons.my_location,
              ),
              const SizedBox(height: 16),
              AppTextField(
                controller: dropoffController,
                label: 'Drop-off Location',
                icon: Icons.location_on,
              ),
              const SizedBox(height: 16),

              /*TextFormField(
                controller: routeController,
                maxLines: 4,
                minLines: 3,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(
                      Radius.circular(12.0),
                    ),
                  ),
                  floatingLabelBehavior: FloatingLabelBehavior.auto,
                  labelText: "Route details (e.g. via main marghalla road, Marghalla avenue )",
                  hintText: "Enter your last name",
                  prefixIcon: Padding(
                    padding: EdgeInsets.only(left: 4.0),
                    child: Icon(Icons.alt_route),
                  ),
                ),
                validator: (value) =>
                value == null || value.isEmpty ? 'Please enter route details' : null,
              ),*/


              TextFormField(
                controller: routeController,
                maxLines: 4,
                minLines: 3,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
                decoration: InputDecoration(
                  hintText: 'Route details (e.g. via main marghalla road, Marghalla avenue )',
                  prefixIcon: const Padding(
                    padding: EdgeInsets.only(bottom: 40), // align icon to top
                    child: Icon(Icons.alt_route),
                  ),

                  filled: true,
                  fillColor: Colors.grey.shade100,

                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 18,
                  ),

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(
                      Radius.circular(16.0),
                    ),
                  ),

                  // enabledBorder: OutlineInputBorder(
                  //   borderRadius: BorderRadius.circular(16),
                  //   borderSide: BorderSide(
                  //     color: Colors.grey.shade300,
                  //   ),
                  // ),

                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(
                      color: Theme.of(context).colorScheme.primary,
                      width: 1.5,
                    ),
                  ),
                ),
                validator: (value) =>
                value == null || value.isEmpty ? 'Please enter route details' : null,
              ),
              const SizedBox(height: 24),
              TimeTile(
                title: 'Leaving Time',
                value: leavingTime,
                onTap: () => _pickDateTime(isLeaving: true),
              ),
              const SizedBox(height: 12),
              TimeTile(
                title: 'Arrival Time',
                value: arrivalTime,
                onTap: () => _pickDateTime(isLeaving: false),
              ),
              const SizedBox(height: 32),
              SizedBox(
                height: 50,
                child: FilledButton(
                  onPressed: _submit,
                  child: const Text('Publish Ride'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}




