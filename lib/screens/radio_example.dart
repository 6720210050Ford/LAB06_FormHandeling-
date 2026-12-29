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
    return Scaffold(
      appBar: AppBar(title: const Text('เลือกบทบาทผู้ใช้งาน')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            RadioGroup<String>(
              groupValue: _selectedRole,
              onChanged: (value) {
                if (value == null) return;
                setState(() {
                  _selectedRole = value;
                });
              },
              child: const Column(
                children: [
                  RadioListTile<String>(
                    value: 'Student',
                    title: Text('นิสิต'),
                  ),
                  RadioListTile<String>(
                    value: 'Admin',
                    title: Text('ผู้ดูแลระบบ'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Text('บทบาทที่เลือก: $_selectedRole'),
          ],
        ),
      ),
    );
  }
}
