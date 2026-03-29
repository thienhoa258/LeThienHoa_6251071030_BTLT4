import 'package:flutter/material.dart';
import '../models/survey_model.dart';
import '../widgets/section_title.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});
  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final SurveyModel _data = SurveyModel();
  String _errorText = '';

  void _submit() {
    setState(() => _errorText = _data.hasHobby ? '' : 'Bạn phải chọn ít nhất 1 sở thích');
    if (_data.hasHobby) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Đã gửi khảo sát')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lê Thiên Hòa - 6251071030 - Bài 3')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const SectionTitle(title: 'SỞ THÍCH'),
          ..._data.hobbies.keys.map((key) => CheckboxListTile(
            title: Text(key),
            value: _data.hobbies[key],
            onChanged: (val) => setState(() => _data.hobbies[key] = val!),
          )),
          if (_errorText.isNotEmpty) Text(_errorText, style: const TextStyle(color: Colors.red)),
          const Divider(),
          const SectionTitle(title: 'MỨC ĐỘ HÀI LÒNG'),
          RadioListTile(title: const Text('Hài lòng'), value: 'Hài lòng', groupValue: _data.satisfaction, onChanged: (val) => setState(() => _data.satisfaction = val.toString())),
          RadioListTile(title: const Text('Bình thường'), value: 'Bình thường', groupValue: _data.satisfaction, onChanged: (val) => setState(() => _data.satisfaction = val.toString())),
          const Divider(),
          TextField(
            decoration: const InputDecoration(labelText: 'Ghi chú thêm', border: OutlineInputBorder()),
            onChanged: (val) => _data.note = val,
          ),
          const SizedBox(height: 20),
          ElevatedButton(onPressed: _submit, child: const Text('Gửi Khảo Sát'))
        ],
      ),
    );
  }
}