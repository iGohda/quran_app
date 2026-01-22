import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:equran_uas/screens/list_surah_screen.dart';
import 'package:equran_uas/providers/surah_provider.dart';

void main() {
  testWidgets('ListSurahScreen shows loading indicator', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: ChangeNotifierProvider(
          create: (_) => SurahProvider(),
          child: const ListSurahScreen(),
        ),
      ),
    );

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('ListSurahScreen shows list after loading', (tester) async {
    final provider = SurahProvider();

    await tester.pumpWidget(
      MaterialApp(
        home: ChangeNotifierProvider.value(
          value: provider,
          child: const ListSurahScreen(),
        ),
      ),
    );

    await provider.fetchSurahList();
    await tester.pumpAndSettle();

    expect(find.byType(ListView), findsOneWidget);
    expect(find.byType(Card), findsWidgets);
  });
}