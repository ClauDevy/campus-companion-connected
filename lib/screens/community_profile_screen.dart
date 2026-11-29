import 'package:flutter/material.dart';

import '../app_theme.dart';
import '../models/random_user.dart';
import '../widgets/user_avatar.dart';

/// Detail view for the exact community profile that was shown on Home.
/// Shows only non-authentication fields (no password, salt or hashes).
class CommunityProfileScreen extends StatelessWidget {
  const CommunityProfileScreen({super.key, required this.user});

  final RandomUser user;

  static String _orDash(String value) => value.isEmpty ? '\u2014' : value;

  static String _join(List<String> parts, [String separator = ', ']) {
    final String text = parts.where((String p) => p.isNotEmpty).join(separator);
    return text.isEmpty ? '\u2014' : text;
  }

  @override
  Widget build(BuildContext context) {
    final List<MapEntry<String, String>> lines = <MapEntry<String, String>>[
      MapEntry<String, String>('Email', _orDash(user.email)),
      MapEntry<String, String>('Phone', _orDash(user.phone)),
      MapEntry<String, String>('Cell', _orDash(user.cell)),
      MapEntry<String, String>(
        'City / Country',
        _join(<String>[user.city, user.country]),
      ),
      MapEntry<String, String>('Gender', _orDash(user.gender)),
      MapEntry<String, String>('Nationality', _orDash(user.nationality)),
      MapEntry<String, String>('Username', _orDash(user.username)),
      MapEntry<String, String>('UUID', _orDash(user.uuid)),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Profile Detail')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Center(child: UserAvatar(url: user.pictureLarge, size: 110)),
              const SizedBox(height: 16),
              Center(
                child: Text(
                  user.fullName,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: kTextDark,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              ...lines.map(
                (MapEntry<String, String> line) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Text.rich(
                    TextSpan(
                      style: const TextStyle(
                        fontSize: 13,
                        height: 1.4,
                        color: Colors.black87,
                      ),
                      children: <InlineSpan>[
                        TextSpan(
                          text: '${line.key}: ',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: kGreen,
                          ),
                        ),
                        TextSpan(text: line.value),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Generated sample data, not a real person',
                style: TextStyle(
                  fontSize: 11,
                  fontStyle: FontStyle.italic,
                  color: kTextMuted,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
