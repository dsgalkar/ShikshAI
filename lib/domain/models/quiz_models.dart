/// Adaptive difficulty tier for follow-up STEM quizzes.
enum QuizDifficulty {
  foundational('Foundational'),
  applied('Applied'),
  challenge('Challenge');

  const QuizDifficulty(this.label);

  final String label;

  QuizDifficulty harder() => switch (this) {
    QuizDifficulty.foundational => QuizDifficulty.applied,
    QuizDifficulty.applied => QuizDifficulty.challenge,
    QuizDifficulty.challenge => QuizDifficulty.challenge,
  };

  QuizDifficulty easier() => switch (this) {
    QuizDifficulty.foundational => QuizDifficulty.foundational,
    QuizDifficulty.applied => QuizDifficulty.foundational,
    QuizDifficulty.challenge => QuizDifficulty.applied,
  };
}

/// A single multiple-choice question tailored to the student's language and level.
class QuizQuestion {
  const QuizQuestion({
    required this.id,
    required this.prompt,
    required this.options,
    required this.correctIndex,
    required this.rationale,
    required this.hint,
  });

  final String id;
  final String prompt;
  final List<String> options;
  final int correctIndex;
  final String rationale;
  final String hint;
}

/// A full adaptive quiz round generated from the current textbook context.
class QuizSession {
  const QuizSession({
    required this.topicTitle,
    required this.difficulty,
    required this.questions,
    required this.fromLiveModel,
  });

  final String topicTitle;
  final QuizDifficulty difficulty;
  final List<QuizQuestion> questions;
  final bool fromLiveModel;
}
