import 'package:flutter/material.dart';
import '../models/upload_model.dart';
import '../widgets/file_picker_button.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});
  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final _formKey = GlobalKey<FormState>();
  final UploadModel _data = UploadModel();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lê Thiên Hòa - 6251071030 - Bài 5')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(decoration: const InputDecoration(labelText: 'Họ và tên'), onChanged: (val) => _data.name = val),
            TextFormField(decoration: const InputDecoration(labelText: 'Email'), onChanged: (val) => _data.email = val),
            const SizedBox(height: 20),
            FilePickerButton(
              fileName: _data.fileName,
              onPick: () => setState(() => _data.fileName = 'CV_LeThienHoa.pdf'), // Mock data
            ),
            CheckboxListTile(
              title: const Text('Tôi xác nhận thông tin là chính xác'),
              value: _data.confirm,
              onChanged: (val) => setState(() => _data.confirm = val!),
              controlAffinity: ListTileControlAffinity.leading,
            ),
            ElevatedButton(
              onPressed: () {
                if (_data.fileName == null) {
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Vui lòng upload CV!')));
                } else if (_data.confirm) {
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Đã nộp hồ sơ')));
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Vui lòng xác nhận thông tin')));
                }
              },
              child: const Text('Nộp Hồ Sơ'),
            )
          ],
        ),
      ),
    );
  }
}