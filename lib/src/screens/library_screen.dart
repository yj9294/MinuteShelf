import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../viewmodels/notes_view_model.dart';
import '../widgets/empty_state.dart';
import '../widgets/note_card.dart';
import '../widgets/shelf_chip.dart';
import 'editor_screen.dart';

class LibraryScreen extends StatelessWidget {
  const LibraryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<NotesViewModel>(
      builder: (context, viewModel, _) {
        return Scaffold(
          appBar: AppBar(title: const Text('Library')),
          body: SafeArea(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
              children: [
                TextField(
                  onChanged: viewModel.setSearchQuery,
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Icons.search_rounded),
                    hintText: 'Search notes, shelves, or phrases',
                  ),
                ),
                const SizedBox(height: 14),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: viewModel.shelves.map((shelf) {
                      return Padding(
                        padding: const EdgeInsets.only(right: 10),
                        child: ShelfChip(
                          label: shelf,
                          isSelected: shelf == viewModel.selectedShelf,
                          onTap: () => viewModel.setSelectedShelf(shelf),
                        ),
                      );
                    }).toList(),
                  ),
                ),
                const SizedBox(height: 18),
                if (viewModel.filteredNotes.isEmpty)
                  EmptyState(
                    title: 'No matching notes',
                    body:
                        'Try a different search or shelf filter, or create something new.',
                    buttonLabel: 'Create note',
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => const EditorScreen(),
                        ),
                      );
                    },
                  )
                else
                  ...viewModel.filteredNotes.map(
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
              ],
            ),
          ),
        );
      },
    );
  }
}
