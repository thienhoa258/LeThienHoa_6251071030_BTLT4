import 'package:flutter/material.dart';

class FilePickerButton extends StatelessWidget {
  final String? fileName;
  final VoidCallback onPick;

  const FilePickerButton({super.key, this.fileName, required this.onPick});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        ElevatedButton.icon(
          onPressed: onPick,
          icon: const Icon(Icons.upload_file),
          label: const Text('Chọn Tệp CV'),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(fileName ?? 'Chưa chọn file', style: const TextStyle(color: Colors.blue, overflow: TextOverflow.ellipsis)),
        ),
      ],
    );
  }
}