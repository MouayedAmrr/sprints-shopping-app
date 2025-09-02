import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import 'home_screen.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});
  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  String fullName = '', email = '', password = '', confirmPassword = '';

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(t.translate('signUp')),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                decoration: InputDecoration(labelText: t.translate('fullName')),
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Required';
                  if (value[0] != value[0].toUpperCase()) return 'First letter must be uppercase';
                  return null;
                },
                onSaved: (v) => fullName = v!,
              ),
              TextFormField(
                decoration: InputDecoration(labelText: t.translate('email')),
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Required';
                  if (!value.contains('@')) return 'Must include @';
                  return null;
                },
                onSaved: (v) => email = v!,
              ),
              TextFormField(
                decoration: InputDecoration(labelText: t.translate('password')),
                obscureText: true,
                validator: (value) {
                  if (value == null || value.length < 6) return 'At least 6 characters';
                  return null;
                },
                onChanged: (v) => password = v,
                onSaved: (v) => password = v!,
              ),
              TextFormField(
                decoration: InputDecoration(labelText: t.translate('confirmPassword')),
                obscureText: true,
                validator: (value) {
                  if (value != password) return 'Must match password';
                  return null;
                },
                onSaved: (v) => confirmPassword = v!,
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: () {
                  final form = _formKey.currentState!;
                  if (form.validate()) {
                    form.save();
                    showDialog(
                      context: context,
                      builder: (_) => AlertDialog(
                        content: Text(t.translate('accountCreated')),
                        actions: [
                          TextButton(
                            onPressed: () {
                              Navigator.pop(context);
                              Navigator.pushReplacement(
                                context,
                                PageRouteBuilder(
                                  pageBuilder: (_, __, ___) => const HomeScreen(),
                                  transitionsBuilder: (context, animation, secondaryAnimation, child) {
                                    return FadeTransition(opacity: animation, child: child);
                                  },
                                ),
                              );
                            },
                            child: Text(t.translate('close')),
                          ),
                        ],
                      ),
                    );
                  }
                },
                child: Text(t.translate('signUp')),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
