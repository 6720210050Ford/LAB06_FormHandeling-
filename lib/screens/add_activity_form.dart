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

  static const _skills = <(String, String, IconData)>[
    ('Leadership', 'ทักษะผู้นำ', Icons.groups_rounded),
    ('Volunteer', 'ทักษะจิตอาสา', Icons.volunteer_activism_rounded),
    ('Digital Literacy', 'ทักษะดิจิทัล', Icons.devices_rounded),
  ];

  void _toggleSkill(String key, bool? checked) {
    setState(() {
      if (checked == true) {
        if (!_selectedSkills.contains(key)) _selectedSkills.add(key);
      } else {
        _selectedSkills.remove(key);
      }
    });
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      final skillsText = _selectedSkills.isEmpty
          ? 'ไม่ได้เลือก'
          : _selectedSkills.join(', ');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'หมวดหมู่: $_category • ทักษะ: $skillsText • เร่งด่วน: ${_isUrgent ? "ใช่" : "ไม่"}',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ลงทะเบียนกิจกรรม')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // 1. Dropdown สำหรับหมวดหมู่
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'หมวดหมู่กิจกรรม',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 12),
                      DropdownButtonFormField<String>(
                        decoration: const InputDecoration(
                          labelText: 'เลือกหมวดหมู่กิจกรรม',
                          prefixIcon: Icon(Icons.category_rounded),
                        ),
                        initialValue: _category,
                        items: ['วิชาการ', 'กีฬา', 'จริยธรรม']
                            .map(
                              (e) => DropdownMenuItem(value: e, child: Text(e)),
                            )
                            .toList(),
                        onChanged: (val) => setState(() => _category = val),
                        validator: (val) =>
                            val == null ? 'โปรดเลือกหมวดหมู่' : null,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 14),
              // 2. Checkbox สำหรับทักษะ
              Card(
                clipBehavior: Clip.antiAlias,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(18, 16, 18, 6),
                      child: Row(
                        children: [
                          const Text(
                            'ทักษะที่จะได้รับ (เลือกได้มากกว่า 1)',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const Spacer(),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFF0891B2)
                                  .withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              '${_selectedSkills.length} รายการ',
                              style: const TextStyle(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF0E7490),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    ..._skills.map((skill) {
                      final (key, label, icon) = skill;
                      final checked = _selectedSkills.contains(key);
                      return CheckboxListTile(
                        activeColor: const Color(0xFF0891B2),
                        secondary: Icon(
                          icon,
                          color: checked
                              ? const Color(0xFF0891B2)
                              : const Color(0xFF64748B),
                        ),
                        title: Text(
                          label,
                          style: const TextStyle(fontWeight: FontWeight.w500),
                        ),
                        value: checked,
                        onChanged: (val) => _toggleSkill(key, val),
                      );
                    }),
                    const SizedBox(height: 4),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              // 3. Switch สำหรับสถานะความสำคัญ
              AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                decoration: BoxDecoration(
                  color: _isUrgent ? const Color(0xFFFFF1F2) : Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: _isUrgent
                        ? const Color(0xFFFDA4AF)
                        : const Color(0xFFE2E8F0),
                  ),
                ),
                child: SwitchListTile(
                  activeThumbColor: const Color(0xFFE11D48),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                  secondary: Icon(
                    Icons.notification_important_rounded,
                    color: _isUrgent
                        ? const Color(0xFFE11D48)
                        : const Color(0xFF64748B),
                  ),
                  title: const Text(
                    'กิจกรรมเร่งด่วน',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  subtitle: const Text(
                    'หากเปิด กิจกรรมจะแสดงในแถบประกาศสำคัญ',
                    style: TextStyle(fontSize: 12.5, color: Color(0xFF64748B)),
                  ),
                  value: _isUrgent,
                  onChanged: (val) => setState(() => _isUrgent = val),
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0891B2),
                ),
                onPressed: _submit,
                icon: const Icon(Icons.check_rounded, size: 20),
                label: const Text('ตรวจสอบและบันทึก'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
