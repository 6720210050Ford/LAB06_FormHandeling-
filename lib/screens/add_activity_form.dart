import 'package:flutter/material.dart';

class AddActivityForm extends StatefulWidget {
  const AddActivityForm({super.key});

  @override
  State<AddActivityForm> createState() => _AddActivityFormState();
}

class _AddActivityFormState extends State<AddActivityForm> {
  final _formKey = GlobalKey<FormState>();

  // สถานะข้อมูล
  String? _category;
  bool _isUrgent = false;
  final List<String> _selectedSkills = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ลงทะเบียนกิจกรรม')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Dropdown สำหรับหมวดหมู่
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(labelText: 'หมวดหมู่กิจกรรม'),
                initialValue: _category,
                items: ['วิชาการ', 'กีฬา', 'จริยธรรม']
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
                onChanged: (val) => setState(() => _category = val),
                validator: (val) => val == null ? 'โปรดเลือกหมวดหมู่' : null,
              ),
              const SizedBox(height: 20),
              const Text('ทักษะที่จะได้รับ (เลือกได้มากกว่า 1):'),
              // 2. Checkbox สำหรับทักษะ
              CheckboxListTile(
                title: const Text('ทักษะผู้นำ'),
                value: _selectedSkills.contains('Leadership'),
                onChanged: (val) {
                  setState(() {
                    val == true
                        ? _selectedSkills.add('Leadership')
                        : _selectedSkills.remove('Leadership');
                  });
                },
              ),
              CheckboxListTile(
                title: const Text('ทักษะจิตอาสา'),
                value: _selectedSkills.contains('Volunteer'),
                onChanged: (val) {
                  setState(() {
                    val == true
                        ? _selectedSkills.add('Volunteer')
                        : _selectedSkills.remove('Volunteer');
                  });
                },
              ),
              CheckboxListTile(
                title: const Text('ทักษะดิจิทัล'),
                value: _selectedSkills.contains('Digital Literacy'),
                onChanged: (val) {
                  setState(() {
                    val == true
                        ? _selectedSkills.add('Digital Literacy')
                        : _selectedSkills.remove('Digital Literacy');
                  });
                },
              ),
              // 3. Switch สำหรับสถานะความสำคัญ
              SwitchListTile(
                title: const Text('กิจกรรมเร่งด่วน'),
                value: _isUrgent,
                onChanged: (val) => setState(() => _isUrgent = val),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
