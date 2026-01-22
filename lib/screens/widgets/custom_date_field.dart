import 'package:flutter/material.dart';

class CustomDateField extends StatelessWidget {
  final String label;
  final IconData icon;
  final DateTime? selectedDate;
  final TimeOfDay? selectedTime;
  final bool isTimePicker;
  final void Function(DateTime)? onDateSelected;
  final void Function(TimeOfDay)? onTimeSelected;

  const CustomDateField({
    Key? key,
    required this.label,
    required this.icon,
    this.selectedDate,
    this.selectedTime,
    this.isTimePicker = false,
    this.onDateSelected,
    this.onTimeSelected,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    String displayText = '';
    if (isTimePicker && selectedTime != null) {
      displayText = selectedTime!.format(context);
    } else if (!isTimePicker && selectedDate != null) {
      displayText =
          '${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}';
    }

    return InkWell(
      onTap: () async {
        if (isTimePicker) {
          final TimeOfDay? picked = await showTimePicker(
            context: context,
            initialTime: selectedTime ?? TimeOfDay.now(),
          );
          if (picked != null && onTimeSelected != null) {
            onTimeSelected!(picked);
          }
        } else {
          final DateTime? picked = await showDatePicker(
            context: context,
            initialDate: selectedDate ?? DateTime.now(),
            firstDate: DateTime(1900),
            lastDate: DateTime(2100),
          );
          if (picked != null && onDateSelected != null) {
            onDateSelected!(picked);
          }
        }
      },
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: Colors.grey),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: Colors.blue, width: 2),
          ),
        ),
        child: Text(
          displayText.isEmpty ? '' : displayText,
          style: TextStyle(
            fontSize: 16,
            color: displayText.isEmpty ? Colors.grey : Colors.black,
          ),
        ),
      ),
    );
  }
}
