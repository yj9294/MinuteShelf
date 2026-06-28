import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../theme/app_theme.dart';
import '../viewmodels/notes_view_model.dart';
import '../widgets/app_shell.dart';
import '../widgets/empty_state.dart';
import '../widgets/note_card.dart';
import '../widgets/section_title.dart';
import '../widgets/stat_card.dart';
import 'editor_screen.dart';
import 'library_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<NotesViewModel>(
      builder: (context, viewModel, _) {
        if (viewModel.isLoading) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        return AppShell(
          title: 'Minute Shelf',
          subtitle: 'Quick capture for thoughts you want to keep close.',
          actions: [
            IconButton.filledTonal(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const SettingsScreen(),
                  ),
                );
              },
              icon: const Icon(Icons.tune_rounded),
            ),
          ],
          floatingActionButton: FloatingActionButton.extended(
            onPressed: () => _openComposer(context),
            backgroundColor: AppTheme.coral,
            foregroundColor: Colors.white,
            icon: const Icon(Icons.edit_rounded),
            label: const Text('Capture'),
          ),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 110),
            children: [
              Row(
                children: [
                  Expanded(
                    child: StatCard(
                      label: 'Notes today',
                      value: '${viewModel.todayCount}',
                      color: AppTheme.coral,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: StatCard(
                      label: 'Total notes',
                      value: '${viewModel.totalCount}',
                      color: AppTheme.ink,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              SectionTitle(
                'Pinned moments',
                action: TextButton(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const LibraryScreen(),
                      ),
                    );
                  },
                  child: const Text('Open library'),
                ),
              ),
              const SizedBox(height: 12),
              if (viewModel.pinnedNotes.isEmpty)
                EmptyState(
                  title: 'Pin your best notes',
                  body:
                      'Create a note and mark it pinned to keep your important thoughts in reach.',
                  buttonLabel: 'Write a note',
                  onPressed: () => _openComposer(context),
                )
              else
                ...viewModel.pinnedNotes.map(
                  (note) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: NoteCard(
                      note: note,
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => EditorScreen(note: note),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              const SizedBox(height: 20),
              const SectionTitle('Recent shelf activity'),
              const SizedBox(height: 12),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFFCF7),
                  borderRadius: BorderRadius.circular(28),
                  border: Border.all(color: AppTheme.border),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Shelf snapshot',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'A quiet overview of where your notes are stacking up.',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 14),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: viewModel.shelfCounts.entries.map((entry) {
                        return Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF7F1E8),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            '${entry.key} · ${entry.value}',
                            style: Theme.of(context).textTheme.labelLarge,
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              const SectionTitle('Recent notes'),
              const SizedBox(height: 12),
              if (viewModel.recentNotes.isEmpty)
                EmptyState(
                  title: 'Your shelf starts here',
                  body:
                      'Minute Shelf is built for fast note capture with enough structure to find things later.',
                  buttonLabel: 'Create first note',
                  onPressed: () => _openComposer(context),
                )
              else
                ...viewModel.recentNotes.map(
                  (note) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: NoteCard(
                      note: note,
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => EditorScreen(note: note),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              const SizedBox(height: 6),
              FilledButton.tonalIcon(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const LibraryScreen(),
                    ),
                  );
                },
                icon: const Icon(Icons.library_books_rounded),
                label: const Text('Browse all notes'),
              ),
            ],
          ),
        );
      },
    );
  }

  void _openComposer(BuildContext context) {
    Navigator.of(
      context,
    ).push(MaterialPageRoute<void>(builder: (_) => const EditorScreen()));
  }
}
