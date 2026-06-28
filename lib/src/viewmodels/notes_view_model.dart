import 'dart:math';

import 'package:flutter/foundation.dart';

import '../models/note.dart';
import '../services/notes_repository.dart';

class NotesViewModel extends ChangeNotifier {
  NotesViewModel(this._repository);

  final NotesRepository _repository;

  final List<Note> _notes = <Note>[];
  bool _isLoading = true;
  String _searchQuery = '';
  String _selectedShelf = 'All';

  bool get isLoading => _isLoading;
  String get searchQuery => _searchQuery;
  String get selectedShelf => _selectedShelf;
  List<Note> get notes => List<Note>.unmodifiable(_notes);

  Future<void> load() async {
    _isLoading = true;
    notifyListeners();
    final items = await _repository.loadNotes();
    _notes
      ..clear()
      ..addAll(items);
    _isLoading = false;
    notifyListeners();
  }

  List<String> get shelves {
    final values = _notes.map((note) => note.shelf).toSet().toList()..sort();
    return <String>['All', ...values];
  }

  List<Note> get pinnedNotes =>
      _notes.where((note) => note.isPinned).take(4).toList();

  List<Note> get recentNotes => filteredNotes.take(6).toList();

  List<Note> get filteredNotes {
    final query = _searchQuery.trim().toLowerCase();
    return _notes.where((note) {
      final matchesShelf =
          _selectedShelf == 'All' || note.shelf == _selectedShelf;
      final haystack = '${note.displayTitle} ${note.body} ${note.shelf}'
          .toLowerCase();
      final matchesQuery = query.isEmpty || haystack.contains(query);
      return matchesShelf && matchesQuery;
    }).toList()..sort((a, b) {
      if (a.isPinned != b.isPinned) {
        return a.isPinned ? -1 : 1;
      }
      return b.updatedAt.compareTo(a.updatedAt);
    });
  }

  int get todayCount {
    final now = DateTime.now();
    return _notes.where((note) {
      return note.createdAt.year == now.year &&
          note.createdAt.month == now.month &&
          note.createdAt.day == now.day;
    }).length;
  }

  int get totalCount => _notes.length;

  Map<String, int> get shelfCounts {
    final counts = <String, int>{};
    for (final note in _notes) {
      counts.update(note.shelf, (value) => value + 1, ifAbsent: () => 1);
    }
    return counts;
  }

  Future<void> addNote({
    required String title,
    required String body,
    required String shelf,
    required String mood,
    required bool isPinned,
  }) async {
    final now = DateTime.now();
    _notes.insert(
      0,
      Note(
        id: _createId(),
        title: title.trim(),
        body: body.trim(),
        shelf: shelf.trim().isEmpty ? 'Quick Notes' : shelf.trim(),
        mood: mood,
        isPinned: isPinned,
        createdAt: now,
        updatedAt: now,
      ),
    );
    await _persist();
  }

  Future<void> updateNote(Note note) async {
    final index = _notes.indexWhere((item) => item.id == note.id);
    if (index == -1) {
      return;
    }
    _notes[index] = note.copyWith(updatedAt: DateTime.now());
    await _persist();
  }

  Future<void> deleteNote(String id) async {
    _notes.removeWhere((note) => note.id == id);
    await _persist();
  }

  void setSearchQuery(String value) {
    _searchQuery = value;
    notifyListeners();
  }

  void setSelectedShelf(String value) {
    _selectedShelf = value;
    notifyListeners();
  }

  String _createId() {
    final millis = DateTime.now().millisecondsSinceEpoch;
    final randomPart = Random().nextInt(999999).toString().padLeft(6, '0');
    return '$millis-$randomPart';
  }

  Future<void> _persist() async {
    await _repository.saveNotes(_notes);
    notifyListeners();
  }
}
