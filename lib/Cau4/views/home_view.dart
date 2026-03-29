import 'package:flutter/material.dart';
import '../models/booking_model.dart';
import '../widgets/picker_tile.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});
  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final BookingModel _data = BookingModel();

  Future<void> _pickDate() async {
    final picked = await showDatePicker(context: context, initialDate: DateTime.now(), firstDate: DateTime(2000), lastDate: DateTime(2101));
    if (picked != null) setState(() => _data.selectedDate = picked);
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(context: context, initialTime: TimeOfDay.now());
    if (picked != null) setState(() => _data.selectedTime = picked);
  }

  void _submit() {
    if (_data.selectedDate == null || _data.selectedTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Vui lòng chọn ngày và giờ')));
      return;
    }
    if (_data.selectedDate!.isBefore(DateTime.now().subtract(const Duration(days: 1)))) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Ngày không được trong quá khứ')));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Đặt lịch thành công')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lê Thiên Hòa - 6251071030 - Bài 4')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            PickerTile(
              title: _data.selectedDate == null ? 'Chọn ngày' : '${_data.selectedDate!.day}/${_data.selectedDate!.month}/${_data.selectedDate!.year}',
              icon: Icons.calendar_today,
              onTap: _pickDate,
            ),
            const SizedBox(height: 10),
            PickerTile(
              title: _data.selectedTime == null ? 'Chọn giờ' : _data.selectedTime!.format(context),
              icon: Icons.access_time,
              onTap: _pickTime,
            ),
            const SizedBox(height: 10),
            DropdownButtonFormField<String>(
              initialValue: _data.service,
              items: ['Kiểm tra tổng quát', 'Dịch vụ 2'].map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
              onChanged: (val) => setState(() => _data.service = val!),
              decoration: const InputDecoration(border: OutlineInputBorder()),
            ),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: _submit, child: const Text('Xác nhận Đặt lịch'))
          ],
        ),
      ),
    );
  }
}