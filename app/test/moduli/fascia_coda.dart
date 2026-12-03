import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ba/design_system/fascia_coda.dart';

// BaFasciaCoda (task 039, Inventario): «In coda» / «In attesa» con una frase. Una parola e un bordo, mai un numero.

Widget _app(Widget child, {double testo = 1.0}) => Directionality(
      textDirection: TextDirection.ltr,
      child: MediaQuery(
        data: MediaQueryData(size: const Size(360, 800), textScaler: TextScaler.linear(testo)),
        child: Align(alignment: Alignment.topLeft, child: SizedBox(width: 360, child: child)),
      ),
    );

void main() {
  testWidgets("dice la parola e la frase, e nient'altro: nessun numero, nessuna posizione", (tester) async {
    await tester.pumpWidget(_app(const BaFasciaCoda(stato: 'In attesa', frase: 'Ti avvisiamo quando arriva qualcuno.')));
    final testi = [for (final t in tester.widgetList<Text>(find.byType(Text))) t.data];
    expect(testi, ['In attesa', 'Ti avvisiamo quando arriva qualcuno.']);
    for (final t in testi) {
      expect(RegExp(r'\d').hasMatch(t!), isFalse, reason: t);
    }
  });

  testWidgets('per lo screen reader è un solo nodo, con la parola e la frase', (tester) async {
    final semantica = tester.ensureSemantics();
    await tester.pumpWidget(_app(const BaFasciaCoda(stato: 'In coda', frase: 'Ti avvisiamo quando tocca a te.', annuncia: true)));
    expect(find.bySemanticsLabel('In coda. Ti avvisiamo quando tocca a te.'), findsOneWidget);
    semantica.dispose();
  });

  testWidgets('a testo 2,0 la frase va a capo e la fascia cresce, senza errori', (tester) async {
    await tester.pumpWidget(_app(const BaFasciaCoda(stato: 'In attesa', frase: 'Ti avvisiamo quando arriva qualcuno.'), testo: 2.0));
    expect(tester.takeException(), isNull);
    expect(tester.getSize(find.byType(BaFasciaCoda)).width, 360);
  });
}
