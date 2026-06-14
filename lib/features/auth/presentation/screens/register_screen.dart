import 'package:flutter/material.dart';
import 'package:roadresq/core/constants/app_colors.dart';
import 'package:roadresq/shared/utils/validators.dart';
import 'package:roadresq/shared/widgets/primary_button.dart';
import 'package:roadresq/routes.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final Map<String, String> _formData = {};
  bool _isLoading = false;

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    _formKey.currentState!.save();
    setState(() {
      _isLoading = true;
    });
    Future.delayed(const Duration(seconds: 1), () {
      setState(() {
        _isLoading = false;
      });
      Navigator.pushReplacementNamed(context, Routes.home);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Register')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                decoration: const InputDecoration(labelText: 'Full Name'),
                validator: (value) => Validators.requiredField(value, 'Full Name'),
                onSaved: (value) => _formData['name'] = value?.trim() ?? '',
              ),
              const SizedBox(height: 16),
              TextFormField(
                decoration: const InputDecoration(labelText: AppStrings.email),
                keyboardType: TextInputType.emailAddress,
                validator: Validators.email,
                onSaved: (value) => _formData['email'] = value?.trim() ?? '',
              ),
              const SizedBox(height: 16),
              TextFormField(
                obscureText: true,
                decoration: const InputDecoration(labelText: AppStrings.password),
                validator: Validators.password,
                onSaved: (value) => _formData['password'] = value?.trim() ?? '',
              ),
              const SizedBox(height: 16),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Phone Number'),
                keyboardType: TextInputType.phone,
                validator: (value) => Validators.requiredField(value, 'Phone Number'),
                onSaved: (value) => _formData['phone'] = value?.trim() ?? '',
              ),
              const SizedBox(height: 16),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Vehicle Type'),
                validator: (value) => Validators.requiredField(value, 'Vehicle Type'),
                onSaved: (value) => _formData['vehicleType'] = value?.trim() ?? '',
              ),
              const SizedBox(height: 16),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Vehicle Model'),
                validator: (value) => Validators.requiredField(value, 'Vehicle Model'),
                onSaved: (value) => _formData['vehicleModel'] = value?.trim() ?? '',
              ),
              const SizedBox(height: 16),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Emergency Contact'),
                keyboardType: TextInputType.phone,
                validator: (value) => Validators.requiredField(value, 'Emergency Contact'),
                onSaved: (value) => _formData['emergencyContact'] = value?.trim() ?? '',
              ),
              const SizedBox(height: 16),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Blood Group'),
                validator: (value) => Validators.requiredField(value, 'Blood Group'),
                onSaved: (value) => _formData['bloodGroup'] = value?.trim() ?? '',
              ),
              const SizedBox(height: 32),
              PrimaryButton(label: 'Create Account', isLoading: _isLoading, onPressed: _submit),
              const SizedBox(height: 16),
              TextButton(
                onPressed: () => Navigator.pushReplacementNamed(context, Routes.login),
                child: const Text('Already have an account? Login'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
