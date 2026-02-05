
import 'package:flutter/material.dart';

class TimeTile extends StatelessWidget {
  final String title;
  final DateTime? value;
  final VoidCallback onTap;

  const TimeTile({
    required this.title,
    required this.value,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title, style: Theme.of(context).textTheme.bodyLarge),
            Text(
              value == null
                  ? 'Select'
                  : '${value!.day}/${value!.month}/${value!.year}  ${value!.hour}:${value!.minute.toString().padLeft(2, '0')}',
              style: TextStyle(
                color: value == null
                    ? Colors.grey
                    : Theme.of(context).colorScheme.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}