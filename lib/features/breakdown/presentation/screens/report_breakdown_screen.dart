import 'package:flutter/material.dart';
import 'package:roadresq/shared/utils/validators.dart';
import 'package:roadresq/shared/widgets/primary_button.dart';

class ReportBreakdownScreen extends StatefulWidget {
  const ReportBreakdownScreen({super.key});

  @override
  State<ReportBreakdownScreen> createState() => _ReportBreakdownScreenState();
}

class _ReportBreakdownScreenState extends State<ReportBreakdownScreen> {
  final _formKey = GlobalKey<FormState>();
  String _breakdownCategory = 'Flat Tyre';
  String _description = '';
  bool _isLoading = false;

  final _categories = ['Flat Tyre', 'Battery Problem', 'Fuel Issue', 'Engine Problem', 'Accident', 'Overheating', 'Other'];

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
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Breakdown request submitted')));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Report a Breakdown')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text('Share the issue with our support team so help can be dispatched quickly.'),
                const SizedBox(height: 24),
                DropdownButtonFormField<String>(
                  value: _breakdownCategory,
                  decoration: const InputDecoration(labelText: 'Issue Category'),
                  items: _categories.map((category) => DropdownMenuItem(value: category, child: Text(category))).toList(),
                  onChanged: (value) {
                    setState(() {
                      _breakdownCategory = value ?? _breakdownCategory;
                    });
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  maxLines: 4,
                  decoration: const InputDecoration(labelText: 'Issue Description'),
                  validator: (value) => Validators.requiredField(value, 'Issue Description'),
                  onSaved: (value) => _description = value?.trim() ?? '',
                ),
                const SizedBox(height: 16),
                PrimaryButton(label: 'Submit Report', isLoading: _isLoading, onPressed: _submit),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
