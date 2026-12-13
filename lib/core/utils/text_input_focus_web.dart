import 'package:web/web.dart' as web;

/// Whether a text `<input>`/`<textarea>` currently has the browser's focus.
bool get platformTextInputHasFocus {
  final tag = web.document.activeElement?.tagName.toUpperCase();
  return tag == 'INPUT' || tag == 'TEXTAREA';
}
