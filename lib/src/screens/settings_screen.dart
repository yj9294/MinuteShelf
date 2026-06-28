import 'package:flutter/material.dart';

import 'static_page_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 24),
          children: const [
            _SettingsHeader(),
            SizedBox(height: 24),
            _SettingsSectionLabel('Policies'),
            SizedBox(height: 10),
            _SettingsGroup(
              children: [
                _SettingsLinkTile(
                  title: 'Privacy Policy',
                  subtitle: 'How Minute Shelf handles local data',
                  pageTitle: 'Privacy Policy',
                  content:
                      'Minute Shelf stores your notes only on this device using local app storage. The app does not require sign-in, does not upload note content to a server, and does not share your writing with third parties in this build.',
                ),
                _SettingsDivider(),
                _SettingsLinkTile(
                  title: 'Terms of Use',
                  subtitle: 'Simple rules for using the app',
                  pageTitle: 'Terms of Use',
                  content:
                      'Minute Shelf is provided as a lightweight local note-taking tool. You are responsible for the content you create and for backing up anything important through your own device management. The app is offered as-is without a guarantee of uninterrupted availability.',
                ),
              ],
            ),
            SizedBox(height: 24),
            _SettingsSectionLabel('Help'),
            SizedBox(height: 10),
            _SettingsGroup(
              children: [
                _SettingsLinkTile(
                  title: 'Support',
                  subtitle: 'Help and contact placeholder',
                  pageTitle: 'Support',
                  content:
                      'Thanks for using Minute Shelf. For support, replace this page with your actual contact details before release, such as a support email, FAQ link, or product site.',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _SettingsSectionLabel extends StatelessWidget {
  const _SettingsSectionLabel(this.title);

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Text(title, style: Theme.of(context).textTheme.titleMedium),
    );
  }
}

class _SettingsGroup extends StatelessWidget {
  const _SettingsGroup({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(children: children),
    );
  }
}

class _SettingsDivider extends StatelessWidget {
  const _SettingsDivider();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: Divider(height: 1),
    );
  }
}

class _SettingsHeader extends StatelessWidget {
  const _SettingsHeader();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFFFF8F1), Color(0xFFF5E8D9)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: const Color(0xFFE8D8C7)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: const BoxDecoration(
                  color: Color(0xFFE6785E),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.auto_stories_rounded,
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Minute Shelf',
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Version 1.0',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: const Color(0xFF7C6F63),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            'A local-first note shelf for ideas, reminders, and everyday capture.',
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: const Color(0xFF6B6056)),
          ),
        ],
      ),
    );
  }
}

class _SettingsLinkTile extends StatelessWidget {
  const _SettingsLinkTile({
    required this.title,
    required this.subtitle,
    required this.pageTitle,
    required this.content,
  });

  final String title;
  final String subtitle;
  final String pageTitle;
  final String content;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (_) =>
                StaticPageScreen(title: pageTitle, content: content),
          ),
        );
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 6),
                  Text(subtitle, style: Theme.of(context).textTheme.bodyMedium),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: const Color(0xFFF5EEE5),
                borderRadius: BorderRadius.circular(999),
              ),
              child: const Icon(
                Icons.chevron_right_rounded,
                size: 20,
                color: Color(0xFF5B534B),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
