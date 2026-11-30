import 'package:flutter/material.dart';

import '../app_theme.dart';
import '../data/campus_resources.dart';
import '../models/campus_resource.dart';
import '../widgets/app_drawer.dart';
import '../widgets/community_profile_card.dart';
import '../widgets/resource_tile.dart';
import 'profile_screen.dart';
import 'resource_detail_screen.dart';

/// Home: welcome card, community profile (web API) and campus resources.
/// The whole page is one scrollable list.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Campus Companion')),
      drawer: const AppDrawer(current: AppDestination.home),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: <Widget>[
          _WelcomeCard(
            onOpenProfile: () {
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (BuildContext context) => const ProfileScreen(),
                ),
              );
            },
          ),
          const SizedBox(height: 24),
          const SectionHeading('Community Profile'),
          const SizedBox(height: 10),
          const CommunityProfileCard(),
          const SizedBox(height: 24),
          const SectionHeading('Campus Resources'),
          const SizedBox(height: 10),
          for (final CampusResource resource in campusResources)
            ResourceTile(
              resource: resource,
              onTap: () {
                // Pass the selected resource to the detail screen.
                Navigator.push(
                  context,
                  MaterialPageRoute<void>(
                    builder: (BuildContext context) =>
                        ResourceDetailScreen(resource: resource),
                  ),
                );
              },
            ),
        ],
      ),
    );
  }
}

class _WelcomeCard extends StatelessWidget {
  const _WelcomeCard({required this.onOpenProfile});

  final VoidCallback onOpenProfile;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kLightGreen,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: kBorderGreen),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const Text(
            'Welcome to the Connected Campus Hub',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: kTextDark,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Browse campus resources and meet the community.',
            style: TextStyle(fontSize: 12, color: kTextMuted),
          ),
          const SizedBox(height: 12),
          ElevatedButton.icon(
            onPressed: onOpenProfile,
            icon: const Icon(Icons.person, size: 18),
            label: const Text('VIEW MY PROFILE'),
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
          ),
        ],
      ),
    );
  }
}
