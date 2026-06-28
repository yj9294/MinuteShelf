import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../ads/ad_scope.dart';
import '../ads/rewarded_ad_service.dart';
import '../models/note.dart';
import '../theme/app_theme.dart';
import '../viewmodels/notes_view_model.dart';

class EditorScreen extends StatefulWidget {
  const EditorScreen({this.note, super.key});

  final Note? note;

  @override
  State<EditorScreen> createState() => _EditorScreenState();
}

class _EditorScreenState extends State<EditorScreen> {
  late final TextEditingController _titleController;
  late final TextEditingController _bodyController;
  late final TextEditingController _shelfController;
  late String _mood;
  late bool _isPinned;
  bool _isSaving = false;

  bool get _isEditing => widget.note != null;

  @override
  void initState() {
    super.initState();
    final note = widget.note;
    _titleController = TextEditingController(text: note?.title ?? '');
    _bodyController = TextEditingController(text: note?.body ?? '');
    _shelfController = TextEditingController(
      text: note?.shelf ?? 'Quick Notes',
    );
    _mood = note?.mood ?? 'coral';
    _isPinned = note?.isPinned ?? false;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _bodyController.dispose();
    _shelfController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: AppTheme.ivory,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text(_isEditing ? 'Edit note' : 'New note'),
        actions: [
          if (_isEditing)
            IconButton(
              onPressed: _delete,
              icon: const Icon(Icons.delete_outline_rounded),
            ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 24),
          children: [
            Text(
              _isEditing
                  ? 'Refresh your note and keep the good parts pinned.'
                  : 'Capture the thought while it is fresh.',
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: 18),
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Title',
                hintText: 'Give this moment a short name',
              ),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: _bodyController,
              maxLines: 10,
              minLines: 8,
              decoration: const InputDecoration(
                labelText: 'Body',
                hintText: 'Write what you want to remember',
                alignLabelWithHint: true,
              ),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: _shelfController,
              decoration: const InputDecoration(
                labelText: 'Shelf',
                hintText: 'Quick Notes, Ideas, Journal...',
              ),
            ),
            const SizedBox(height: 18),
            Text('Mood color', style: theme.textTheme.titleMedium),
            const SizedBox(height: 12),
            Wrap(
              spacing: 12,
              children: ['coral', 'sage', 'gold', 'sky'].map((mood) {
                final color = AppTheme.moodColor(mood);
                final selected = _mood == mood;
                return GestureDetector(
                  onTap: () => setState(() => _mood = mood),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: selected ? AppTheme.ink : Colors.white,
                        width: selected ? 3 : 1,
                      ),
                    ),
                    child: selected
                        ? const Icon(Icons.check_rounded, color: Colors.white)
                        : null,
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 18),
            SwitchListTile.adaptive(
              value: _isPinned,
              onChanged: (value) => setState(() => _isPinned = value),
              title: const Text('Pin this note'),
              subtitle: const Text(
                'Pinned notes stay visible on the dashboard.',
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
                side: const BorderSide(color: AppTheme.border),
              ),
              tileColor: Colors.white,
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _isSaving ? null : _save,
              style: FilledButton.styleFrom(
                backgroundColor: AppTheme.coral,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: Text(
                _isSaving
                    ? 'Checking ad...'
                    : (_isEditing ? 'Save changes' : 'Save note'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _save() async {
    final body = _bodyController.text.trim();
    if (body.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('A note needs at least a little text.')),
      );
      return;
    }

    setState(() => _isSaving = true);
    final adDecision = await AdScope.of(context).handleEligibleSave();
    if (!mounted) {
      return;
    }

    if (adDecision == SaveAdDecision.blockForOffline) {
      setState(() => _isSaving = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Network access is required before this save can continue.',
          ),
        ),
      );
      return;
    }

    final viewModel = context.read<NotesViewModel>();
    if (_isEditing) {
      final current = widget.note!;
      await viewModel.updateNote(
        current.copyWith(
          title: _titleController.text.trim(),
          body: body,
          shelf: _shelfController.text.trim().isEmpty
              ? 'Quick Notes'
              : _shelfController.text.trim(),
          mood: _mood,
          isPinned: _isPinned,
        ),
      );
    } else {
      await viewModel.addNote(
        title: _titleController.text.trim(),
        body: body,
        shelf: _shelfController.text.trim(),
        mood: _mood,
        isPinned: _isPinned,
      );
    }

    if (!mounted) {
      return;
    }
    setState(() => _isSaving = false);
    Navigator.of(context).pop();
  }

  Future<void> _delete() async {
    final note = widget.note;
    if (note == null) {
      return;
    }
    await context.read<NotesViewModel>().deleteNote(note.id);
    if (!mounted) {
      return;
    }
    Navigator.of(context).pop();
  }
}
