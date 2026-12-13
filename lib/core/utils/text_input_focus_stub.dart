/// Whether the platform's text input really has keyboard focus.
///
/// Only the web can disagree with Flutter's own focus state, so this is always
/// true elsewhere.
bool get platformTextInputHasFocus => true;
