import 'package:flutter/material.dart';

class ActivityForm extends StatefulWidget {
  const ActivityForm({super.key});

  @override
  State<ActivityForm> createState() => _ActivityFormState();
}

class _ActivityFormState extends State<ActivityForm> {
  final _formKey = GlobalKey<FormState>();
  String _activityName = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('เพิ่มข้อมูลกิจกรรม')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'ชื่อกิจกรรมนิสิต',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'โปรดระบุชื่อกิจกรรม';
                  }
                  return null;
                },
                onSaved: (value) {
                  _activityName = value!;
                },
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        _formKey.currentState!.save();
                        debugPrint('บันทึกกิจกรรม $_activityName สำเร็จ');
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('บันทึกกิจกรรม $_activityName สำเร็จ'),
                          ),
                        );
                      }
                    },
                    child: const Text('บันทึก'),
                  ),
                  const SizedBox(width: 10),
                  OutlinedButton(
                    onPressed: () {
                      _formKey.currentState!.reset();
                    },
                    child: const Text('ล้างข้อมูล'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
