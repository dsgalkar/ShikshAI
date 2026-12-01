import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../../domain/models/textbook_page.dart';
import '../../domain/models/tutor_language.dart';

/// Generates crisp in-memory PNG textbook diagram pages so students and judges
/// can test multimodal explanation and adaptive quizzes immediately.
class SampleTextbookPages {
  const SampleTextbookPages._();

  static Future<TextbookPage> buildSample({
    required String sampleKey,
    required TutorLanguage language,
  }) async {
    final spec = _specFor(sampleKey, language);
    final pngBytes = await _renderDiagramPng(spec);
    return TextbookPage(
      id: 'sample_${sampleKey}_${language.code}',
      fileName: spec.fileName,
      mimeType: 'image/png',
      bytes: pngBytes,
      subject: spec.subject,
      sampleKey: sampleKey,
    );
  }

  static _SampleSpec _specFor(String sampleKey, TutorLanguage language) {
    return switch (sampleKey) {
      'ohms_law' => _SampleSpec(
          key: 'ohms_law',
          fileName: 'ohms_law_page.png',
          subject: switch (language) {
            TutorLanguage.marathi => 'भौतिकशास्त्र — इयत्ता ८ वी',
            TutorLanguage.hindi => 'भौतिक विज्ञान — कक्षा 8',
            TutorLanguage.english => 'Class 8 Physics — Electricity',
          },
          heading: switch (language) {
            TutorLanguage.marathi => 'ओहमचा नियम (V = I × R)',
            TutorLanguage.hindi => 'ओम का नियम (V = I × R)',
            TutorLanguage.english => "Ohm's Law (V = I × R)",
          },
          equation: 'V = I × R   |   I = V / R',
          bullets: switch (language) {
            TutorLanguage.marathi => [
                'V : विभवांतर (Volt)',
                'I : विद्युतधारा (Ampere)',
                'R : रोध (Ohm Ω)',
              ],
            TutorLanguage.hindi => [
                'V : विभवांतर (Volt)',
                'I : विद्युत धारा (Ampere)',
                'R : प्रतिरोध (Ohm Ω)',
              ],
            TutorLanguage.english => [
                'V : Potential Difference (Volts)',
                'I : Electric Current (Amperes)',
                'R : Resistance (Ohms Ω)',
              ],
          },
          accent: const Color(0xFF0F766E),
        ),
      'pythagoras' => _SampleSpec(
          key: 'pythagoras',
          fileName: 'pythagoras_page.png',
          subject: switch (language) {
            TutorLanguage.marathi => 'गणित — इयत्ता ७ वी',
            TutorLanguage.hindi => 'गणित — कक्षा 7',
            TutorLanguage.english => 'Class 7 Geometry — Triangles',
          },
          heading: switch (language) {
            TutorLanguage.marathi => 'पायथागोरस प्रमेय',
            TutorLanguage.hindi => 'पाइथागोरस प्रमेय',
            TutorLanguage.english => 'Pythagorean Theorem',
          },
          equation: 'a² + b² = c²   (3² + 4² = 5²)',
          bullets: switch (language) {
            TutorLanguage.marathi => [
                'काटकोन (90°) समोरील बाजू = कर्ण (c)',
                'पाया (a) = 3 एकक, उंची (b) = 4 एकक',
                'कर्ण (c) = √(9 + 16) = 5 एकक',
              ],
            TutorLanguage.hindi => [
                '90° के सामने की भुजा = कर्ण (c)',
                'आधार (a) = 3, लंब (b) = 4',
                'कर्ण (c) = √(9 + 16) = 5 इकाई',
              ],
            TutorLanguage.english => [
                'Side opposite 90° = Hypotenuse (c)',
                'Base (a) = 3 units, Height (b) = 4 units',
                'Hypotenuse (c) = √(9 + 16) = 5 units',
              ],
          },
          accent: const Color(0xFFC2410C),
        ),
      _ => _SampleSpec(
          key: 'photosynthesis',
          fileName: 'photosynthesis_page.png',
          subject: switch (language) {
            TutorLanguage.marathi => 'विज्ञान — इयत्ता ७ वी',
            TutorLanguage.hindi => 'विज्ञान — कक्षा 7',
            TutorLanguage.english => 'Class 7 Biology — Plant Nutrition',
          },
          heading: switch (language) {
            TutorLanguage.marathi => 'प्रकाशसंश्लेषण प्रक्रिया',
            TutorLanguage.hindi => 'प्रकाश संश्लेषण प्रक्रिया',
            TutorLanguage.english => 'Photosynthesis in Green Leaves',
          },
          equation: '6CO₂ + 6H₂O + Sunlight → C₆H₁₂O₆ + 6O₂',
          bullets: switch (language) {
            TutorLanguage.marathi => [
                'सूर्यप्रकाश + हरितद्रव्य (Chlorophyll)',
                'मुळे: पाणी (H₂O) · पर्णरंध्रे: CO₂',
                'उत्पादने: ग्लुकोज + ऑक्सिजन (O₂)',
              ],
            TutorLanguage.hindi => [
                'सूर्य का प्रकाश + क्लोरोफिल',
                'जड़ें: जल (H₂O) · रंध्र: CO₂',
                'उत्पाद: ग्लूकोज + ऑक्सीजन (O₂)',
              ],
            TutorLanguage.english => [
                'Inputs: Sunlight + H₂O + CO₂',
                'Factory: Chlorophyll in green leaves',
                'Outputs: Glucose (food) + Oxygen (O₂)',
              ],
          },
          accent: const Color(0xFF15803D),
        ),
    };
  }

  static Future<Uint8List> _renderDiagramPng(_SampleSpec spec) async {
    const width = 760.0;
    const height = 520.0;
    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder, const Rect.fromLTWH(0, 0, width, height));

    // Warm printed textbook page background.
    canvas.drawRect(
      const Rect.fromLTWH(0, 0, width, height),
      Paint()..color = const Color(0xFFFDFBF6),
    );

    // Subtle notebook margin rule & border.
    canvas.drawRect(
      const Rect.fromLTWH(20, 20, width - 40, height - 40),
      Paint()
        ..color = const Color(0xFFDAD2C1)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );

    canvas.drawLine(
      const Offset(20, 92),
      const Offset(width - 20, 92),
      Paint()
        ..color = const Color(0xFFE6DFD1)
        ..strokeWidth = 1.5,
    );

    _drawText(
      canvas,
      spec.subject,
      const Offset(44, 34),
      const TextStyle(
        color: Color(0xFF4E5D58),
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
      width - 88,
    );

    _drawText(
      canvas,
      spec.heading,
      const Offset(44, 56),
      const TextStyle(
        color: Color(0xFF16302B),
        fontSize: 24,
        fontWeight: FontWeight.w700,
      ),
      width - 88,
    );

    // Diagram frame on left half.
    final diagramRect = const Rect.fromLTWH(44, 118, 300, 260);
    canvas.drawRRect(
      RRect.fromRectAndRadius(diagramRect, const Radius.circular(12)),
      Paint()..color = const Color(0xFFF3EFE6),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(diagramRect, const Radius.circular(12)),
      Paint()
        ..color = const Color(0xFFDAD2C1)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5,
    );

    if (spec.key == 'pythagoras') {
      final triangle = Path()
        ..moveTo(96, 332)
        ..lineTo(276, 332)
        ..lineTo(96, 168)
        ..close();
      canvas.drawPath(
        triangle,
        Paint()..color = spec.accent.withValues(alpha: 0.14),
      );
      canvas.drawPath(
        triangle,
        Paint()
          ..color = spec.accent
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3.5,
      );
      canvas.drawRect(
        const Rect.fromLTWH(96, 312, 20, 20),
        Paint()
          ..color = const Color(0xFF16302B)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2,
      );
      _drawText(
        canvas,
        'b = 4',
        const Offset(52, 238),
        const TextStyle(
          color: Color(0xFF16302B),
          fontSize: 16,
          fontWeight: FontWeight.w700,
        ),
        60,
      );
      _drawText(
        canvas,
        'a = 3',
        const Offset(164, 342),
        const TextStyle(
          color: Color(0xFF16302B),
          fontSize: 16,
          fontWeight: FontWeight.w700,
        ),
        80,
      );
      _drawText(
        canvas,
        'c = 5',
        const Offset(196, 224),
        TextStyle(
          color: spec.accent,
          fontSize: 17,
          fontWeight: FontWeight.w700,
        ),
        80,
      );
    } else if (spec.key == 'ohms_law') {
      final circuitRect = const Rect.fromLTWH(92, 168, 204, 154);
      canvas.drawRect(
        circuitRect,
        Paint()
          ..color = const Color(0xFF16302B)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3,
      );
      // Resistor block on top.
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          const Rect.fromLTWH(156, 152, 76, 32),
          const Radius.circular(6),
        ),
        Paint()..color = spec.accent,
      );
      _drawText(
        canvas,
        'R (Ω)',
        const Offset(172, 159),
        const TextStyle(
          color: Colors.white,
          fontSize: 15,
          fontWeight: FontWeight.w700,
        ),
        60,
      );
      // Battery indicator on bottom.
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          const Rect.fromLTWH(160, 306, 68, 30),
          const Radius.circular(6),
        ),
        Paint()..color = const Color(0xFF16302B),
      );
      _drawText(
        canvas,
        'V (+ / -)',
        const Offset(166, 312),
        const TextStyle(
          color: Colors.white,
          fontSize: 13,
          fontWeight: FontWeight.w600,
        ),
        64,
      );
      _drawText(
        canvas,
        'I (Current) →',
        const Offset(146, 236),
        TextStyle(
          color: spec.accent,
          fontSize: 15,
          fontWeight: FontWeight.w700,
        ),
        120,
      );
    } else {
      // Photosynthesis leaf + sun diagram.
      canvas.drawCircle(
        const Offset(104, 174),
        28,
        Paint()..color = const Color(0xFFD97706),
      );
      final leaf = Path()
        ..moveTo(148, 324)
        ..quadraticBezierTo(156, 198, 294, 186)
        ..quadraticBezierTo(286, 316, 148, 324)
        ..close();
      canvas.drawPath(leaf, Paint()..color = spec.accent);
      canvas.drawLine(
        const Offset(148, 324),
        const Offset(276, 200),
        Paint()
          ..color = const Color(0xFFFDFBF6)
          ..strokeWidth = 2.5,
      );
      _drawText(
        canvas,
        'Sunlight + CO₂',
        const Offset(68, 214),
        const TextStyle(
          color: Color(0xFF16302B),
          fontSize: 14,
          fontWeight: FontWeight.w700,
        ),
        120,
      );
      _drawText(
        canvas,
        'O₂ + Glucose',
        const Offset(202, 336),
        const TextStyle(
          color: Color(0xFF16302B),
          fontSize: 14,
          fontWeight: FontWeight.w700,
        ),
        120,
      );
    }

    // Bullet notes on right side.
    var y = 126.0;
    for (final line in spec.bullets) {
      canvas.drawCircle(Offset(376, y + 10), 4, Paint()..color = spec.accent);
      _drawText(
        canvas,
        line,
        Offset(392, y),
        const TextStyle(
          color: Color(0xFF16302B),
          fontSize: 17,
          height: 1.35,
          fontWeight: FontWeight.w500,
        ),
        324,
      );
      y += 66;
    }

    // Key Equation box at bottom.
    final eqRect = const Rect.fromLTWH(44, 404, width - 88, 72);
    canvas.drawRRect(
      RRect.fromRectAndRadius(eqRect, const Radius.circular(10)),
      Paint()..color = spec.accent.withValues(alpha: 0.1),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(eqRect, const Radius.circular(10)),
      Paint()
        ..color = spec.accent
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5,
    );
    _drawText(
      canvas,
      spec.equation,
      const Offset(64, 427),
      const TextStyle(
        color: Color(0xFF16302B),
        fontSize: 20,
        fontWeight: FontWeight.w700,
      ),
      width - 128,
    );

    final picture = recorder.endRecording();
    final image = await picture.toImage(width.toInt(), height.toInt());
    final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
    return byteData!.buffer.asUint8List();
  }

  static void _drawText(
    Canvas canvas,
    String text,
    Offset offset,
    TextStyle style,
    double maxWidth,
  ) {
    final painter = TextPainter(
      text: TextSpan(text: text, style: style),
      textDirection: TextDirection.ltr,
      maxLines: 3,
    )..layout(maxWidth: maxWidth);
    painter.paint(canvas, offset);
  }
}

class _SampleSpec {
  const _SampleSpec({
    required this.key,
    required this.fileName,
    required this.subject,
    required this.heading,
    required this.equation,
    required this.bullets,
    required this.accent,
  });

  final String key;
  final String fileName;
  final String subject;
  final String heading;
  final String equation;
  final List<String> bullets;
  final Color accent;
}
