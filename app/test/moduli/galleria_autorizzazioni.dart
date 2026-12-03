import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ba/design_system/conferma_revoca.dart';
import 'package:ba/design_system/pagina_autorizzazioni.dart';
import 'package:ba/design_system/pillola.dart';
import 'package:ba/galleria/galleria_autorizzazioni.dart';

import '../aiuti_tocco.dart';

// La galleria «Autorizzazioni» (task 039e): la pagina con e senza autorizzazione, la conferma come pagina e come
// foglio (frase di prova A e B), a 360 e 744 dp e a testo 2,0.

Widget _galleria({double larghezza = 360, double testo = 1.0}) => Directionality(
      textDirection: TextDirection.ltr,
      child: MediaQuery(
        data: MediaQueryData(size: Size(larghezza + 80, 1400), textScaler: TextScaler.linear(testo)),
        child: Shortcuts(shortcuts: WidgetsApp.defaultShortcuts, child: const GalleriaAutorizzazioni()),
      ),
    );

void _vista(WidgetTester tester, double larghezza) {
  tester.view.physicalSize = Size(larghezza + 80, 1400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

Future<void> _tocca(WidgetTester tester, String testo) async {
  final f = find.text(testo).first;
  await tester.ensureVisible(f);
  await toccaIlBersaglio(tester, f);
  await tester.pump();
}

void main() {
  testWidgets('la galleria si costruisce a 360 e 744, a testo 2,0, con i due componenti e la frase A e la B del foglio', (tester) async {
    for (final (larghezza, testo) in [(360.0, 1.0), (744.0, 1.0), (360.0, 2.0)]) {
      _vista(tester, larghezza);
      await tester.pumpWidget(_galleria(larghezza: larghezza, testo: testo));
      expect(tester.takeException(), isNull, reason: 'a $larghezza con testo $testo');
      expect(find.byType(BaPaginaAutorizzazioni), findsOneWidget);
      expect(find.byType(BaConfermaRevoca), findsNWidgets(3));
      expect(find.text('Se stai parlando, scendi dal palco: la voce si ferma. Resti in ascolto.'), findsOneWidget);
      expect(find.text('Uscirai da questo DEN.'), findsOneWidget);
    }
  });

  testWidgets('con e senza autorizzazione: «Revoca» c\'è solo con; senza una frase e nessun tasto', (tester) async {
    _vista(tester, 360);
    await tester.pumpWidget(_galleria());
    final inPagina = find.descendant(of: find.byType(BaPaginaAutorizzazioni), matching: find.byType(BaPillola));
    expect(find.descendant(of: find.byType(BaPaginaAutorizzazioni), matching: find.text('Revoca')), findsOneWidget);
    expect(inPagina, findsOneWidget, reason: 'solo «Revoca»: «Indietro» della galleria non è una pillola');
    await _tocca(tester, 'Con autorizzazione');
    expect(find.descendant(of: find.byType(BaPaginaAutorizzazioni), matching: find.text('Revoca')), findsNothing);
    expect(inPagina, findsNothing, reason: 'nessun tasto, nemmeno per dare l\'autorizzazione');
    expect(find.text('Non l\'hai data. La dai quando vuoi parlare.'), findsOneWidget);
  });

  testWidgets('«Dopo la revoca» mostra la frase ferma; i pulsanti scrivono l\'ultimo tocco', (tester) async {
    _vista(tester, 360);
    await tester.pumpWidget(_galleria());
    expect(find.text('Hai revocato l\'autorizzazione.'), findsNothing);
    await _tocca(tester, 'Dopo la revoca');
    expect(find.text('Hai revocato l\'autorizzazione.'), findsOneWidget);
    await _tocca(tester, 'Revoca');
    expect(find.text('Ultimo tocco: Revoca'), findsOneWidget);
    await _tocca(tester, 'Larghezza 360');
    await _tocca(tester, 'Testo 1,0');
    expect(tester.takeException(), isNull);
  });
}
