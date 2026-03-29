import 'package:flutter/material.dart';

class CustomRadioGroup extends StatelessWidget {
  final String title;
  final String value;
  final String groupValue;
  final Function(String?) onChanged;

  const CustomRadioGroup({
    super.key, required this.title, required this.value, required this.groupValue, required this.onChanged
  });

  @override
  Widget build(BuildContext context) {
    return RadioListTile<String>(
      title: Text(title),
      value: value,
      groupValue: groupValue,
      onChanged: onChanged,
    );
  }
}