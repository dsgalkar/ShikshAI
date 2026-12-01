/// Supported regional and instructional languages in ShikshAI.
enum TutorLanguage {
  marathi(
    code: 'mr',
    ttsLocale: 'mr-IN',
    nativeName: 'मराठी',
    englishName: 'Marathi',
    promptInstruction:
        'Respond strictly in natural, student-friendly Marathi (मराठी) using Devanagari script. Keep key scientific terms paired with simple explanations.',
    welcomeHeadline: 'तुमचे पाठ्यपुस्तक येथे सोपे होते',
    welcomeSubhead:
        'पानाचा फोटो अपलोड करा किंवा विज्ञान आणि गणितातील कोणतीही शंका विचारा.',
    uploadCta: 'पाठ्यपुस्तकाचे पान निवडा',
    cameraCta: 'कॅमेरा वापरा',
    explainAction: 'हे पान समजावून सांगा',
    quizAction: 'सराव चाचणी घ्या',
    listenLabel: 'ऐका',
    stopListeningLabel: 'थांबवा',
    chatHint: 'मराठीत शंका विचारा…',
    quickPrompts: [
      'हे सूत्र सोप्या शब्दांत समजावून सांगा',
      'या पानावरील मुख्य मुद्दे कोणते?',
      'दररोजच्या जीवनातील एक उदाहरण द्या',
    ],
    sampleTopics: [
      'प्रकाशसंश्लेषण (जीवशास्त्र)',
      'ओहमचा नियम (भौतिकशास्त्र)',
      'पायथागोरस प्रमेय (गणित)',
    ],
  ),
  hindi(
    code: 'hi',
    ttsLocale: 'hi-IN',
    nativeName: 'हिंदी',
    englishName: 'Hindi',
    promptInstruction:
        'Respond strictly in clear, student-friendly Hindi (हिंदी) using Devanagari script. Keep key STEM terms approachable.',
    welcomeHeadline: 'अपनी पाठ्यपुस्तक को आसानी से समझें',
    welcomeSubhead:
        'किताब के पेज की फ़ोटो अपलोड करें या विज्ञान और गणित का कोई भी सवाल पूछें।',
    uploadCta: 'पेज की फ़ोटो चुनें',
    cameraCta: 'कैमरा खोलें',
    explainAction: 'इस पेज को समझाएं',
    quizAction: 'अभ्यास प्रश्नोत्तरी',
    listenLabel: 'सुनें',
    stopListeningLabel: 'रोकें',
    chatHint: 'हिंदी में अपना सवाल लिखें…',
    quickPrompts: [
      'इस अवधारणा को चरण-दर-चरण समझाएं',
      'इस पेज के मुख्य बिंदु बताएं',
      'एक रोज़मर्रा का उदाहरण दें',
    ],
    sampleTopics: [
      'प्रकाश संश्लेषण (जीव विज्ञान)',
      'ओम का नियम (भौतिकी)',
      'पाइथागोरस प्रमेय (गणित)',
    ],
  ),
  english(
    code: 'en',
    ttsLocale: 'en-IN',
    nativeName: 'English',
    englishName: 'English',
    promptInstruction:
        'Respond in clear, encouraging Indian-curriculum English suitable for foundational STEM learners.',
    welcomeHeadline: 'Turn any textbook page into a patient tutor',
    welcomeSubhead:
        'Upload a page photo or pick a sample lesson to get step-by-step explanations, audio read-aloud, and adaptive quizzes.',
    uploadCta: 'Upload textbook page',
    cameraCta: 'Take photo',
    explainAction: 'Explain this page',
    quizAction: 'Generate adaptive quiz',
    listenLabel: 'Read aloud',
    stopListeningLabel: 'Stop audio',
    chatHint: 'Ask a doubt about this page…',
    quickPrompts: [
      'Break down the core formula step by step',
      'Summarize the key concepts on this page',
      'Give me a real-life village or classroom example',
    ],
    sampleTopics: [
      'Photosynthesis (Class 7 Science)',
      "Ohm's Law (Class 8 Physics)",
      'Pythagorean Theorem (Class 6 Math)',
    ],
  );

  const TutorLanguage({
    required this.code,
    required this.ttsLocale,
    required this.nativeName,
    required this.englishName,
    required this.promptInstruction,
    required this.welcomeHeadline,
    required this.welcomeSubhead,
    required this.uploadCta,
    required this.cameraCta,
    required this.explainAction,
    required this.quizAction,
    required this.listenLabel,
    required this.stopListeningLabel,
    required this.chatHint,
    required this.quickPrompts,
    required this.sampleTopics,
  });

  final String code;
  final String ttsLocale;
  final String nativeName;
  final String englishName;
  final String promptInstruction;
  final String welcomeHeadline;
  final String welcomeSubhead;
  final String uploadCta;
  final String cameraCta;
  final String explainAction;
  final String quizAction;
  final String listenLabel;
  final String stopListeningLabel;
  final String chatHint;
  final List<String> quickPrompts;
  final List<String> sampleTopics;
}
