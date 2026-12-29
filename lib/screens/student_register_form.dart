import 'package:flutter/material.dart';

class StudentRegisterForm extends StatefulWidget {
  const StudentRegisterForm({super.key});

  @override
  State<StudentRegisterForm> createState() => _StudentRegisterFormState();
}

class _StudentRegisterFormState extends State<StudentRegisterForm> {
  final _formKey = GlobalKey<FormState>();

  // 1. ประกาศ Controller สำหรับควบคุมข้อมูลรายฟิลด์
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    // 2. สำคัญ: ต้องทำลาย Controller เมื่อไม่ได้ใช้งานแล้ว
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ลงทะเบียน')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // ช่องกรอกอีเมลพร้อมการปรับแต่ง UI
              TextFormField(
                controller: _emailController, // เชื่อมต่อ Controller
                keyboardType:
                    TextInputType.emailAddress, // กำหนดประเภทคีย์บอร์ด
                decoration: const InputDecoration(
                  labelText: 'อีเมลนิสิต',
                  hintText: 'student_id@tsu.ac.th',
                  prefixIcon: Icon(Icons.email_outlined),
                  border: OutlineInputBorder(),
                ),
                // ตรรกะการตรวจสอบอีเมลด้วย RegEx
                validator: (value) {
                  final emailRegExp = RegExp(
                    r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                  );
                  if (value == null || value.isEmpty) {
                    return 'กรุณาระบุอีเมล';
                  }
                  if (!emailRegExp.hasMatch(value)) {
                    return 'รูปแบบอีเมลไม่ถูกต้อง';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              // ช่องกรอกรหัสผ่าน
              TextFormField(
                controller: _passwordController,
                obscureText: true, // ปิดบังรหัสผ่านเป็นจุด
                decoration: const InputDecoration(
                  labelText: 'รหัสผ่าน',
                  prefixIcon: Icon(Icons.lock_outline),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.length < 6) {
                    return 'รหัสผ่านต้องมีอย่างน้อย 6 หลัก';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    // เข้าถึงข้อมูลได้โดยตรงผ่าน Controller ไม่ต้องรอ onSaved
                    debugPrint('Email: ${_emailController.text}');
                    debugPrint('Password: ${_passwordController.text}');
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('ลงทะเบียนสำเร็จ: ${_emailController.text}'),
                      ),
                    );
                  }
                },
                child: const Text('ลงทะเบียน'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
