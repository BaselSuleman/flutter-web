import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:mailer/mailer.dart';
import 'package:mailer/smtp_server.dart';

import '../../../../core/services/firebase_service.dart';
import '../../../../core/utils/app_colors.dart';
import '../../../../core/utils/app_styles.dart';
import '../../../../core/utils/social_links.dart';
import '../../../../core/widgets/custom_button.dart';

class ContactForm extends StatefulWidget {
  const ContactForm({super.key});

  @override
  State<ContactForm> createState() => _ContactFormState();
}

class _ContactFormState extends State<ContactForm> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _messageController = TextEditingController();
  final _nameController = TextEditingController();
  final _subjectController = TextEditingController();

  bool _sending = false;
  bool _sent = false;

  @override
  void dispose() {
    _emailController.dispose();
    _messageController.dispose();
    _nameController.dispose();
    _subjectController.dispose();
    super.dispose();
  }

  Future<void> _sendEmail() async {
    final String username = dotenv.env['EMAIL_USERNAME']!;
    final String password = dotenv.env['EMAIL_PASSWORD']!;

    final smtpServer = gmail(username, password);
    // Deliver the message to the portfolio owner with the visitor's details.
    final message = Message()
      ..from = Address(username, 'Portfolio Contact')
      ..recipients.add(SocialLinks.gmail)
      ..headers['Reply-To'] = _emailController.text
      ..subject = 'Portfolio: ${_subjectController.text}'
      ..text = 'Name: ${_nameController.text}\n'
          'Email: ${_emailController.text}\n\n'
          '${_messageController.text}';

    await send(message, smtpServer);
  }

  Future<void> _onSubmit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() => _sending = true);
    try {
      await _sendEmail();
      FirebaseService.instance.logWebsiteVisit(email: _emailController.text);
      if (!mounted) return;
      setState(() {
        _sending = false;
        _sent = true;
      });
      _showToast('Message sent — thanks for reaching out!', isError: false);
      _formKey.currentState?.reset();
      _nameController.clear();
      _emailController.clear();
      _subjectController.clear();
      _messageController.clear();
      Future.delayed(const Duration(seconds: 3), () {
        if (mounted) setState(() => _sent = false);
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _sending = false);
      _showToast('Could not send right now. Please email me directly.',
          isError: true);
    }
  }

  void _showToast(String text, {required bool isError}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.surface,
        content: Row(
          children: [
            Icon(
              isError ? Icons.error_outline : Icons.check_circle_outline,
              color: isError ? const Color(0xFFF87171) : const Color(0xFF34D399),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(text, style: AppStyles.s14.copyWith(color: AppColors.white)),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: AppColors.glass,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.border),
      ),
      child: AutofillGroup(
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Send a message',
                style: AppStyles.s24.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 22),
              TextFormField(
                controller: _nameController,
                style: AppStyles.s16.copyWith(color: Colors.white),
                textInputAction: TextInputAction.next,
                textCapitalization: TextCapitalization.words,
                autofillHints: const [AutofillHints.name],
                decoration: const InputDecoration(
                  labelText: 'Name',
                  prefixIcon: Icon(Icons.person_outline, size: 20),
                ),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Please enter your name' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _emailController,
                style: AppStyles.s16.copyWith(color: Colors.white),
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                autofillHints: const [AutofillHints.email],
                decoration: const InputDecoration(
                  labelText: 'E-mail',
                  prefixIcon: Icon(Icons.email_outlined, size: 20),
                ),
                validator: (v) {
                  if (v == null || v.isEmpty) return 'Please enter your email';
                  if (!RegExp(r'^\S+@\S+\.\S+$').hasMatch(v)) {
                    return 'Please enter a valid email address';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _subjectController,
                style: AppStyles.s16.copyWith(color: Colors.white),
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(
                  labelText: 'Subject',
                  prefixIcon: Icon(Icons.subject_outlined, size: 20),
                ),
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? 'Please enter a subject'
                    : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _messageController,
                maxLines: 5,
                style: AppStyles.s16.copyWith(color: Colors.white),
                decoration: const InputDecoration(
                  labelText: 'Your message',
                  alignLabelWithHint: true,
                  helperText: 'Tell me a bit about your project or idea.',
                ),
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? 'Please write a short message'
                    : null,
              ),
              const SizedBox(height: 28),
              CustomButton(
                label: _sent ? 'Message Sent' : 'Send Message',
                icon: _sent ? Icons.check_rounded : Icons.send_rounded,
                isLoading: _sending,
                onPressed: _onSubmit,
                backgroundColor: AppColors.primaryColor,
                width: double.infinity,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
