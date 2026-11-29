import 'package:flutter/material.dart';

import '../app_theme.dart';
import '../models/campus_resource.dart';

/// Detail screen. The selected [CampusResource] is passed through the
/// constructor from the Home screen.
class ResourceDetailScreen extends StatelessWidget {
  const ResourceDetailScreen({super.key, required this.resource});

  final CampusResource resource;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Resource Details')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(28, 28, 28, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Center(
              child: Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: kLightGreen,
                  shape: BoxShape.circle,
                  border: Border.all(color: kGreen, width: 1.5),
                ),
                child: const Icon(Icons.apartment, size: 44, color: kGreen),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              resource.title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: kTextDark,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Description',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: kGreen,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              resource.description,
              style: const TextStyle(fontSize: 13, color: Colors.black87),
            ),
            const SizedBox(height: 20),
            Text(
              'Rating: ${resource.rating.toStringAsFixed(1)} / 5',
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Resource ID: ${resource.id}',
              style: const TextStyle(fontSize: 12, color: kTextMuted),
            ),
          ],
        ),
      ),
    );
  }
}
