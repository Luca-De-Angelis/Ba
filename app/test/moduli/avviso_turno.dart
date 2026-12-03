import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ba/design_system/avviso_turno.dart';
import 'package:ba/design_system/pillola.dart';

// BaAvvisoTurno (task 039, N1–N5): la struttura dell'avviso. Le superfici di sistema (isola, notifica) non sono qui.

Widget _app(Widget child, {double testo = 1.0, double larghezza = 360}) => Directionality(
      textDirection: TextDirection.ltr,
      child: MediaQuery(
        data: MediaQueryData(size: Size(larghezza, 800), textScaler: TextScaler.linear(testo)),
        child: Shortcuts(
          shortcuts: WidgetsApp.defaultShortcuts,
          child: Align(alignment: Alignment.topLeft, child: SizedBox(width: larghezza, child: child)),
        ),
      ),
    );

BaAvvisoTurno _avviso({String? tempo, VoidCallback? onEntra, VoidCallback? onEsci, String uscita = 'Esci dalla coda'}) => BaAvvisoTurno(
      etichetta: 'BA · in coda',
      titolo: 'Cucina di notte',
      frase: 'Si è liberato un posto in Cucina di notte',
      tempo: tempo,
      entraTesto: 'Entra',
      onEntra: onEntra ?? () {},
      uscitaTesto: uscita,
      onEsci: onEsci ?? () {},
    );

void main() {
  testWidgets("icona, etichetta, titolo, frase, il tempo come frase ferma e due pulsanti: «Entra» e l'uscita", (tester) async {
    await tester.pumpWidget(_app(_avviso(tempo: 'Hai pochi secondi per entrare.')));
    expect(find.text('BA · in coda'), findsOneWidget);
    expect(find.text('Cucina di notte'), findsOneWidget);
    expect(find.text('Si è liberato un posto in Cucina di notte'), findsOneWidget);
    expect(find.text('Hai pochi secondi per entrare.'), findsOneWidget);
    expect(find.byType(BaPillola), findsNWidgets(2));
    expect(tester.widget<BaPillola>(find.widgetWithText(BaPillola, 'Entra')).variante, BaVariantePillola.attiva);
    expect(tester.widget<BaPillola>(find.widgetWithText(BaPillola, 'Esci dalla coda')).variante, BaVariantePillola.spenta);
  });

  testWidgets('nessuna posizione, nessun conteggio, nessuna azione sul microfono', (tester) async {
    await tester.pumpWidget(_app(_avviso(tempo: 'Hai pochi secondi per entrare.')));
    final testi = [for (final t in tester.widgetList<Text>(find.byType(Text))) t.data ?? ''];
    for (final t in testi) {
      expect(RegExp(r'\d|°|/').hasMatch(t), isFalse, reason: 'né posizione né conteggio: «$t»');
      expect(t.toLowerCase().contains('microfono'), isFalse, reason: 'nessuna azione sul microfono: «$t»');
    }
  });

  testWidgets("«Entra» e l'uscita rispondono al tocco", (tester) async {
    var entra = 0, esci = 0;
    await tester.pumpWidget(_app(_avviso(onEntra: () => entra++, onEsci: () => esci++)));
    await tester.tap(find.text('Entra'));
    await tester.tap(find.text('Esci dalla coda'));
    expect(entra, 1);
    expect(esci, 1);
  });

  testWidgets("a testo 2,0 i pulsanti vanno uno sotto l'altro, senza spezzare una parola", (tester) async {
    await tester.pumpWidget(_app(_avviso(uscita: 'Esci dall’attesa'), testo: 2.0));
    expect(tester.takeException(), isNull);
    final entra = tester.getRect(find.widgetWithText(BaPillola, 'Entra'));
    final esci = tester.getRect(find.widgetWithText(BaPillola, 'Esci dall’attesa'));
    expect(esci.top, greaterThanOrEqualTo(entra.bottom), reason: "uno sotto l'altro");
  });

  testWidgets('semantica: un nodo con etichetta, titolo e frase; i pulsanti sono nodi a parte', (tester) async {
    final semantica = tester.ensureSemantics();
    await tester.pumpWidget(_app(_avviso()));
    expect(find.bySemanticsLabel('BA · in coda. Cucina di notte. Si è liberato un posto in Cucina di notte'), findsOneWidget);
    expect(find.bySemanticsLabel('Entra'), findsOneWidget);
    expect(find.bySemanticsLabel('Esci dalla coda'), findsOneWidget);
    semantica.dispose();
  });
}
