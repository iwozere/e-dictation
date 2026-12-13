import 'package:e_dictation/features/auth/domain/app_user.dart';
import 'package:e_dictation/features/auth/presentation/providers/auth_provider.dart';
import 'package:e_dictation/features/dictations/domain/dictation_failure.dart';
import 'package:e_dictation/features/dictations/presentation/providers/dictations_provider.dart';
import 'package:e_dictation/features/player/presentation/screens/player_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  Future<void> pumpWithFailure(
    WidgetTester tester,
    DictationFailure failure,
  ) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(
      ProviderScope(
        retry: (_, _) => null,
        overrides: [
          authStateProvider.overrideWith(
            (ref) => Stream.value(
              const AppUser(
                id: 'u1',
                role: UserRole.student,
                displayName: null,
                email: null,
                isAnonymous: true,
              ),
            ),
          ),
          dictationByShareCodeProvider.overrideWith(
            (ref, code) async => throw failure,
          ),
        ],
        child: const MaterialApp(home: PlayerScreen(shareCode: 'ZZZ999')),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('wrong share code tells the student to check it', (tester) async {
    await pumpWithFailure(tester, const DictationNotFound());
    expect(
      find.text('Dictation not found. Check your share code.'),
      findsOneWidget,
    );
  });

  testWidgets('other failures do not blame the share code', (tester) async {
    await pumpWithFailure(tester, const NetworkDictationFailure('offline'));
    expect(find.text('Could not load dictation.'), findsOneWidget);
  });
}
