import 'package:flutter/material.dart';

import 'screens/activity_form.dart';
import 'screens/add_activity_form.dart';
import 'screens/controller_example.dart';
import 'screens/date_widget.dart';
import 'screens/radio_example.dart';
import 'screens/student_register_form.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lab 06 Form Handling',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const Lab6MenuPage(),
    );
  }
}

class _LabItem {
  const _LabItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.builder,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final WidgetBuilder builder;
}

class Lab6MenuPage extends StatelessWidget {
  const Lab6MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    final items = <_LabItem>[
      _LabItem(
        title: '6.2 ActivityForm',
        subtitle: 'Form, GlobalKey, validate(), save(), reset()',
        icon: Icons.assignment_outlined,
        builder: (_) => const ActivityForm(),
      ),
      _LabItem(
        title: '6.3.2 ControllerExample',
        subtitle: 'TextEditingController (initState / clear / dispose)',
        icon: Icons.edit_note_outlined,
        builder: (_) => const ControllerExample(),
      ),
      _LabItem(
        title: '6.3.4 StudentRegisterForm',
        subtitle: 'InputDecoration, Email RegEx & Password Validation',
        icon: Icons.app_registration_outlined,
        builder: (_) => const StudentRegisterForm(),
      ),
      _LabItem(
        title: '6.4.1 RadioGroup & RadioListTile',
        subtitle: 'เลือกบทบาทผู้ใช้งาน (นิสิต / ผู้ดูแลระบบ)',
        icon: Icons.radio_button_checked_outlined,
        builder: (_) => const RadioExample(),
      ),
      _LabItem(
        title: '6.4 AddActivityForm',
        subtitle: 'DropdownButtonFormField, CheckboxListTile, SwitchListTile',
        icon: Icons.checklist_outlined,
        builder: (_) => const AddActivityForm(),
      ),
      _LabItem(
        title: '6.5 DateWidget',
        subtitle: 'showDatePicker & TextEditingController (YYYY-MM-DD)',
        icon: Icons.calendar_today_outlined,
        builder: (_) => const DateWidget(),
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('บทที่ 6 การจัดการฟอร์มและการรับข้อมูล'),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16.0),
        itemCount: items.length,
        separatorBuilder: (_, _) => const SizedBox(height: 8),
        itemBuilder: (context, index) {
          final item = items[index];
          return Card(
            child: ListTile(
              leading: Icon(item.icon),
              title: Text(item.title),
              subtitle: Text(item.subtitle),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.of(
                  context,
                ).push(MaterialPageRoute(builder: item.builder));
              },
            ),
          );
        },
      ),
    );
  }
}
