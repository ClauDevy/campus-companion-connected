import 'package:flutter/material.dart';

import '../app_theme.dart';

/// Student profile screen opened from Home with Navigator.push.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // The AppBar shows a back arrow automatically because this route was pushed.
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
          child: Column(
            children: <Widget>[
              Container(
                width: 90,
                height: 90,
                decoration: BoxDecoration(
                  color: kLightGreen,
                  shape: BoxShape.circle,
                  border: Border.all(color: kGreen, width: 1.5),
                ),
                child: const Icon(Icons.person, size: 46, color: kGreen),
              ),
              const SizedBox(height: 16),
              const Text(
                'Juan Dela Cruz',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: kTextDark,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'BSCS / 3 - 1',
                style: TextStyle(fontSize: 12, color: kTextMuted),
              ),
              const SizedBox(height: 12),
              const Text(
                'Sample student identity for the Campus Companion app.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 44,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kGreen,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    textStyle: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  child: const Text('BACK TO HOME'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
