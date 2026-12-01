/// A single structured learning step produced by the AI tutor.
class TutorStep {
  const TutorStep({
    required this.stepNumber,
    required this.title,
    required this.explanation,
  });

  final int stepNumber;
  final String title;
  final String explanation;
}

/// Structured multimodal explanation of a textbook page.
class TutorExplanation {
  const TutorExplanation({
    required this.topicTitle,
    required this.summary,
    required this.steps,
    required this.keyFormulaOrRule,
    required this.realWorldExample,
    required this.fromLiveModel,
  });

  final String topicTitle;
  final String summary;
  final List<TutorStep> steps;
  final String keyFormulaOrRule;
  final String realWorldExample;
  final bool fromLiveModel;

  /// Combines the explanation into clean plain text suitable for TTS playback.
  String toSpeechScript() {
    final buffer = StringBuffer()
      ..writeln(topicTitle)
      ..writeln(summary);
    for (final step in steps) {
      buffer.writeln('${step.stepNumber}. ${step.title}. ${step.explanation}');
    }
    if (keyFormulaOrRule.trim().isNotEmpty) {
      buffer.writeln(keyFormulaOrRule);
    }
    if (realWorldExample.trim().isNotEmpty) {
      buffer.writeln(realWorldExample);
    }
    return buffer.toString().trim();
  }
}
