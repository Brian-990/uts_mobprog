import 'package:flutter/material.dart';

class RegistrationData {
  final String name;
  final String email;
  final String kelas;
  final bool agree;

  const RegistrationData({
    required this.name,
    required this.email,
    required this.kelas,
    required this.agree
  });
}

class RegisterPage extends StatefulWidget{
  const RegisterPage ({super.key});

  @override
  State<StatefulWidget>createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage>{
  String? _programstudi;
  bool _agree = false;

  final _jurusan = const ['SI A 23', 'SI B 23', 'SI C 23', 'SI S 23', 'TI A 23', 'TI B 23', 'TI C 23', 'TI S 23', 'SI A 24', 'SI B 24', 'SI C 24', 'SI S 24', 'TI A 24', 'TI B 24', 'TI C 24', 'TI S 24', 'SI A 25', 'SI B 25', 'SI C 25', 'SI S 25', 'TI A 25', 'TI B 25', 'TI C 25', 'TI S 25'];
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  String? _required(String? v) => (v == null || v.trim().isEmpty)
      ? 'Wajib Isi' : null;

  void _submit(){
    if (!_agree){
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Centang persetujuan terlebih dahulu!')),
      );
      return;
    }
    if(_formKey.currentState!.validate()){
      final data = RegistrationData(
        name: _name.text.trim(),
        email: _email.text.trim(),
        kelas: _programstudi ?? '',
        agree: _agree,
      );
      Navigator.of(context).pushNamed('/home', arguments: data);
    }
  }

  @override
  Widget build(BuildContext context){
    return Scaffold (
      appBar: AppBar(title: const Text('Data Peserta Ujian')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextFormField(
                  controller: _name,
                  decoration:const InputDecoration(labelText: 'Nama'),
                  validator: _required,
                  textInputAction: TextInputAction.next,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _email,
                  decoration:const InputDecoration(labelText: 'Email Untar'),
                  textInputAction: TextInputAction.next,
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  decoration: const InputDecoration(labelText: 'Kelas'),
                  items: _jurusan.map((e) =>
                      DropdownMenuItem(value: e,child: Text(e))).toList(),
                  onChanged: (v) => setState(() => _programstudi = v),
                ),
                const SizedBox(height: 12),
                CheckboxListTile(
                  value: _agree,
                  onChanged: (v) => setState(() => _agree = v
                      ?? false),
                  title: const Text('Saya menyetujui syarat & ketentuan Ujian'),
                  controlAffinity: ListTileControlAffinity.leading,
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: _submit,
                    icon: const Icon(Icons.check),
                    label: const Text('Lanjut'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
