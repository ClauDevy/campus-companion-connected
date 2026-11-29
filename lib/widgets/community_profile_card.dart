import 'package:flutter/material.dart';

import '../app_theme.dart';
import '../models/random_user.dart';
import '../screens/community_profile_screen.dart';
import '../services/user_service.dart';
import 'user_avatar.dart';

/// Home-screen card that loads a random community profile from the web API.
/// States: loading, success (tap for details + REFRESH) and error (RETRY).
class CommunityProfileCard extends StatefulWidget {
  const CommunityProfileCard({super.key});

  @override
  State<CommunityProfileCard> createState() => _CommunityProfileCardState();
}

class _CommunityProfileCardState extends State<CommunityProfileCard> {
  RandomUser? _user;
  String? _error;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    // Request once when the card starts (never inside build()).
    _loadUser();
  }

  Future<void> _loadUser() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final RandomUser user = await UserService.fetchUser();
      if (!mounted) return;
      setState(() {
        _user = user;
        _loading = false;
      });
    } on UserServiceException catch (e) {
      if (!mounted) return;
      setState(() {
        _error = e.message;
        _loading = false;
      });
    }
  }

  void _openDetail(RandomUser user) {
    // Pass the exact user shown on the card; the detail screen never refetches.
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (BuildContext context) => CommunityProfileScreen(user: user),
      ),
    );
  }

  Widget _actionButton(String label, IconData icon, VoidCallback onPressed) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, size: 18),
      label: Text(label),
      style: ElevatedButton.styleFrom(
        backgroundColor: kGreen,
        foregroundColor: Colors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        textStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildContent() {
    if (_loading) {
      return const Row(
        children: <Widget>[
          SizedBox(
            width: 24,
            height: 24,
            child: CircularProgressIndicator(strokeWidth: 3, color: kGreen),
          ),
          SizedBox(width: 14),
          Text('Loading community profile...'),
        ],
      );
    }

    if (_error != null) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              const Icon(Icons.error_outline, color: Colors.red),
              const SizedBox(width: 10),
              Expanded(child: Text(_error!)),
            ],
          ),
          const SizedBox(height: 12),
          _actionButton('RETRY', Icons.refresh, _loadUser),
        ],
      );
    }

    final RandomUser? user = _user;
    if (user == null) {
      return const Text('No profile loaded yet.');
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        InkWell(
          onTap: () => _openDetail(user),
          child: Row(
            children: <Widget>[
              UserAvatar(url: user.pictureLarge, size: 72),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      user.fullName,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: kTextDark,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      user.email,
                      style: const TextStyle(fontSize: 11, color: kTextMuted),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Tap to view details',
                      style: TextStyle(fontSize: 11, color: kGreen),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        _actionButton('REFRESH', Icons.refresh, _loadUser),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      margin: EdgeInsets.zero,
      color: kLightGreen,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: kBorderGreen),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: _buildContent(),
      ),
    );
  }
}
