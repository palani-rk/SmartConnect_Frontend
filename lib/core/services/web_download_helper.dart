import 'dart:html' as html;

void downloadWebFile(String path) {
  final anchor = html.AnchorElement(href: path)
    ..download = 'voice_recording_${DateTime.now().millisecondsSinceEpoch}.wav'
    ..click();
}