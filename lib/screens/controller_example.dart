import 'package:flutter/material.dart';

class ControllerExample extends StatefulWidget {
  const ControllerExample({super.key});

  @override
  State<ControllerExample> createState() => _ControllerExampleState();
}

class _ControllerExampleState extends State<ControllerExample> {
  // 1. การประกาศ Controller (Lifecycle: Create)
  final TextEditingController _activityNameController = TextEditingController();
  String _lastReadValue = '';

  static const _presets = <String>[
    'กิจกรรมจิตอาสา',
    'อบรม Flutter',
    'กีฬาเชื่อมสัมพันธ์',
  ];

  @override
  void initState() {
    super.initState();
    // การกำหนดค่าเริ่มต้นผ่านโปรแกรม (Writing)
    _activityNameController.text = 'กิจกรรมจิตอาสา';
    _activityNameController.addListener(_onTextChanged);
  }

  void _onTextChanged() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    // 2. การทำลาย Controller เมื่อ Widget ถูกถอดออก (Lifecycle: Destroy)
    _activityNameController.removeListener(_onTextChanged);
    _activityNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final text = _activityNameController.text;

    return Scaffold(
      appBar: AppBar(title: const Text('เพิ่มกิจกรรม')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Form(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: const Color(0xFF7C3AED).withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(
                              Icons.edit_note_rounded,
                              color: Color(0xFF7C3AED),
                              size: 24,
                            ),
                          ),
                          const SizedBox(width: 12),
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'TextEditingController',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                SizedBox(height: 2),
                                Text(
                                  'อ่าน-เขียนค่าแบบเรียลไทม์ พร้อมจัดการ Lifecycle',
                                  style: TextStyle(
                                    fontSize: 12.5,
                                    color: Color(0xFF64748B),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      TextFormField(
                        controller: _activityNameController,
                        decoration: InputDecoration(
                          labelText: 'ชื่อกิจกรรม',
                          prefixIcon: const Icon(Icons.title_rounded),
                          suffixIcon: text.isNotEmpty
                              ? IconButton(
                                  tooltip: 'ล้างข้อความ',
                                  icon: const Icon(Icons.cancel_rounded),
                                  onPressed: _activityNameController.clear,
                                )
                              : null,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          'ความยาว: ${text.length} ตัวอักษร',
                          style: const TextStyle(
                            fontSize: 12,
                            color: Color(0xFF64748B),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'เลือกข้อความตัวอย่าง (เขียนค่าผ่าน Controller)',
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF475569),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: _presets.map((preset) {
                          final selected = text == preset;
                          return ChoiceChip(
                            label: Text(preset),
                            selected: selected,
                            onSelected: (_) {
                              _activityNameController.text = preset;
                            },
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 20),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF7C3AED),
                          ),
                          onPressed: () {
                            // 3. การอ่านค่าล่าสุดจากช่องข้อมูล (Reading)
                            final value = _activityNameController.text;
                            setState(() => _lastReadValue = value);
                            debugPrint('ค่าปัจจุบันคือ: $value');
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('ค่าปัจจุบันคือ: $value'),
                              ),
                            );
                          },
                          icon: const Icon(Icons.visibility_rounded, size: 19),
                          label: const Text('อ่านค่าจาก Controller'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            if (_lastReadValue.isNotEmpty) ...[
              const SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.terminal_rounded,
                        color: Color(0xFF7C3AED),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'ค่าที่อ่านล่าสุด',
                              style: TextStyle(
                                fontSize: 12,
                                color: Color(0xFF64748B),
                              ),
                            ),
                            Text(
                              _lastReadValue,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
