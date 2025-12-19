import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/nsdc.dart';
import '../services/supabase_service.dart';

class StudentLoginScreen extends StatefulWidget {
  const StudentLoginScreen({super.key});

  @override
  State<StudentLoginScreen> createState() => _StudentLoginScreenState();
}

class _StudentLoginScreenState extends State<StudentLoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  String? _selectedNsdcId;
  List<NSDC> _nsdcs = [];
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    _checkLogin();
    _fetchNSDCs();
  }

  Future<void> _checkLogin() async {
    final prefs = await SharedPreferences.getInstance();
    final studentId = prefs.getString('studentId');
    if (studentId != null && mounted) {
      context.go('/student-home');
    }
  }

  Future<void> _fetchNSDCs() async {
    final response = await SupabaseService.client.from('nsdcs').select('id, name, location').order('name');
    setState(() {
      _nsdcs = (response as List<dynamic>).map((e) => NSDC.fromJson(e as Map<String, dynamic>)).toList();
    });
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);

    final phone = _phoneController.text.trim();
    final name = _nameController.text.trim();

    try {
      final existing = await SupabaseService.client.from('students').select('id').eq('phone_number', phone).maybeSingle();
      String studentId;
      if (existing != null) {
        studentId = existing['id'] as String;
        if (mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Already registered. Logging in...')));
      } else {
        final response = await SupabaseService.client.from('students').insert({
          'full_name': name,
          'phone_number': phone,
          'nsdc_id': _selectedNsdcId,
        }).select().single();
        studentId = response['id'] as String;
        if (mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Registration successful!')));
      }

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('studentId', studentId);
      await prefs.setString('studentPhone', phone);

      if (mounted) context.go('/student-home');
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
    } finally {
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Join SkillBridge')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: 'Full Name'),
                validator: (value) => value!.isEmpty ? 'Required' : null,
              ),
              TextFormField(
                controller: _phoneController,
                decoration: const InputDecoration(labelText: 'Phone Number'),
                keyboardType: TextInputType.phone,
                validator: (value) => value!.length != 10 ? '10 digits required' : null,
              ),
              DropdownButtonFormField<String>(
                initialValue: _selectedNsdcId,
                items: _nsdcs.map((nsdc) => DropdownMenuItem(
                  value: nsdc.id,
                  child: Text('${nsdc.name} - ${nsdc.location}'),
                )).toList(),
                onChanged: (value) => setState(() => _selectedNsdcId = value),
                decoration: const InputDecoration(labelText: 'Select NSDC'),
                validator: (value) => value == null ? 'Required' : null,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _loading ? null : _submit,
                child: _loading ? const CircularProgressIndicator() : const Text('Register & Continue'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}