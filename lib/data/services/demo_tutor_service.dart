import '../../domain/models/quiz_models.dart';
import '../../domain/models/textbook_page.dart';
import '../../domain/models/tutor_explanation.dart';
import '../../domain/models/tutor_language.dart';

/// Deterministic, offline-resilient vernacular STEM tutor service.
///
/// Ensures ShikshAI stays genuinely useful under patchy rural connectivity or
/// before Firebase project credentials are provisioned.
class DemoTutorService {
  const DemoTutorService({
    this.simulatedDelay = const Duration(milliseconds: 180),
  });

  final Duration simulatedDelay;

  Future<TutorExplanation> explainTextbookPage({
    required TextbookPage page,
    required TutorLanguage language,
  }) async {
    if (simulatedDelay > Duration.zero) {
      await Future<void>.delayed(simulatedDelay);
    }
    final key = page.sampleKey ?? _inferSampleKey(page.fileName);

    return switch ((key, language)) {
      ('photosynthesis', TutorLanguage.marathi) => const TutorExplanation(
          topicTitle: 'प्रकाशसंश्लेषण (Photosynthesis)',
          summary:
              'हिरव्या वनस्पती सूर्यप्रकाशाच्या मदतीने पाणी आणि कार्बन डायऑक्साइडपासून स्वतःचे अन्न (ग्लुकोज) तयार करतात व ऑक्सिजन बाहेर सोडतात.',
          steps: [
            TutorStep(
              stepNumber: 1,
              title: 'मुळांद्वारे पाणी शोषण',
              explanation:
                  'वनस्पतीची मुळे मातीतून पाणी (H₂O) आणि खनिजे शोषून पानांपर्यंत पोहोचवतात.',
            ),
            TutorStep(
              stepNumber: 2,
              title: 'पर्णरंध्रांद्वारे हवा घेणे',
              explanation:
                  'पानांवरील सूक्ष्म छिद्रांमधून (Stomata) हवेतील कार्बन डायऑक्साइड (CO₂) आत घेतला जातो.',
            ),
            TutorStep(
              stepNumber: 3,
              title: 'हरितद्रव्य आणि सूर्यप्रकाश',
              explanation:
                  'पानांमधील हरितद्रव्य (Chlorophyll) सूर्यप्रकाश शोषून रासायनिक अभिक्रिया घडवते, ज्यातून ग्लुकोज तयार होते आणि ऑक्सिजन (O₂) बाहेर पडतो.',
            ),
          ],
          keyFormulaOrRule:
              '6CO₂ + 6H₂O + सूर्यप्रकाश → C₆H₁₂O₆ (ग्लुकोज) + 6O₂',
          realWorldExample:
              'शेतातील कडुलिंब किंवा तुळशीचे रोप सकाळच्या उन्हात ज्याप्रमाणे ताजेतवाने राहते, त्यामागे हीच अन्ननिर्मितीची प्रक्रिया असते.',
          fromLiveModel: false,
        ),
      ('photosynthesis', TutorLanguage.hindi) => const TutorExplanation(
          topicTitle: 'प्रकाश संश्लेषण (Photosynthesis)',
          summary:
              'हरे पौधे सूर्य के प्रकाश और क्लोरोफिल की मदद से जल तथा कार्बन डाइऑक्साइड को ग्लूकोज (भोजन) में बदलते हैं और ऑक्सीजन छोड़ते हैं।',
          steps: [
            TutorStep(
              stepNumber: 1,
              title: 'जड़ों से जल अवशोषण',
              explanation:
                  'पौधे की जड़ें मिट्टी से पानी (H₂O) सोखकर तने के माध्यम से पत्तियों तक पहुंचाती हैं।',
            ),
            TutorStep(
              stepNumber: 2,
              title: 'रंध्रों से CO₂ ग्रहण करना',
              explanation:
                  'पत्तियों की सतह पर मौजूद छोटे रंध्र (Stomata) हवा से कार्बन डाइऑक्साइड (CO₂) लेते हैं।',
            ),
            TutorStep(
              stepNumber: 3,
              title: 'सूर्य के प्रकाश में भोजन निर्माण',
              explanation:
                  'क्लोरोफिल सूर्य की ऊर्जा को पकड़ता है और ग्लूकोज के साथ शुद्ध ऑक्सीजन (O₂) बनाता है।',
            ),
          ],
          keyFormulaOrRule:
              '6CO₂ + 6H₂O + सूर्य का प्रकाश → C₆H₁₂O₆ (ग्लूकोज) + 6O₂',
          realWorldExample:
              'स्कूल के आंगन में लगा नीम का पेड़ धूप में हमारे लिए भोजन भी बनाता है और सांस लेने के लिए ऑक्सीजन भी देता है।',
          fromLiveModel: false,
        ),
      ('photosynthesis', TutorLanguage.english) => const TutorExplanation(
          topicTitle: 'Photosynthesis (How Plants Make Food)',
          summary:
              'Green leaves convert sunlight, water, and carbon dioxide into glucose energy while releasing oxygen back into the air.',
          steps: [
            TutorStep(
              stepNumber: 1,
              title: 'Water uptake through roots',
              explanation:
                  'Roots absorb water (H₂O) from the soil and carry it upward through xylem vessels to the leaves.',
            ),
            TutorStep(
              stepNumber: 2,
              title: 'Carbon dioxide entry via stomata',
              explanation:
                  'Microscopic pores under the leaf called stomata draw in carbon dioxide (CO₂) from surrounding air.',
            ),
            TutorStep(
              stepNumber: 3,
              title: 'Chlorophyll captures sunlight',
              explanation:
                  'Chlorophyll inside chloroplasts uses light energy to produce glucose sugar and release oxygen (O₂).',
            ),
          ],
          keyFormulaOrRule: '6CO₂ + 6H₂O + Sunlight → C₆H₁₂O₆ + 6O₂',
          realWorldExample:
              'Just like a solar cooker uses sunlight to cook dal, a green leaf uses sunlight to cook sugar for the plant.',
          fromLiveModel: false,
        ),
      ('ohms_law', TutorLanguage.marathi) => const TutorExplanation(
          topicTitle: 'ओहमचा नियम (Ohm’s Law)',
          summary:
              'तापमान स्थिर असताना वाहकातून वाहणारी विद्युतधारा (I) ही त्याच्या दोन टोकांमधील विभवांतराच्या (V) समप्रमाणात असते.',
          steps: [
            TutorStep(
              stepNumber: 1,
              title: 'विभवांतर (Voltage - V)',
              explanation:
                  'बॅटरी इलेक्ट्रॉनला पुढे ढकलण्याचा दाब देते; या दाबाला व्होल्ट (V) मध्ये मोजतात.',
            ),
            TutorStep(
              stepNumber: 2,
              title: 'विद्युतधारा (Current - I) आणि रोध (Resistance - R)',
              explanation:
                  'तारेतून वाहणारे इलेक्ट्रॉन म्हणजे धारा (Ampere), आणि तारेचा अडथळा म्हणजे रोध (Ohm - Ω).',
            ),
            TutorStep(
              stepNumber: 3,
              title: 'तिघांमधील संबंध',
              explanation:
                  'व्होल्टेज दुप्पट केल्यास आणि रोध स्थिर ठेवल्यास विद्युतधारा देखील दुप्पट होते.',
            ),
          ],
          keyFormulaOrRule: 'V = I × R  (किंवा I = V / R)',
          realWorldExample:
              'घरातील टॉर्चमध्ये नवीन सेल टाकल्यावर व्होल्टेज वाढते आणि बल्ब जास्त प्रखरतेने पेटतो.',
          fromLiveModel: false,
        ),
      ('ohms_law', TutorLanguage.hindi) => const TutorExplanation(
          topicTitle: 'ओम का नियम (Ohm’s Law)',
          summary:
              'नियत तापमान पर किसी चालक में बहने वाली विद्युत धारा (I) उसके सिरों के बीच विभवांतर (V) के समानुपाती होती है।',
          steps: [
            TutorStep(
              stepNumber: 1,
              title: 'विभवांतर (Voltage - V)',
              explanation:
                  'बैटरी द्वारा इलेक्ट्रॉनों को मिलने वाला धक्का विभवांतर कहलाता है, जिसे वोल्ट (V) में मापते हैं।',
            ),
            TutorStep(
              stepNumber: 2,
              title: 'धारा (I) और प्रतिरोध (R)',
              explanation:
                  'धारा का मान तार के प्रतिरोध (Ω) पर निर्भर करता है — प्रतिरोध अधिक होने पर धारा कम हो जाती है।',
            ),
            TutorStep(
              stepNumber: 3,
              title: 'गणितीय संबंध',
              explanation:
                  'यदि प्रतिरोध स्थिर रहे, तो वोल्टेज बढ़ाने पर विद्युत धारा भी उसी अनुपात में बढ़ती है।',
            ),
          ],
          keyFormulaOrRule: 'V = I × R  (तथा I = V / R)',
          realWorldExample:
              'टॉर्च में एक की जगह दो सेल लगाने पर वोल्टेज दोगुना होता है और बल्ब ज़्यादा तेज़ चमकता है।',
          fromLiveModel: false,
        ),
      ('ohms_law', TutorLanguage.english) => const TutorExplanation(
          topicTitle: "Ohm's Law (Voltage, Current & Resistance)",
          summary:
              'At constant temperature, the current flowing through a conductor is directly proportional to the voltage across it and inversely proportional to resistance.',
          steps: [
            TutorStep(
              stepNumber: 1,
              title: 'Voltage (V) pushes charges',
              explanation:
                  'Measured in Volts, potential difference acts like water pressure pushing electrons around the circuit.',
            ),
            TutorStep(
              stepNumber: 2,
              title: 'Resistance (R) opposes flow',
              explanation:
                  'Measured in Ohms (Ω), narrower or longer wires create higher resistance and slow current down.',
            ),
            TutorStep(
              stepNumber: 3,
              title: 'Current (I) balances both',
              explanation:
                  'Dividing voltage by resistance gives the steady current flowing in Amperes.',
            ),
          ],
          keyFormulaOrRule: 'V = I × R  |  I = V / R',
          realWorldExample:
              'Adding a second 1.5V cell in series to a classroom LED doubles the voltage and increases brightness.',
          fromLiveModel: false,
        ),
      _ => _pythagorasOrGenericExplanation(page, language),
    };
  }

  TutorExplanation _pythagorasOrGenericExplanation(
    TextbookPage page,
    TutorLanguage language,
  ) {
    final isPythagoras =
        page.sampleKey == 'pythagoras' ||
        page.fileName.toLowerCase().contains('pythagor');

    if (!isPythagoras) {
      return switch (language) {
        TutorLanguage.marathi => TutorExplanation(
            topicTitle: 'पाठ्यपुस्तक विश्लेषण: ${page.fileName}',
            summary:
                'तुम्ही अपलोड केलेल्या पानाचे (${page.sizeKb} KB) ऑफलाइन/डेमो मोडमध्ये विश्लेषण तयार आहे. थेट मल्टीमोडल AI उत्तरासाठी Firebase कॉन्फिगर करा.',
            steps: const [
              TutorStep(
                stepNumber: 1,
                title: 'मुख्य संकल्पना ओळखा',
                explanation:
                    'पानाच्या शीर्षकाखालील व्याख्या आणि ठळक सूत्र प्रथम लक्षपूर्वक वाचा.',
              ),
              TutorStep(
                stepNumber: 2,
                title: 'आकृती आणि एकके तपासा',
                explanation:
                    'कोणत्याही गणिती किंवा विज्ञान प्रश्नात दिलेली मापे (m, kg, V, s) एका बाजूला लिहून काढा.',
              ),
              TutorStep(
                stepNumber: 3,
                title: 'पायरी-पायरीने उकल करा',
                explanation:
                    'सूत्रामध्ये अचूक किमती ठेवून शेवटच्या उत्तरासोबत एकक लिहा.',
              ),
            ],
            keyFormulaOrRule: 'दिलेले मूल्य → योग्य सूत्र → अचूक एककासह उत्तर',
            realWorldExample:
                'पानाबद्दल नेमका प्रश्न खालील चॅट बॉक्समध्ये मराठीत टाइप करून विचारा.',
            fromLiveModel: false,
          ),
        TutorLanguage.hindi => TutorExplanation(
            topicTitle: 'पेज विश्लेषण: ${page.fileName}',
            summary:
                'आपका अपलोड किया गया पेज (${page.sizeKb} KB) ऑफ़लाइन/डेमो मोड में तैयार है। लाइव इमेज पढ़ने के लिए Firebase AI Logic जोड़ें।',
            steps: const [
              TutorStep(
                stepNumber: 1,
                title: 'मुख्य परिभाषा पहचानें',
                explanation:
                    'पेज पर दिए गए शीर्षक और बोल्ड शब्दों को ध्यान से पढ़कर मूल नियम समझें।',
              ),
              TutorStep(
                stepNumber: 2,
                title: 'दिए गए मान लिखें',
                explanation:
                    'प्रश्न में दी गई राशियों और उनकी इकाइयों (Units) को अलग नोट करें।',
              ),
              TutorStep(
                stepNumber: 3,
                title: 'चरणबद्ध हल निकालें',
                explanation:
                    'सही सूत्र चुनकर मान रखें और अंत में इकाई के साथ उत्तर जांचें।',
              ),
            ],
            keyFormulaOrRule: 'दिए गए मान → उपयुक्त सूत्र → इकाई सहित उत्तर',
            realWorldExample:
                'नीचे चैट में इस पेज से जुड़ा कोई भी प्रश्न हिंदी में पूछें।',
            fromLiveModel: false,
          ),
        TutorLanguage.english => TutorExplanation(
            topicTitle: 'Page Study Guide: ${page.fileName}',
            summary:
                'Your uploaded page (${page.sizeKb} KB) is loaded cleanly via XFile bytes. Connect Firebase AI Logic to run live Gemini Vision on custom photos, or test the chat & quiz right now.',
            steps: const [
              TutorStep(
                stepNumber: 1,
                title: 'Identify the core law or definition',
                explanation:
                    'Scan bold headings and boxed equations on the textbook page before solving problems.',
              ),
              TutorStep(
                stepNumber: 2,
                title: 'List known quantities and units',
                explanation:
                    'Write down given values with SI units so conversions stay consistent.',
              ),
              TutorStep(
                stepNumber: 3,
                title: 'Verify with a quick sanity check',
                explanation:
                    'Substitute your final value back into the relationship to verify magnitude and units.',
              ),
            ],
            keyFormulaOrRule: 'Given values → Core relation → Units check',
            realWorldExample:
                'Try asking a follow-up doubt below or take a quick adaptive quiz.',
            fromLiveModel: false,
          ),
      };
    }

    return switch (language) {
      TutorLanguage.marathi => const TutorExplanation(
          topicTitle: 'पायथागोरस प्रमेय (Pythagorean Theorem)',
          summary:
              'काटकोन त्रिकोणामध्ये कर्णाचा वर्ग हा इतर दोन बाजूंच्या वर्गांच्या बेरजेइतका असतो.',
          steps: [
            TutorStep(
              stepNumber: 1,
              title: 'काटकोन (90°) ओळखा',
              explanation:
                  '90 अंशाच्या कोनासमोरील सर्वात लांब बाजूला "कर्ण" (Hypotenuse = c) म्हणतात.',
            ),
            TutorStep(
              stepNumber: 2,
              title: 'दोन बाजूंचे वर्ग करा',
              explanation:
                  'पाया (a = 3) आणि उंची (b = 4) यांचे वर्ग केल्यास 3² = 9 आणि 4² = 16 मिळतात.',
            ),
            TutorStep(
              stepNumber: 3,
              title: 'बेरीज आणि वर्गमूळ',
              explanation:
                  '9 + 16 = 25, म्हणून कर्ण c = √25 = 5 एकक येतो.',
            ),
          ],
          keyFormulaOrRule: 'a² + b² = c²  (उदा. 3² + 4² = 5²)',
          realWorldExample:
              'भिंतीला लावलेली शिडी भिंतीपासून 3 फूट दूर आणि 4 फूट उंच टेकवली असेल तर शिडीची लांबी 5 फूट असेल.',
          fromLiveModel: false,
        ),
      TutorLanguage.hindi => const TutorExplanation(
          topicTitle: 'पाइथागोरस प्रमेय (Pythagorean Theorem)',
          summary:
              'किसी समकोण त्रिभुज में कर्ण का वर्ग शेष दो भुजाओं के वर्गों के योग के बराबर होता है।',
          steps: [
            TutorStep(
              stepNumber: 1,
              title: 'कर्ण (Hypotenuse) पहचानें',
              explanation:
                  '90° कोण के ठीक सामने वाली सबसे लंबी भुजा को कर्ण (c) कहते हैं।',
            ),
            TutorStep(
              stepNumber: 2,
              title: 'आधार और लंब का वर्ग करें',
              explanation:
                  'यदि आधार a = 3 और लंब b = 4 हो, तो 3² = 9 और 4² = 16 होता है।',
            ),
            TutorStep(
              stepNumber: 3,
              title: 'योग का वर्गमूल निकालें',
              explanation:
                  'c² = 9 + 16 = 25, इसलिए कर्ण c = √25 = 5 इकाई होगा।',
            ),
          ],
          keyFormulaOrRule: 'a² + b² = c²  (जैसे 3² + 4² = 5²)',
          realWorldExample:
              'दीवार से 3 मीटर दूर रखी सीढ़ी यदि 4 मीटर ऊंचाई तक पहुंचती है, तो सीढ़ी की लंबाई 5 मीटर होगी।',
          fromLiveModel: false,
        ),
      TutorLanguage.english => const TutorExplanation(
          topicTitle: 'Pythagorean Theorem (Right Triangles)',
          summary:
              'In any right-angled triangle, the square of the hypotenuse equals the sum of the squares of the other two perpendicular sides.',
          steps: [
            TutorStep(
              stepNumber: 1,
              title: 'Locate the 90° angle and hypotenuse',
              explanation:
                  'The longest side opposite the right angle is always the hypotenuse (c).',
            ),
            TutorStep(
              stepNumber: 2,
              title: 'Square both perpendicular legs',
              explanation:
                  'For a classic 3-4-5 triangle, square leg a = 3 (9) and leg b = 4 (16).',
            ),
            TutorStep(
              stepNumber: 3,
              title: 'Add and take the square root',
              explanation: 'c² = 9 + 16 = 25, so hypotenuse c = √25 = 5 units.',
            ),
          ],
          keyFormulaOrRule: 'a² + b² = c²  (e.g., 3² + 4² = 5²)',
          realWorldExample:
              'A ladder placed 3 m from a wall reaching 4 m up the wall must be 5 m long.',
          fromLiveModel: false,
        ),
    };
  }

  Future<QuizSession> generateAdaptiveQuiz({
    required TextbookPage? page,
    required String topicHint,
    required TutorLanguage language,
    required QuizDifficulty difficulty,
  }) async {
    if (simulatedDelay > Duration.zero) {
      await Future<void>.delayed(simulatedDelay);
    }
    final key = page?.sampleKey ?? _inferSampleKey(topicHint);

    if (key == 'ohms_law') {
      return _ohmsQuiz(language, difficulty);
    }
    if (key == 'pythagoras') {
      return _pythagorasQuiz(language, difficulty);
    }
    return _photosynthesisQuiz(language, difficulty);
  }

  Stream<String> streamDoubtReply({
    required String prompt,
    required TextbookPage? activePage,
    required TutorLanguage language,
    required List<({bool isUser, String text})> history,
  }) async* {
    final topic = activePage?.subject ?? 'STEM';
    final reply = switch (language) {
      TutorLanguage.marathi =>
        '**$topic बद्दल तुमचा प्रश्न:** "$prompt"\n\n'
            '१. **सोपी ओळख:** प्रथम दिलेली माहिती आणि काय शोधायचे आहे ते वेगळे लिहा.\n'
            '२. **संकल्पना:** संबंधित नियम किंवा सूत्र (उदा. $topic) वापरून टप्प्याटप्प्याने पुढे जा.\n'
            '३. **तपासणी:** उत्तर लिहिताना एकक (Unit) बरोबर आहे का ते नक्की पहा.\n\n'
            '_टीप: वर दिलेल्या "ऐका" बटणावर क्लिक करून तुम्ही हे स्पष्टीकरण मराठीत ऐकू शकता._',
      TutorLanguage.hindi =>
        '**$topic पर आपका प्रश्न:** "$prompt"\n\n'
            '१. **मुख्य बात:** सबसे पहले प्रश्न में दी गई जानकारी और लक्ष्य को अलग लिखें।\n'
            '२. **चरणबद्ध हल:** $topic के मूल नियम या सूत्र को एक-एक चरण में लागू करें।\n'
            '३. **सत्यापन:** अंत में मात्रक (Unit) और संख्या की जांच अवश्य करें।\n\n'
            '_सुझाव: आप ऊपर "सुनें" बटन से इस उत्तर को आवाज़ में भी सुन सकते हैं।_',
      TutorLanguage.english =>
        '**About your $topic question:** "$prompt"\n\n'
            '1. **Spot what is given:** Separate the known quantities or conditions from what is asked.\n'
            '2. **Apply the core rule:** Connect the $topic relationship one step at a time instead of jumping straight to the answer.\n'
            '3. **Check units & intuition:** Ask whether the answer makes physical or numerical sense.\n\n'
            '_Tip: Switch to Adaptive Quiz anytime to test your understanding at Foundational, Applied, or Challenge level._',
    };

    // Stream word-by-word lightly so flutter_ai_toolkit displays natural progress.
    final chunks = reply.split(' ');
    for (var i = 0; i < chunks.length; i++) {
      await Future<void>.delayed(const Duration(milliseconds: 14));
      yield i == chunks.length - 1 ? chunks[i] : '${chunks[i]} ';
    }
  }

  QuizSession _photosynthesisQuiz(
    TutorLanguage language,
    QuizDifficulty difficulty,
  ) {
    final questions = switch (language) {
      TutorLanguage.marathi => [
          const QuizQuestion(
            id: 'ps_mr_1',
            prompt:
                'प्रकाशसंश्लेषण प्रक्रियेत वनस्पती हवेतून कोणता वायू शोषून घेतात?',
            options: [
              'ऑक्सिजन (O₂)',
              'कार्बन डायऑक्साइड (CO₂)',
              'नायट्रोजन (N₂)',
              'हायड्रोजन (H₂)',
            ],
            correctIndex: 1,
            rationale:
                'वनस्पती पानांवरील पर्णरंध्रांमधून (Stomata) कार्बन डायऑक्साइड घेतात आणि ऑक्सिजन बाहेर सोडतात.',
            hint: 'आपण श्वास सोडताना जो वायू बाहेर टाकतो तो वनस्पती अन्न बनवण्यासाठी घेतात.',
          ),
          const QuizQuestion(
            id: 'ps_mr_2',
            prompt:
                'पानांमध्ये सूर्यप्रकाश शोषून घेण्याचे काम कोणता घटक करतो?',
            options: [
              'हरितद्रव्य (Chlorophyll)',
              'मूळरोम (Root hairs)',
              'स्टार्च (Starch)',
              'जलवाहिनी (Xylem)',
            ],
            correctIndex: 0,
            rationale:
                'पानांना हिरवा रंग देणारे हरितद्रव्य (Chlorophyll) सूर्यप्रकाश शोषून रासायनिक ऊर्जा तयार करते.',
            hint: 'पानांच्या हिरव्या रंगामागे हाच घटक असतो.',
          ),
          QuizQuestion(
            id: 'ps_mr_3',
            prompt: difficulty == QuizDifficulty.challenge
                ? 'जर एखादे रोप पूर्णपणे अंधारात ठेवले आणि त्याला पाणी दिले, तर काय होईल?'
                : 'प्रकाशसंश्लेषणाचे मुख्य अंतिम उत्पादन कोणते आहे?',
            options: difficulty == QuizDifficulty.challenge
                ? [
                    'ते वेगाने अन्न बनवेल',
                    'प्रकाश ऊर्जा नसल्याने अन्ननिर्मिती थांबेल',
                    'ते फक्त ऑक्सिजन तयार करेल',
                    'पानांचा रंग निळा होईल',
                  ]
                : [
                    'ग्लुकोज (साखर) आणि ऑक्सिजन',
                    'मीठ आणि पाणी',
                    'फक्त कार्बन डायऑक्साइड',
                    'नायट्रोजन आणि खनिजे',
                  ],
            correctIndex: difficulty == QuizDifficulty.challenge ? 1 : 0,
            rationale:
                'सूर्यप्रकाशाशिवाय हरितद्रव्य पाणी आणि CO₂ पासून ग्लुकोज तयार करू शकत नाही.',
            hint: 'अन्ननिर्मितीसाठी प्रकाशाची ऊर्जा अत्यावश्यक असते.',
          ),
        ],
      TutorLanguage.hindi => [
          const QuizQuestion(
            id: 'ps_hi_1',
            prompt: 'प्रकाश संश्लेषण के लिए पौधे हवा से कौन-सी गैस लेते हैं?',
            options: [
              'ऑक्सीजन (O₂)',
              'कार्बन डाइऑक्साइड (CO₂)',
              'नाइट्रोजन (N₂)',
              'हीलियम (He)',
            ],
            correctIndex: 1,
            rationale:
                'पौधे पत्तियों के रंध्रों से कार्बन डाइऑक्साइड लेकर ग्लूकोज बनाते हैं और ऑक्सीजन छोड़ते हैं।',
            hint: 'मनुष्य और जीव सांस छोड़ते समय यही गैस बाहर निकालते हैं।',
          ),
          const QuizQuestion(
            id: 'ps_hi_2',
            prompt: 'पत्तियों में सूर्य का प्रकाश कौन अवशोषित करता है?',
            options: [
              'क्लोरोफिल (Chlorophyll)',
              'जाइलम (Xylem)',
              'मूल रोम',
              'वसा',
            ],
            correctIndex: 0,
            rationale:
                'क्लोरोफिल पत्तियों को हरा रंग देता है और सौर ऊर्जा को रासायनिक ऊर्जा में बदलता है।',
            hint: 'पत्तियों का हरा रंग इसी वर्णक के कारण होता है।',
          ),
          QuizQuestion(
            id: 'ps_hi_3',
            prompt: difficulty == QuizDifficulty.challenge
                ? 'यदि किसी गमले को 4 दिन पूरी तरह अंधेरे कमरे में रखा जाए, तो प्रकाश संश्लेषण पर क्या असर होगा?'
                : 'प्रकाश संश्लेषण का मुख्य उत्पाद क्या है?',
            options: difficulty == QuizDifficulty.challenge
                ? [
                    'भोजन निर्माण दोगुना हो जाएगा',
                    'सूर्य प्रकाश के बिना भोजन निर्माण रुक जाएगा',
                    'पौधा बिना पानी के भी ग्लूकोज बनाएगा',
                    'केवल ऑक्सीजन बढ़ेगी',
                  ]
                : [
                    'ग्लूकोज और ऑक्सीजन',
                    'नमक और रेत',
                    'केवल कार्बन डाइऑक्साइड',
                    'नाइट्रोजन गैस',
                  ],
            correctIndex: difficulty == QuizDifficulty.challenge ? 1 : 0,
            rationale:
                'सूर्य का प्रकाश प्रकाश संश्लेषण की रासायनिक क्रिया शुरू करने के लिए अनिवार्य है।',
            hint: 'नाम में ही "प्रकाश" जुड़ा हुआ है।',
          ),
        ],
      TutorLanguage.english => [
          const QuizQuestion(
            id: 'ps_en_1',
            prompt: 'Which gas do green leaves absorb from air during photosynthesis?',
            options: [
              'Oxygen (O₂)',
              'Carbon dioxide (CO₂)',
              'Nitrogen (N₂)',
              'Argon (Ar)',
            ],
            correctIndex: 1,
            rationale:
                'Leaves draw CO₂ through stomata and release oxygen as a byproduct.',
            hint: 'It is the gas animals exhale during respiration.',
          ),
          const QuizQuestion(
            id: 'ps_en_2',
            prompt: 'Which pigment captures sunlight inside plant leaves?',
            options: ['Chlorophyll', 'Hemoglobin', 'Glucose', 'Cellulose'],
            correctIndex: 0,
            rationale:
                'Chlorophyll inside chloroplasts absorbs red and blue wavelengths of sunlight.',
            hint: 'It gives leaves their characteristic green color.',
          ),
          QuizQuestion(
            id: 'ps_en_3',
            prompt: difficulty == QuizDifficulty.challenge
                ? 'If a healthy plant is sealed inside a dark cupboard while watered daily, what happens to glucose production?'
                : 'What are the two outputs of the photosynthesis equation?',
            options: difficulty == QuizDifficulty.challenge
                ? [
                    'Glucose output increases in the dark',
                    'Glucose production halts without light energy',
                    'Roots start producing chlorophyll instead',
                    'Oxygen release doubles at night',
                  ]
                : [
                    'Glucose (sugar) and Oxygen',
                    'Water and Carbon dioxide',
                    'Minerals and Nitrogen',
                    'Carbon monoxide and Starch',
                  ],
            correctIndex: difficulty == QuizDifficulty.challenge ? 1 : 0,
            rationale:
                'Light energy drives the conversion of CO₂ and H₂O into glucose and O₂.',
            hint: 'Check the right-hand side of 6CO₂ + 6H₂O + Light → ?',
          ),
        ],
    };

    return QuizSession(
      topicTitle: switch (language) {
        TutorLanguage.marathi => 'प्रकाशसंश्लेषण चाचणी',
        TutorLanguage.hindi => 'प्रकाश संश्लेषण प्रश्नोत्तरी',
        TutorLanguage.english => 'Photosynthesis Mastery Check',
      },
      difficulty: difficulty,
      questions: questions,
      fromLiveModel: false,
    );
  }

  QuizSession _ohmsQuiz(TutorLanguage language, QuizDifficulty difficulty) {
    final questions = switch (language) {
      TutorLanguage.marathi => [
          const QuizQuestion(
            id: 'ohm_mr_1',
            prompt: 'ओहमच्या नियमानुसार V, I आणि R मधील अचूक सूत्र कोणते?',
            options: ['V = I × R', 'V = I + R', 'R = V × I', 'I = V × R'],
            correctIndex: 0,
            rationale: 'विभवांतर (V) हे विद्युतधारा (I) आणि रोध (R) यांच्या गुणाकाराएवढे असते.',
            hint: 'रोध वाढल्यास धारा कमी होते (I = V / R).',
          ),
          const QuizQuestion(
            id: 'ohm_mr_2',
            prompt: 'विद्युत रोधाचे (Resistance) SI एकक कोणते?',
            options: ['व्होल्ट (V)', 'अँपिअर (A)', 'ओहम (Ω)', 'वॅट (W)'],
            correctIndex: 2,
            rationale: 'जॉर्ज सायमन ओहम यांच्या सन्मानार्थ रोधाचे एकक ओहम (Ω) ठेवले आहे.',
            hint: 'या नियमाचे नाव ज्या शास्त्रज्ञावरून आहे तेच एकक.',
          ),
          const QuizQuestion(
            id: 'ohm_mr_3',
            prompt: 'जर R = 4 Ω आणि V = 12 V असेल, तर धारा (I) किती असेल?',
            options: ['3 A', '48 A', '16 A', '0.33 A'],
            correctIndex: 0,
            rationale: 'I = V / R = 12 / 4 = 3 अँपिअर.',
            hint: 'व्होल्टेजला रोधाने भागा.',
          ),
        ],
      TutorLanguage.hindi => [
          const QuizQuestion(
            id: 'ohm_hi_1',
            prompt: 'ओम के नियम का सही गणितीय सूत्र क्या है?',
            options: ['V = I × R', 'V = I + R', 'I = V × R', 'R = V × I'],
            correctIndex: 0,
            rationale: 'नियत ताप पर विभवांतर (V) धारा (I) और प्रतिरोध (R) का गुणनफल होता है।',
            hint: 'I = V / R को पुनर्व्यवस्थित करें।',
          ),
          const QuizQuestion(
            id: 'ohm_hi_2',
            prompt: 'विद्युत प्रतिरोध (Resistance) का SI मात्रक क्या है?',
            options: ['वोल्ट (V)', 'एम्पीयर (A)', 'ओम (Ω)', 'कूलॉम (C)'],
            correctIndex: 2,
            rationale: 'प्रतिरोध को ओम (Ω) में मापा जाता है।',
            hint: 'वैज्ञानिक जॉर्ज साइमन ओम के नाम पर।',
          ),
          const QuizQuestion(
            id: 'ohm_hi_3',
            prompt: 'यदि V = 12 V और R = 4 Ω हो, तो परिपथ में धारा (I) कितनी होगी?',
            options: ['3 A', '48 A', '8 A', '0.5 A'],
            correctIndex: 0,
            rationale: 'I = V / R = 12 / 4 = 3 एम्पीयर।',
            hint: 'I निकालने के लिए V को R से भाग दें।',
          ),
        ],
      TutorLanguage.english => [
          const QuizQuestion(
            id: 'ohm_en_1',
            prompt: "Which equation correctly expresses Ohm's Law?",
            options: ['V = I × R', 'V = I + R', 'I = V × R', 'R = V × I'],
            correctIndex: 0,
            rationale: 'Voltage equals current multiplied by resistance (V = I × R).',
            hint: 'Higher resistance lowers current for the same battery voltage.',
          ),
          const QuizQuestion(
            id: 'ohm_en_2',
            prompt: 'What is the SI unit of electrical resistance?',
            options: ['Volt (V)', 'Ampere (A)', 'Ohm (Ω)', 'Watt (W)'],
            correctIndex: 2,
            rationale: 'Resistance is measured in Ohms (Ω).',
            hint: 'Named after Georg Simon Ohm.',
          ),
          const QuizQuestion(
            id: 'ohm_en_3',
            prompt: 'A 12 V battery drives a 4 Ω resistor. What current flows?',
            options: ['3 A', '48 A', '8 A', '0.33 A'],
            correctIndex: 0,
            rationale: 'Using I = V / R: 12 V / 4 Ω = 3 Amperes.',
            hint: 'Divide Voltage by Resistance.',
          ),
        ],
    };

    return QuizSession(
      topicTitle: switch (language) {
        TutorLanguage.marathi => 'ओहमचा नियम सराव चाचणी',
        TutorLanguage.hindi => 'ओम का नियम प्रश्नोत्तरी',
        TutorLanguage.english => "Ohm's Law Mastery Check",
      },
      difficulty: difficulty,
      questions: questions,
      fromLiveModel: false,
    );
  }

  QuizSession _pythagorasQuiz(
    TutorLanguage language,
    QuizDifficulty difficulty,
  ) {
    final questions = switch (language) {
      TutorLanguage.marathi => [
          const QuizQuestion(
            id: 'py_mr_1',
            prompt: 'काटकोन त्रिकोणाच्या बाजू 6 cm आणि 8 cm असतील, तर कर्ण किती?',
            options: ['10 cm', '14 cm', '12 cm', '48 cm'],
            correctIndex: 0,
            rationale: '6² + 8² = 36 + 64 = 100; √100 = 10 cm.',
            hint: 'दोन्ही बाजूंच्या वर्गांची बेरीज करून वर्गमूळ घ्या.',
          ),
          const QuizQuestion(
            id: 'py_mr_2',
            prompt: 'काटकोन त्रिकोणातील सर्वात लांब बाजू कोणती असते?',
            options: ['पाया', 'उंची', 'कर्ण (Hypotenuse)', 'त्रिज्या'],
            correctIndex: 2,
            rationale: '90° कोनासमोरील बाजू म्हणजेच कर्ण नेहमी सर्वात लांब असते.',
            hint: 'ही बाजू काटकोनाच्या समोर असते.',
          ),
          const QuizQuestion(
            id: 'py_mr_3',
            prompt: 'पुढीलपैकी कोणता पायथागोरस त्रिकूट (Triplet) आहे?',
            options: ['(2, 3, 4)', '(5, 12, 13)', '(4, 5, 6)', '(1, 2, 3)'],
            correctIndex: 1,
            rationale: '5² + 12² = 25 + 144 = 169 = 13².',
            hint: 'पहिल्या दोन संख्यांच्या वर्गांची बेरीज तिसऱ्या संख्येच्या वर्गाइतकी हवी.',
          ),
        ],
      TutorLanguage.hindi => [
          const QuizQuestion(
            id: 'py_hi_1',
            prompt: 'यदि समकोण त्रिभुज की दो भुजाएं 6 cm और 8 cm हैं, तो कर्ण कितना होगा?',
            options: ['10 cm', '14 cm', '12 cm', '48 cm'],
            correctIndex: 0,
            rationale: '6² + 8² = 36 + 64 = 100, और √100 = 10 cm।',
            hint: 'दोनों भुजाओं के वर्गों को जोड़कर वर्गमूल निकालें।',
          ),
          const QuizQuestion(
            id: 'py_hi_2',
            prompt: 'समकोण त्रिभुज में सबसे लंबी भुजा किसे कहते हैं?',
            options: ['आधार', 'लंब', 'कर्ण (Hypotenuse)', 'परिमाप'],
            correctIndex: 2,
            rationale: '90° कोण के सामने स्थित कर्ण सदैव सबसे लंबी भुजा होती है।',
            hint: 'यह समकोण के ठीक सामने होती है।',
          ),
          const QuizQuestion(
            id: 'py_hi_3',
            prompt: 'निम्न में से कौन-सा एक पाइथागोरस त्रिक (Triplet) है?',
            options: ['(2, 3, 4)', '(5, 12, 13)', '(4, 5, 6)', '(3, 5, 7)'],
            correctIndex: 1,
            rationale: '5² + 12² = 25 + 144 = 169 = 13²।',
            hint: 'जांचें कि a² + b² = c² किसमें सत्य है।',
          ),
        ],
      TutorLanguage.english => [
          const QuizQuestion(
            id: 'py_en_1',
            prompt: 'A right triangle has legs of 6 cm and 8 cm. What is its hypotenuse?',
            options: ['10 cm', '14 cm', '12 cm', '48 cm'],
            correctIndex: 0,
            rationale: '6² + 8² = 36 + 64 = 100, and √100 = 10 cm.',
            hint: 'Square both legs, add them, and take the square root.',
          ),
          const QuizQuestion(
            id: 'py_en_2',
            prompt: 'Which side is always the longest in a right-angled triangle?',
            options: ['Base', 'Altitude', 'Hypotenuse', 'Median'],
            correctIndex: 2,
            rationale: 'The hypotenuse sits opposite the 90° angle and is always longest.',
            hint: 'It faces the right angle.',
          ),
          const QuizQuestion(
            id: 'py_en_3',
            prompt: 'Which set forms a valid Pythagorean triplet?',
            options: ['(2, 3, 4)', '(5, 12, 13)', '(4, 5, 6)', '(3, 5, 7)'],
            correctIndex: 1,
            rationale: '5² + 12² = 25 + 144 = 169 = 13².',
            hint: 'Verify a² + b² = c².',
          ),
        ],
    };

    return QuizSession(
      topicTitle: switch (language) {
        TutorLanguage.marathi => 'पायथागोरस प्रमेय चाचणी',
        TutorLanguage.hindi => 'पाइथागोरस प्रमेय प्रश्नोत्तरी',
        TutorLanguage.english => 'Pythagorean Theorem Check',
      },
      difficulty: difficulty,
      questions: questions,
      fromLiveModel: false,
    );
  }

  String _inferSampleKey(String input) {
    final lower = input.toLowerCase();
    if (lower.contains('ohm') ||
        lower.contains('circuit') ||
        lower.contains('ओहम') ||
        lower.contains('ओम')) {
      return 'ohms_law';
    }
    if (lower.contains('pythagor') ||
        lower.contains('triangle') ||
        lower.contains('पायथागोरस') ||
        lower.contains('पाइथागोरस')) {
      return 'pythagoras';
    }
    return 'photosynthesis';
  }
}
