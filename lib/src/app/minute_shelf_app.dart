import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../ads/ad_scope.dart';
import '../ads/rewarded_ad_service.dart';
import '../screens/home_screen.dart';
import '../services/notes_repository.dart';
import '../theme/app_theme.dart';
import '../viewmodels/notes_view_model.dart';

class MinuteShelfApp extends StatelessWidget {
  const MinuteShelfApp({super.key});

  @override
  Widget build(BuildContext context) {
    final adService = RewardedAdService()..initialize();
    return AdScope(
      service: adService,
      child: ChangeNotifierProvider(
        create: (_) => NotesViewModel(NotesRepository())..load(),
        child: MaterialApp(
          title: 'Minute Shelf',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.build(),
          home: const HomeScreen(),
        ),
      ),
    );
  }
}
