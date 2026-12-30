import 'dart:async';
import 'dart:convert';

/// Un événement Server-Sent Events : son nom (`event:`) et ses données (`data:`, lignes jointes par `\n`).
class SseEvent {
  const SseEvent(this.event, this.data);
  final String? event;
  final String data;
}

/// Découpe un flux d'octets SSE en événements. Tolère `\r\n`, les commentaires (`:`) et un dernier événement
/// sans ligne vide finale.
Stream<SseEvent> parseSse(Stream<List<int>> bytes) async* {
  String? event;
  final data = <String>[];
  await for (final line in bytes.transform(utf8.decoder).transform(const LineSplitter())) {
    if (line.isEmpty) {
      if (data.isNotEmpty) yield SseEvent(event, data.join('\n'));
      event = null;
      data.clear();
      continue;
    }
    if (line.startsWith(':')) continue;
    final colon = line.indexOf(':');
    final field = colon < 0 ? line : line.substring(0, colon);
    var value = colon < 0 ? '' : line.substring(colon + 1);
    if (value.startsWith(' ')) value = value.substring(1);
    switch (field) {
      case 'event':
        event = value;
      case 'data':
        data.add(value);
    }
  }
  if (data.isNotEmpty) yield SseEvent(event, data.join('\n'));
}
