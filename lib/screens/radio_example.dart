import 'package:flutter/material.dart';

class RadioExample extends StatefulWidget {
  const RadioExample({super.key});

  @override
  State<RadioExample> createState() => _RadioExampleState();
}

class _RadioExampleState extends State<RadioExample> {
  String _selectedRole = 'Student';

  @override
  Widget build(BuildContext context) {
    final isStudent = _selectedRole == 'Student';

    return Scaffold(
      appBar: AppBar(title: const Text('เลือกบทบาทผู้ใช้งาน')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(4, 0, 4, 14),
              child: Text(
                'เลือกสิทธิ์การเข้าใช้งานระบบได้ 1 รูปแบบ',
                style: TextStyle(fontSize: 13.5, color: Color(0xFF64748B)),
              ),
            ),
            RadioGroup<String>(
              groupValue: _selectedRole,
              onChanged: (value) {
                if (value == null) return;
                setState(() => _selectedRole = value);
              },
              child: Column(
                children: [
                  _RoleOptionCard(
                    value: 'Student',
                    title: 'นิสิต',
                    subtitle: 'บันทึกและติดตามประวัติการเข้าร่วมกิจกรรม',
                    icon: Icons.school_rounded,
                    selected: isStudent,
                  ),
                  const SizedBox(height: 12),
                  _RoleOptionCard(
                    value: 'Admin',
                    title: 'ผู้ดูแลระบบ',
                    subtitle: 'จัดการกิจกรรม ตรวจสอบข้อมูล และอนุมัติชั่วโมง',
                    icon: Icons.admin_panel_settings_rounded,
                    selected: !isStudent,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF7ED),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFFED7AA)),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.verified_rounded,
                    color: Color(0xFFEA580C),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'บทบาทที่เลือก: $_selectedRole (${isStudent ? "นิสิต" : "ผู้ดูแลระบบ"})',
                      style: const TextStyle(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF9A3412),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RoleOptionCard extends StatelessWidget {
  const _RoleOptionCard({
    required this.value,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.selected,
  });

  final String value;
  final String title;
  final String subtitle;
  final IconData icon;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    const accent = Color(0xFFEA580C);
    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      decoration: BoxDecoration(
        color: selected ? accent.withValues(alpha: 0.06) : Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: selected ? accent : const Color(0xFFE2E8F0),
          width: selected ? 1.8 : 1,
        ),
      ),
      child: RadioListTile<String>(
        value: value,
        activeColor: accent,
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        secondary: Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: selected
                ? accent.withValues(alpha: 0.14)
                : const Color(0xFFF1F5F9),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            icon,
            color: selected ? accent : const Color(0xFF64748B),
          ),
        ),
        title: Text(
          title,
          style: const TextStyle(fontSize: 15.5, fontWeight: FontWeight.w700),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(fontSize: 12.5, color: Color(0xFF64748B)),
        ),
      ),
    );
  }
}
