import 'package:flutter/material.dart';

class PickerTile extends StatelessWidget {
  final String title;
  final IconData icon;
  final VoidCallback onTap;

  const PickerTile({super.key, required this.title, required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(title),
      trailing: Icon(icon),
      onTap: onTap,
      shape: RoundedRectangleBorder(side: BorderSide(color: Colors.grey.shade300), borderRadius: BorderRadius.circular(5)),
    );
  }
}