import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/nsdc.dart';
import '../services/supabase_service.dart';

class NSDCLoginScreen extends StatefulWidget {
  const NSDCLoginScreen({super.key});

  @override
  State<NSDCLoginScreen> createState() => _NSDCLoginScreenState();
}

class _NSDCLoginScreenState extends State<NSDCLoginScreen> {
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
    final nsdcId = prefs.getString('nsdcId');
    if (nsdcId != null && mounted) {
      context.go('/nsdc-dashboard');
    }
  }

  Future<void> _fetchNSDCs() async {
    final response = await SupabaseService.client.from('nsdcs').select('*').order('name');
    setState(() {
      _nsdcs = (response as List<dynamic>).map((e) => NSDC.fromJson(e as Map<String, dynamic>)).toList();
    });
  }

  Future<void> _login() async {
    if (_selectedNsdcId == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please select an NSDC')));
      return;
    }

    setState(() => _loading = true);

    final nsdc = _nsdcs.firstWhere((n) => n.id == _selectedNsdcId);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('nsdcId', nsdc.id);
    await prefs.setString('nsdcName', nsdc.name);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Welcome to ${nsdc.name}')));
      context.go('/nsdc-dashboard');
    }

    setState(() => _loading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('NSDC Login')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            DropdownButtonFormField<String>(
              initialValue: _selectedNsdcId,
              items: _nsdcs.map((nsdc) => DropdownMenuItem(
                value: nsdc.id,
                child: Text('${nsdc.name} - ${nsdc.location} (${nsdc.code})'),
              )).toList(),
              onChanged: (value) => setState(() => _selectedNsdcId = value),
              decoration: const InputDecoration(labelText: 'Select NSDC'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _loading ? null : _login,
              child: _loading ? const CircularProgressIndicator() : const Text('Access Dashboard'),
            ),
          ],
        ),
      ),
    );
  }
}