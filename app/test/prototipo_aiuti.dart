import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ba/design_system/barra_azioni.dart';
import 'package:ba/design_system/barra_navigazione.dart';
import 'package:ba/design_system/campo_codice.dart';
import 'package:ba/design_system/foglio.dart';
import 'package:ba/design_system/pillola.dart';
import 'package:ba/design_system/scheda_den.dart';
import 'package:ba/design_system/touchable.dart';
import 'package:ba/prototipo/cornice.dart';
import 'package:ba/prototipo/navigatore.dart';
import 'package:ba/prototipo/pagina_ingresso.dart';
import 'package:ba/prototipo/stato.dart';
import 'package:ba/prototipo/testi.dart';
import 'aiuti_tocco.dart';

// Gli aiuti comuni dei test del prototipo (task 024c): una sola copia, invece di una per file.

void vista(
  WidgetTester tester, {
  double larghezza = 1500,
  double altezza = 1000,
}) {
  tester.view.physicalSize = Size(larghezza, altezza);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

/// Lo stato finto del prototipo in esecuzione.
StatoProto statoDi(WidgetTester tester) =>
    ProtoScope.leggi(tester.element(find.byType(ProtoNavigatore)));

/// Costruisce il prototipo. Se c'è già (più scenari nello stesso test) riparte dal login con
/// «Torna all'inizio»: lo stato è nuovo, la costruzione dell'app no. Le impostazioni dello **strumento**
/// (testo, larghezza) restano: chi le cambia non unisce i suoi scenari.
Future<StatoProto> avvia(
  WidgetTester tester, {
  double larghezza = 1500,
  double altezza = 1000,
}) async {
  vista(tester, larghezza: larghezza, altezza: altezza);
  if (find.byType(PrototipoApp).evaluate().isNotEmpty) {
    final torna = find.text("Torna all'inizio").first;
    await tester.ensureVisible(torna);
    await toccaIlBersaglio(tester, torna);
    await tester.pump();
  } else {
    await tester.pumpWidget(const PrototipoApp(conSplash: false));
    await tester.pump();
  }
  return statoDi(tester);
}

/// Uno scenario di un test riunito: se un controllo cade, il messaggio dice quale passo.
Future<void> passo(String nome, Future<void> Function() corpo) async {
  try {
    await corpo();
  } on TestFailure catch (e) {
    throw TestFailure('passo «$nome»: ${e.message}');
  }
}

/// Dall'elenco, con l'accesso già fatto (l'accesso lo prova `prototipo_test.dart`).
Future<StatoProto> dentro(
  WidgetTester tester, {
  bool autorizzato = true,
  double larghezza = 1500,
  double altezza = 1000,
}) async {
  final stato = await avvia(tester, larghezza: larghezza, altezza: altezza);
  stato.finisciAccesso('Sara');
  if (autorizzato) stato.daiLAutorizzazione();
  await tester.pump();
  return stato;
}

/// Un tocco, con un fotogramma dopo.
Future<void> tocca(WidgetTester tester, String testo) async {
  // Il titolo di una pagina prende il focus e il focus fa scorrere la pagina con un movimento: finché dura, la
  // pagina ignora i tocchi. Lo si lascia finire: un fotogramma per farlo partire e uno lungo per finirlo (il tempo
  // dei test è finto: non costa nulla).
  await tester.pump();
  await tester.pump(const Duration(seconds: 1));
  // Le voci della barra in basso (050) non hanno testo: si toccano per il nome che leggerebbe lo screen reader.
  final f = find.text(testo).evaluate().isNotEmpty ? find.text(testo).first : find.byWidgetPredicate((w) => w is BaTouchable && w.semanticsLabel == testo).first;
  await tester.ensureVisible(f);
  await tester.pump();
  await toccaIlBersaglio(tester, f);
  await tester.pump();
}

/// Le schede dei DEN della home (050), senza quelle di «Di chi segui» (sono persone, con dati finti): ogni DEN sta in una sola.
bool _eSeguito(BaSchedaDen s) => s.semanticsLabel.endsWith('sul palco adesso');
Finder schedeDenFinder() => find.byWidgetPredicate((w) => w is BaSchedaDen && !_eSeguito(w));
List<BaSchedaDen> schedeDen(WidgetTester tester) => tester.widgetList<BaSchedaDen>(schedeDenFinder()).toList();

/// Un tocco dentro il foglio aperto (la pagina sotto può avere lo stesso testo; se il titolo e
/// un'azione hanno lo stesso testo, vince l'azione).
Future<void> nelFoglio(WidgetTester tester, String testo) async {
  final pillola = find.descendant(
    of: find.byType(BaFoglio),
    matching: find.widgetWithText(BaPillola, testo),
  );
  final secondario = find.descendant(
    of: find.byType(BaFoglio),
    matching: find.widgetWithText(SecondarioIngresso, testo),
  );
  final f = pillola.evaluate().isNotEmpty
      ? pillola.first
      : secondario.evaluate().isNotEmpty
      ? secondario.first
      : find
            .descendant(of: find.byType(BaFoglio), matching: find.text(testo))
            .first;
  await tester.ensureVisible(f);
  await toccaIlBersaglio(tester, f);
  await tester.pump();
}

Finder inFoglio(String testo) =>
    find.descendant(of: find.byType(BaFoglio), matching: find.text(testo));

/// Un foglio sale in 240 ms.
Future<void> sale(WidgetTester tester) =>
    tester.pump(const Duration(milliseconds: 300));

Future<void> altro(WidgetTester tester) async {
  await tester.tap(find.byKey(BaBarraAzioni.chiaveAltro));
  await tester.pump();
  await sale(tester);
}

/// Il secondario a filetto dell'ingresso con quel testo (059c: «Indietro», «Non ora», «Mandalo di nuovo» non sono pillole).
SecondarioIngresso secondarioDi(WidgetTester tester, String testo) =>
    tester.widget<SecondarioIngresso>(find.widgetWithText(SecondarioIngresso, testo).first);

/// Il secondario a filetto **dentro il foglio aperto** (060c: i fogli di «Io» hanno il filetto, non la pillola spenta).
SecondarioIngresso secondarioNelFoglio(WidgetTester tester, String testo) => tester.widget<SecondarioIngresso>(
  find.descendant(of: find.byType(BaFoglio), matching: find.widgetWithText(SecondarioIngresso, testo)).first,
);

BaPillola pillolaDi(WidgetTester tester, String testo) =>
    tester.widget<BaPillola>(find.widgetWithText(BaPillola, testo).first);

/// La pillola con quel testo **dentro il foglio aperto** (la pagina sotto può averne una con lo stesso testo).
BaPillola pillolaNelFoglio(WidgetTester tester, String testo) => tester.widget<BaPillola>(
  find.descendant(of: find.byType(BaFoglio), matching: find.widgetWithText(BaPillola, testo)).first,
);

/// Le due azioni di un foglio sono **alla pari** (041, A122; 047): la prima `chiara`, la seconda `attiva`.
void allaPari(WidgetTester tester, String prima, String seconda) {
  expect(pillolaNelFoglio(tester, prima).variante, BaVariantePillola.chiara, reason: prima);
  expect(pillolaNelFoglio(tester, seconda).variante, BaVariantePillola.attiva, reason: seconda);
}

/// Un foglio **«principale + servizio»** (041d): la seconda azione è `spenta` («Non ora», «Chiudi»: non è una scelta).
/// La variante della principale è quella che il design classifica (dal 047 `chiara`, `attiva` solo nei distruttivi e nell'azione inattiva); se oggi diverge, il test
/// passa il valore di oggi con il perché (il 041d cambia solo la seconda azione; 014 G2 bis, che il 042 ha riportato a filetto, non è più una divergenza).
void principaleEServizio(WidgetTester tester, String principale, String servizio, {BaVariantePillola? variante}) {
  if (variante != null) expect(pillolaNelFoglio(tester, principale).variante, variante, reason: principale);
  expect(pillolaNelFoglio(tester, servizio).variante, BaVariantePillola.spenta, reason: '$servizio: servizio, spenta');
}

/// Come [principaleEServizio], per i fogli di «Io» (060c): la principale è una pillola, il servizio un secondario a filetto.
void principaleESecondario(WidgetTester tester, String principale, String secondario, {BaVariantePillola? variante}) {
  if (variante != null) expect(pillolaNelFoglio(tester, principale).variante, variante, reason: principale);
  expect(secondarioNelFoglio(tester, secondario).onTap, isNotNull, reason: '$secondario: secondario a filetto, attivo');
}

Finder campoCodice() => find.descendant(
  of: find.byType(BaCampoCodice),
  matching: find.byType(EditableText),
);

/// Scrive nel primo campo di testo della pagina.
Future<void> scriviNellaPagina(WidgetTester tester, String testo) async {
  await tester.enterText(find.byType(EditableText).first, testo);
  await tester.pump();
}

/// L'accesso intero: email, codice, «Ho capito», «Accetto», nickname, «Continua» e, se [passoParlare], il passo
/// facoltativo «Vuoi poter parlare?» con «Non ora» (037 G1): si arriva all'elenco, in ascolto.
Future<void> accedi(WidgetTester tester, {String nickname = 'Sara', bool passoParlare = true}) async {
  await scriviNellaPagina(tester, 'sara.m@example.it');
  await tocca(tester, 'Ricevi il codice');
  await tester.enterText(campoCodice(), '123456');
  await tester.pump();
  await tocca(tester, 'Conferma');
  await tocca(tester, 'Ho capito');
  await tocca(tester, 'Accetto');
  await scriviNellaPagina(tester, nickname);
  await tocca(tester, 'Continua');
  if (passoParlare) await tocca(tester, 'Non ora');
}

/// Da B1 (060c) non si torna con «Indietro»: B1 è la radice della scheda «Io». Si lascia con la voce «Home» della barra.
Future<void> tornaAllaHome(WidgetTester tester) async {
  final voce = tester.widget<BaBarraNavigazione>(find.byType(BaBarraNavigazione)).voci.firstWhere((v) => v.nome == T.navHome);
  voce.onTap!();
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 500));
}
