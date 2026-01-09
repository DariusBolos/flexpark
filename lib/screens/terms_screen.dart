import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/auth_service.dart';

class TermsScreen extends StatelessWidget {
  const TermsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final auth = context.read<AuthService>();
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('Terms & Conditions'),
        backgroundColor: theme.appBarTheme.backgroundColor,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Before you drive or rent parking, please review and accept:',
              style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    _Section(
                      title: 'Vehicle Care & Returns',
                      body:
                          'You agree to return vehicles/parking spots in the condition received, with no unauthorized modifications or damage. You will follow any host-provided instructions on fueling/charging, cleaning, and parking location.',
                    ),
                    _Section(
                      title: 'Safe Driving',
                      body:
                          'You will obey traffic laws, speed limits, parking rules, and avoid impaired or distracted driving. Only the verified renter may operate the vehicle.',
                    ),
                    _Section(
                      title: 'Liability & Insurance',
                      body:
                          'You acknowledge responsibility for fines, towing, damages, and violations incurred during your booking. You must maintain any required insurance or protections and cooperate with incident reporting.',
                    ),
                    _Section(
                      title: 'Late Returns & Extensions',
                      body:
                          'Late returns may incur additional fees. If you need more time, request an extension through the app before your booking ends.',
                    ),
                    _Section(
                      title: 'Prohibited Uses',
                      body:
                          'No racing, off-road use, commercial transport without permission, or illegal activity. Smoking or carrying hazardous materials is prohibited unless explicitly allowed.',
                    ),
                    _Section(
                      title: 'Data & Location',
                      body:
                          'You consent to necessary data processing for navigation, safety, and support. Location may be used to assist with routing, safety, and recovery of vehicles.',
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () async {
                  await auth.acceptTerms();
                  if (!context.mounted) return;
                  Navigator.pushReplacementNamed(context, '/map');
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: theme.colorScheme.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text('I Agree'),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () {
                  Navigator.pushReplacementNamed(context, '/map');
                },
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.white,
                  side: const BorderSide(color: Colors.white24),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text('Continue'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.body});
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          Text(
            body,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.white70, height: 1.4),
          ),
        ],
      ),
    );
  }
}

