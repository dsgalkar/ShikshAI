import 'dart:typed_data';

/// Immutable representation of a textbook page image loaded in memory.
///
/// Always stores [bytes] directly instead of platform file paths so Flutter Web
/// `XFile` uploads remain safe and cross-platform.
class TextbookPage {
  const TextbookPage({
    required this.id,
    required this.fileName,
    required this.mimeType,
    required this.bytes,
    this.subject = 'Foundational STEM',
    this.sampleKey,
  });

  final String id;
  final String fileName;
  final String mimeType;
  final Uint8List bytes;
  final String subject;
  final String? sampleKey;

  int get sizeKb => (bytes.lengthInBytes / 1024).ceil();

  bool get isSample => sampleKey != null;
}
