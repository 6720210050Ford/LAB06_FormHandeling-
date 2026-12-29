import 'package:flutter/material.dart';

class ControllerExample extends StatefulWidget {
  const ControllerExample({super.key});

  @override
  State<ControllerExample> createState() => _ControllerExampleState();
}

class _ControllerExampleState extends State<ControllerExample> {
  // 1. การประกาศ Controller (Lifecycle: Create)
  final TextEditingController _activityNameController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // การกำหนดค่าเริ่มต้นผ่านโปรแกรม (Writing)
    _activityNameController.text = 'กิจกรรมจิตอาสา';
  }

  @override
  void dispose() {
    // 2. การทำลาย Controller เมื่อ Widget ถูกถอดออก (Lifecycle: Destroy)
    _activityNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('เพิ่มกิจกรรม')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          child: Column(
            children: [
              TextFormField(
                controller: _activityNameController, // เชื่อมต่อกับ UI
                decoration: InputDecoration(
                  labelText: 'ชื่อกิจกรรม',
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.clear),
                    onPressed: () => _activityNameController
                        .clear(), // สั่งล้างข้อมูลเฉพาะช่อง
                  ),
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  // 3. การอ่านค่าล่าสุดจากช่องข้อมูล (Reading)
                  debugPrint('ค่าปัจจุบันคือ: ${_activityNameController.text}');
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'ค่าปัจจุบันคือ: ${_activityNameController.text}',
                      ),
                    ),
                  );
                },
                child: const Text('อ่านค่าจาก Controller'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
