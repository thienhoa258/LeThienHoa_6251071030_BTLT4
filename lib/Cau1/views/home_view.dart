import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../utils/app_styles.dart';
import '../widgets/custom_text_field.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final _formKey = GlobalKey<FormState>();
  final UserModel _user = UserModel(); // Sử dụng Model

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lê Thiên Hòa - 6251071030 - Bài 1'),
        backgroundColor: AppStyles.primaryColor, // Sử dụng Utils
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // Sử dụng Custom Widget
              CustomTextField(
                label: 'Họ và tên',
                validator: (val) => val!.isEmpty ? 'Vui lòng nhập họ và tên' : null,
                onChanged: (val) => _user.name = val,
              ),
              CustomTextField(
                label: 'Email',
                validator: (val) {
                  if (val!.isEmpty) return 'Vui lòng nhập email';
                  if (!val.contains('@')) return 'Email không hợp lệ';
                  return null;
                },
                onChanged: (val) => _user.email = val,
              ),
              CustomTextField(
                label: 'Mật khẩu',
                isPassword: true,
                validator: (val) => val!.isEmpty ? 'Vui lòng nhập mật khẩu' : null,
                onChanged: (val) => _user.password = val,
              ),
              CheckboxListTile(
                title: const Text('Tôi đồng ý với các Điều khoản & Chính sách'),
                value: _user.agreeToTerms,
                onChanged: (val) {
                  setState(() { _user.agreeToTerms = val ?? false; });
                },
              ),
              ElevatedButton(
                onPressed: _user.agreeToTerms ? () {
                  if (_formKey.currentState!.validate()) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Đăng ký thành công cho ${_user.name}!')),
                    );
                  }
                } : null,
                child: const Text('Đăng Ký'),
              )
            ],
          ),
        ),
      ),
    );
  }
}