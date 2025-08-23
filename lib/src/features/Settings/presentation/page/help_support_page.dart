import 'package:synclist/src/config/svg/svgs.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:synclist/src/constant/custom_toast_notification.dart';
import 'package:toastification/toastification.dart';
import '../../../../widgets/permission_widget.dart';

class HelpSupportPage extends StatelessWidget {
  const HelpSupportPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Help & Support'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // FAQs Section
            PermissionWidget(
              permissions: [1, 2], // Assume permissions 1,2 are for viewing FAQs
              child: _buildSection(
                context,
                title: 'Frequently Asked Questions',
                icon: Icons.question_answer,
                onTap: () => _showFAQs(context),
              ),
            ),

            const SizedBox(height: 16),

            // Contact Support Section
            _buildSection(
              context,
              title: 'Contact Support',
              icon: Icons.headset_mic,
              onTap: () => _contactSupport(context),
            ),

            const SizedBox(height: 16),

            // Report a Problem Section
            PermissionWidget(
              permissions: [3], // Assume permission 3 is for reporting problems
              child: _buildSection(
                context,
                title: 'Report a Problem',
                icon: Icons.bug_report,
                onTap: () => _reportProblem(context),
              ),
            ),

            const SizedBox(height: 16),

            // App Information Section
            _buildSection(
              context,
              title: 'App Information',
              icon: Icons.info,
              onTap: () => _showAppInfo(context),
            ),

            const SizedBox(height: 32),

            // Version information at bottom
            Center(
              child: Column(
                children: [
                  const Text(
                    'Version 1.0.0',
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 8),
                  AssetSvg.logo.image()
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(
    BuildContext context, {
    required String title,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Icon(
                icon,
                size: 24,
                color: Theme.of(context).primaryColor,
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const Icon(
                Icons.arrow_forward_ios,
                size: 16,
                color: Colors.grey,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showFAQs(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => _FAQsPage(),
      ),
    );
  }

  void _contactSupport(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) => Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Contact Support',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            ListTile(
              leading: const Icon(Icons.email),
              title: const Text('Email'),
              subtitle: const Text('support@example.com'),
              onTap: () {
                // Implement email action
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.phone),
              title: const Text('Phone'),
              subtitle: const Text('+1 123 456 7890'),
              onTap: () {
                // Implement call action
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.chat),
              title: const Text('Live Chat'),
              onTap: () {
                // Implement live chat action
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  void _reportProblem(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => _ReportProblemPage(),
      ),
    );
  }

  void _showAppInfo(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('App Information'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text('Version: 1.0.0'),
            SizedBox(height: 8),
            Text('Build: 2023.01.01'),
            SizedBox(height: 8),
            Text('© 2023 Your Company'),
            SizedBox(height: 16),
            Text(
              'This app is designed to provide a boilerplate for mobile applications.',
              style: TextStyle(fontSize: 14),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}

class _FAQsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Frequently Asked Questions'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _faqList.length,
        itemBuilder: (context, index) {
          return ExpansionTile(
            title: Text(
              _faqList[index].question,
              style: const TextStyle(
                fontWeight: FontWeight.w500,
              ),
            ),
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                child: Text(_faqList[index].answer),
              ),
            ],
          );
        },
      ),
    );
  }

  final List<_FAQ> _faqList = [
    _FAQ(
      question: 'How do I reset my password?',
      answer:
          'You can reset your password by going to the login screen and clicking on "Forgot Password". Follow the instructions sent to your email to create a new password.',
    ),
    _FAQ(
      question: 'How can I update my profile information?',
      answer: 'Go to Settings > Profile and tap on the edit button next to the information you want to update.',
    ),
    _FAQ(
      question: 'Is my data secure?',
      answer:
          'Yes, we use industry-standard encryption to protect your data. Your personal information is never shared with third parties without your explicit consent.',
    ),
    _FAQ(
      question: 'How do I enable notifications?',
      answer: 'Go to Settings > Notifications and toggle on the types of notifications you want to receive.',
    ),
    _FAQ(
      question: 'Can I use the app offline?',
      answer:
          'Some features of the app are available offline, but for the full functionality, an internet connection is required.',
    ),
  ];
}

class _FAQ {
  final String question;
  final String answer;

  _FAQ({required this.question, required this.answer});
}

class _ReportProblemPage extends StatefulWidget {
  @override
  _ReportProblemPageState createState() => _ReportProblemPageState();
}

class _ReportProblemPageState extends State<_ReportProblemPage> {
  final _formKey = GlobalKey<FormState>();
  final _problemController = TextEditingController();
  String _selectedCategory = 'Bug';
  bool _isSubmitting = false;

  final List<String> _categories = [
    'Bug',
    'Feature Request',
    'Performance Issue',
    'UI/UX Issue',
    'Other',
  ];

  @override
  void dispose() {
    _problemController.dispose();
    super.dispose();
  }

  void _submitReport() {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isSubmitting = true;
      });

      // Simulate API call
      Future.delayed(const Duration(seconds: 2), () {
        setState(() {
          _isSubmitting = false;
        });

        // Show success message and pop
        customToastNotification(context, 'Problem reported successfully!', ToastificationType.success);
        Navigator.pop(context);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Report a Problem'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Please provide details about the issue you encountered:',
                style: TextStyle(fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 16),

              // Category dropdown
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(
                  labelText: 'Category',
                  border: OutlineInputBorder(),
                ),
                value: _selectedCategory,
                items: _categories.map((category) {
                  return DropdownMenuItem(
                    value: category,
                    child: Text(category),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedCategory = value!;
                  });
                },
              ),
              const SizedBox(height: 16),

              // Problem description
              TextFormField(
                controller: _problemController,
                decoration: const InputDecoration(
                  labelText: 'Describe the problem',
                  border: OutlineInputBorder(),
                  alignLabelWithHint: true,
                ),
                maxLines: 5,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please describe the problem';
                  }
                  if (value.trim().length < 10) {
                    return 'Please provide more details';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Attach screenshot option
              OutlinedButton.icon(
                onPressed: () {
                  // Implement screenshot attachment
                },
                icon: const Icon(Icons.attach_file),
                label: const Text('Attach Screenshot'),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  minimumSize: const Size(double.infinity, 0),
                ),
              ),
              const SizedBox(height: 24),

              // Submit button
              ElevatedButton(
                onPressed: _isSubmitting ? null : _submitReport,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  minimumSize: const Size(double.infinity, 0),
                ),
                child: _isSubmitting ? const CircularProgressIndicator() : const Text('Submit Report'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
