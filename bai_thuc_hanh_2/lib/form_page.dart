import 'package:flutter/material.dart';

class FormPage extends StatefulWidget {
  const FormPage({super.key});

  @override
  State<FormPage> createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {
  final formKey = GlobalKey<FormState>();

  final ho = TextEditingController();
  final ten = TextEditingController();
  final ngaySinh = TextEditingController();

  String gioiTinh = 'Nam';
  double tuoi = 20;

  String? kiemTra(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Vui lòng nhập thông tin';
    }
    if (value.trim().length <= 3) {
      return 'Ít nhất 4 ký tự';
    }
    return null;
  }

  Future<void> chonNgay() async {
    DateTime? ngay = await showDatePicker(
      context: context,
      confirmText: 'Chọn',
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );

    if (!mounted) return;

    if (ngay != null) {
      ngaySinh.text = '${ngay.day}/${ngay.month}/${ngay.year}';
    }
  }

  Future<void> dangKy() async {
    if (formKey.currentState!.validate()) {
      await showDialog<void>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Chúc mừng!'),
          content: const Text('Đăng ký thành công!'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Xác nhận'),
            ),
          ],
        ),
      );

      if (!mounted) return;

      formKey.currentState!.reset();
      ho.clear();
      ten.clear();
      ngaySinh.clear();

      setState(() {
        gioiTinh = 'Nam';
        tuoi = 20;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Đăng ký thông tin')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Thông tin cá nhân',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),

              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: ho,
                      decoration: const InputDecoration(labelText: 'Họ'),
                      validator: kiemTra,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextFormField(
                      controller: ten,
                      decoration: const InputDecoration(labelText: 'Tên'),
                      validator: kiemTra,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              const Text('Giới tính'),

              RadioGroup<String>(
                groupValue: gioiTinh,
                onChanged: (value) {
                  setState(() {
                    gioiTinh = value!;
                  });
                },
                child: const Row(
                  children: [
                    Radio<String>(value: 'Nam'),
                    Text('Nam'),
                    Radio<String>(value: 'Nữ'),
                    Text('Nữ'),
                  ],
                ),
              ),

              Text('Tuổi: ${tuoi.toInt()}'),

              Slider(
                value: tuoi,
                min: 0,
                max: 100,
                divisions: 100,
                onChanged: (value) {
                  setState(() {
                    tuoi = value;
                  });
                },
              ),

              TextFormField(
                controller: ngaySinh,
                readOnly: true,
                onTap: chonNgay,
                decoration: const InputDecoration(
                  labelText: 'Ngày sinh',
                  suffixIcon: Icon(Icons.calendar_today),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Vui lòng chọn ngày sinh';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              ElevatedButton(onPressed: dangKy, child: const Text('Đăng ký')),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    ho.dispose();
    ten.dispose();
    ngaySinh.dispose();
    super.dispose();
  }
}
