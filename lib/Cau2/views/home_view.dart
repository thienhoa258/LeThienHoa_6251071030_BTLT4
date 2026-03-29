import 'package:flutter/material.dart';
import '../models/personal_info_model.dart';
import '../widgets/custom_radio_group.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});
  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final _formKey = GlobalKey<FormState>();
  final PersonalInfoModel _data = PersonalInfoModel();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lê Thiên Hòa - 6251071030 - Bài 2')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              decoration: const InputDecoration(labelText: 'Họ và tên'),
              onChanged: (val) => _data.name = val,
            ),
            TextFormField(
              decoration: const InputDecoration(labelText: 'Tuổi'),
              keyboardType: TextInputType.number,
              validator: (val) {
                if (val == null || val.isEmpty) return 'Nhập tuổi';
                if (int.tryParse(val) == null || int.parse(val) <= 0) return 'Tuổi phải > 0';
                return null;
              },
              onChanged: (val) => _data.age = int.tryParse(val) ?? 0,
            ),
            const SizedBox(height: 10),
            DropdownButtonFormField<String>(
              initialValue: _data.gender,
              decoration: const InputDecoration(labelText: 'Giới tính'),
              items: ['Nam', 'Nữ'].map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
              onChanged: (val) => setState(() => _data.gender = val!),
            ),
            const SizedBox(height: 10),
            const Text('Tình trạng hôn nhân:'),
            CustomRadioGroup(title: 'Độc thân', value: 'Độc thân', groupValue: _data.maritalStatus, onChanged: (val) => setState(() => _data.maritalStatus = val!)),
            CustomRadioGroup(title: 'Kết hôn', value: 'Kết hôn', groupValue: _data.maritalStatus, onChanged: (val) => setState(() => _data.maritalStatus = val!)),
            Text('Mức thu nhập: ${_data.income.toInt()} tr VND'),
            Slider(
              value: _data.income, min: 0, max: 50, divisions: 50,
              onChanged: (val) => setState(() => _data.income = val),
            ),
            ElevatedButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Lưu thành công')));
                }
              },
              child: const Text('Lưu thông tin'),
            )
          ],
        ),
      ),
    );
  }
}