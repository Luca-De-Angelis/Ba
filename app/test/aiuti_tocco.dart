import 'package:flutter_test/flutter_test.dart';

import 'package:ba/design_system/touchable.dart';

// Gli aiuti di tocco comuni dei test dei componenti (task 039d). Non è un `_test.dart`: non costa un file.

/// Tocca il **bersaglio** che contiene [finder]: il `BaTouchable` antenato più vicino, se c'è; altrimenti
/// [finder] stesso.
///
/// Perché: in una riga toccabile il centro del testo cercato spesso non cade sul testo (sotto c'è la
/// descrizione della stessa riga, o il riquadro che la contiene), e `tester.tap` avvisa con
/// `warnIfMissed`. Il tocco vero arriva alla riga: è il `BaTouchable` che lo riceve e che questi test
/// vogliono provare. Misurato con `hitTestOnBinding` nel task 039d: al centro dell'antenato il percorso
/// del tocco arriva sempre al `BaTouchable`. Mai tacere l'avviso con `warnIfMissed` a falso: una guardia in `documentazione_test.dart` lo controlla (040d).
Future<void> toccaIlBersaglio(WidgetTester tester, Finder finder) async {
  final antenati = find.ancestor(of: finder, matching: find.byType(BaTouchable));
  await tester.tap(antenati.evaluate().isNotEmpty ? antenati.first : finder);
}
