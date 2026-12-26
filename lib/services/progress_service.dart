import 'package:material_ui/material_ui.dart';

import '../core/storage/storage_service.dart';

class ProgressService {
  static final ProgressService instance = ProgressService._();
  ProgressService._();

  static const String _lessonsKey = 'progress_completed_lessons';
  static const String _quizKey = 'progress_quiz_history';
  static const String _flashcardsKey = 'progress_learned_flashcards';
  static const String _challengesKey = 'progress_completed_challenges';
  static const String _scenariosKey = 'progress_completed_scenarios';
  static const String _checklistsKey = 'progress_checklists';
  static const String _recentKey = 'progress_recently_viewed';
  static const String _bookmarksKey = 'progress_bookmarks';
  static const String _casesKey = 'progress_problem_cases';

  final ValueNotifier<int> revision = ValueNotifier<int>(0);

  void _notify() => revision.value++;

  List<String> _list(String key) =>
      List<String>.of(StorageService.instance.getStringList(key));

  Future<void> _saveList(String key, List<String> value) async {
    await StorageService.instance.setStringList(key, value);
    _notify();
  }

  Set<String> get completedLessons => _list(_lessonsKey).toSet();
  Set<String> get learnedFlashcards => _list(_flashcardsKey).toSet();
  Set<String> get completedChallenges => _list(_challengesKey).toSet();
  Set<String> get completedScenarios => _list(_scenariosKey).toSet();
  Set<String> get bookmarks => _list(_bookmarksKey).toSet();
  List<String> get recentlyViewed => _list(_recentKey);

  List<Map<String, dynamic>> get quizHistory =>
      StorageService.instance.getJsonList(_quizKey);

  List<Map<String, dynamic>> get problemCases =>
      StorageService.instance.getJsonList(_casesKey);

  Map<String, List<bool>> get checklistStates {
    final Map<String, dynamic> raw =
        StorageService.instance.getJson('progress_checklist_states');
    return raw.map(
      (String key, dynamic value) => MapEntry<String, List<bool>>(
        key,
        value is List
            ? value.map((dynamic e) => e == true).toList(growable: true)
            : <bool>[],
      ),
    );
  }

  Future<void> markLessonCompleted(String id) async {
    final Set<String> items = completedLessons;
    if (items.add(id)) await _saveList(_lessonsKey, items.toList());
  }

  Future<void> markFlashcardLearned(String id, {bool learned = true}) async {
    final Set<String> items = learnedFlashcards;
    if (learned) {
      items.add(id);
    } else {
      items.remove(id);
    }
    await _saveList(_flashcardsKey, items.toList());
  }

  Future<void> markChallengeCompleted(String dateKey) async {
    final Set<String> items = completedChallenges;
    if (items.add(dateKey)) await _saveList(_challengesKey, items.toList());
  }

  Future<void> markScenarioCompleted(String id) async {
    final Set<String> items = completedScenarios;
    if (items.add(id)) await _saveList(_scenariosKey, items.toList());
  }

  Future<void> toggleBookmark(String id) async {
    final Set<String> items = bookmarks;
    if (items.contains(id)) {
      items.remove(id);
    } else {
      items.add(id);
    }
    await _saveList(_bookmarksKey, items.toList());
  }

  Future<void> saveChecklist(String id, List<bool> checked) async {
    final Map<String, dynamic> raw =
        StorageService.instance.getJson('progress_checklist_states');
    raw[id] = checked;
    await StorageService.instance.setJson('progress_checklist_states', raw);
    _notify();
  }

  Future<void> addQuizResult(int score, int total) async {
    final List<Map<String, dynamic>> history = quizHistory;
    history.insert(
      0,
      <String, dynamic>{
        'score': score,
        'total': total,
        'date': DateTime.now().toIso8601String(),
        'percent': total == 0 ? 0 : ((score / total) * 100).round(),
      },
    );
    final List<Map<String, dynamic>> trimmed =
        history.length > 30 ? history.sublist(0, 30) : history;
    await StorageService.instance.setJsonList(_quizKey, trimmed);
    _notify();
  }

  Future<void> logProblemCase(String problemId, String note) async {
    final List<Map<String, dynamic>> cases = problemCases;
    cases.insert(
      0,
      <String, dynamic>{
        'problemId': problemId,
        'note': note,
        'date': DateTime.now().toIso8601String(),
      },
    );
    await StorageService.instance.setJsonList(
      _casesKey,
      cases.length > 20 ? cases.sublist(0, 20) : cases,
    );
    _notify();
  }

  Future<void> recordView(String id) async {
    final List<String> recent = recentlyViewed;
    recent.remove(id);
    recent.insert(0, id);
    await _saveList(
      _recentKey,
      recent.length > 10 ? recent.sublist(0, 10) : recent,
    );
  }

  int get bestQuizPercent {
    if (quizHistory.isEmpty) return 0;
    return quizHistory
        .map((Map<String, dynamic> e) => (e['percent'] as num?)?.toInt() ?? 0)
        .fold<int>(0, (int a, int b) => a > b ? a : b);
  }

  int get checklistPercent {
    final Map<String, List<bool>> states = checklistStates;
    if (states.isEmpty) return 0;
    int total = 0;
    int done = 0;
    for (final List<bool> items in states.values) {
      total += items.length;
      done += items.where((bool e) => e).length;
    }
    return total == 0 ? 0 : (done * 100 / total).round();
  }

  int get overallPercent {
    final int lessonPart = (completedLessons.length * 100 / 8).round().clamp(0, 100);
    final int quizPart = bestQuizPercent.clamp(0, 100);
    final int flashPart =
        (learnedFlashcards.length * 100 / 40).round().clamp(0, 100);
    final int scenarioPart =
        (completedScenarios.length * 100 / 15).round().clamp(0, 100);
    final int checkPart = checklistPercent;
    final int challengePart =
        (completedChallenges.length * 100 / 7).round().clamp(0, 100);
    final double average = (lessonPart +
            quizPart +
            flashPart +
            scenarioPart +
            checkPart +
            challengePart) /
        6;
    return average.round().clamp(0, 100);
  }

  String get safetyLevel {
    final int percent = overallPercent;
    if (percent >= 80) return 'Safety Expert';
    if (percent >= 55) return 'Safety Aware';
    if (percent >= 25) return 'Learning';
    return 'Getting Started';
  }

  Future<void> resetAll() async {
    for (final String key in <String>[
      _lessonsKey,
      _quizKey,
      _flashcardsKey,
      _challengesKey,
      _scenariosKey,
      _checklistsKey,
      _recentKey,
      _bookmarksKey,
      'progress_checklist_states',
      _casesKey,
    ]) {
      await StorageService.instance.remove(key);
    }
    _notify();
  }
}
