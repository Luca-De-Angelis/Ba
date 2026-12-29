import 'dart:ui' show ImageFilter;

import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ba/design_system/anello.dart';
import 'package:ba/design_system/palco.dart';
import 'package:ba/design_system/palco/disposizione.dart';
import 'package:ba/design_system/presenza.dart';
import 'package:ba/design_system/tokens.dart';

const _telefono = Size(360, 800);
const _tablet = Size(744, 1000);
const _scatola = Size(320, 420);

Widget _app(
  Widget child, {
  Size schermo = _telefono,
  double testo = 1,
  bool riduci = false,
}) =>
    Directionality(
      textDirection: TextDirection.ltr,
      child: MediaQuery(
        data: MediaQueryData(size: schermo, textScaler: TextScaler.linear(testo), disableAnimations: riduci),
        child: Align(alignment: Alignment.topLeft, child: child),
      ),
    );

/// Il palco in una scatola di misura data.
Widget _palco(
  List<BaPersonaPalco> persone, {
  Size scatola = _scatola,
  Size schermo = _telefono,
  BaStatoPalco stato = const BaStatoPalco.vivo(),
  bool invito = true,
}) =>
    SizedBox.fromSize(
      size: scatola,
      child: BaPalco(
        persone: persone,
        larghezzaSchermo: schermo.width,
        stato: stato,
        semanticsLabel: 'Palco di prova',
        invitoTitolo: invito ? 'Il palco è libero.' : null,
        invitoTesto: invito ? 'Puoi salire quando vuoi.' : null,
      ),
    );

List<BaPersonaPalco> _persone(
  int n, {
  Set<int> parlano = const {},
  Set<int> perse = const {},
  double ampiezza = 1,
}) =>
    [
      for (var i = 0; i < n; i++)
        BaPersonaPalco(
          id: 'p$i',
          indiceTinta: i,
          indiceSagoma: i % 5,
          iniziali: 'P$i',
          semanticsLabel: 'Persona $i',
          semanticsLabelParla: 'Persona $i, sta parlando',
          parla: parlano.contains(i),
          ampiezza: parlano.contains(i) ? ampiezza : 0,
          persa: perse.contains(i),
          onTap: () {},
        ),
    ];

Finder _presenze() => find.byType(BaPresenza);

/// Gli anelli che stanno davvero disegnando una voce (`parla`).
List<BaAnello> _anelli(WidgetTester tester) =>
    tester.widgetList<BaAnello>(find.byType(BaAnello)).where((a) => a.parla).toList();

/// Il diametro: l'ingombro di una presenza meno la banda dell'anello.
double _diametro(WidgetTester tester) =>
    tester.getSize(_presenze().first).width - 2 * BaPresenza.banda;

/// I centri delle presenze, relativi all'angolo del palco, nell'ordine della
/// lista.
List<Offset> _centri(WidgetTester tester) {
  final origine = tester.getTopLeft(find.byType(BaPalco));
  return [
    for (var i = 0; i < _presenze().evaluate().length; i++)
      tester.getCenter(_presenze().at(i)) - origine,
  ];
}

/// Quante presenze per riga (righe dall'alto in basso).
List<int> _righe(List<Offset> centri) {
  final righe = <double, int>{};
  for (final c in centri) {
    final chiave = righe.keys.firstWhere(
      (y) => (y - c.dy).abs() < 0.5,
      orElse: () => c.dy,
    );
    righe[chiave] = (righe[chiave] ?? 0) + 1;
  }
  final ordinate = righe.keys.toList()..sort();
  return [for (final y in ordinate) righe[y]!];
}

/// Esegue [corpo] con `debugPrint` deviato su [messaggi] (e ripristinato prima
/// della fine del test, come vuole il binding).
Future<void> _cattura(List<String?> messaggi, Future<void> Function() corpo) async {
  final vecchio = debugPrint;
  debugPrint = (message, {wrapWidth}) => messaggi.add(message);
  try {
    await corpo();
  } finally {
    debugPrint = vecchio;
  }
}

List<Offset> _attesi(int n, Size scatola, Size schermo) =>
    disponiPalco(persone: n, scatola: scatola, larghezzaSchermo: schermo.width).centri;

void main() {
  group('disposizione', () {
    testWidgets('1 persona, schermo 360, scatola 320 × 420: 208, al centro', (tester) async {
      await tester.pumpWidget(_app(_palco(_persone(1))));
      expect(_presenze(), findsOneWidget);
      expect(_diametro(tester), 208);
      expect(_centri(tester).single, const Offset(160, 210));
    });

    testWidgets('8 persone: 88, righe 3+2+3', (tester) async {
      await tester.pumpWidget(_app(_palco(_persone(8))));
      expect(_presenze(), findsNWidgets(8));
      expect(_diametro(tester), 88);
      expect(_righe(_centri(tester)), [3, 2, 3]);
    });

    testWidgets('schermo 744: i diametri del tablet (312 per una persona)', (tester) async {
      const scatola = Size(680, 600);
      await tester.pumpWidget(_app(_palco(_persone(1), scatola: scatola, schermo: _tablet), schermo: _tablet));
      expect(_diametro(tester), 312);
      await tester.pumpWidget(_app(_palco(_persone(2), scatola: scatola, schermo: _tablet), schermo: _tablet));
      await tester.pumpAndSettle(); // salire una persona assesta il palco in 320 ms (055c)
      expect(_diametro(tester), 234);
    });

    testWidgets('i centri sono quelli di disponiPalco, nell\'ordine della lista', (tester) async {
      for (final n in [2, 3, 5, 7]) {
        await tester.pumpWidget(_app(_palco(_persone(n))));
        await tester.pumpAndSettle(); // l'assestamento (055c)
        final centri = _centri(tester);
        final attesi = _attesi(n, _scatola, _telefono);
        for (var i = 0; i < n; i++) {
          expect(centri[i].dx, closeTo(attesi[i].dx, 1e-6), reason: 'n = $n, i = $i');
          expect(centri[i].dy, closeTo(attesi[i].dy, 1e-6), reason: 'n = $n, i = $i');
        }
      }
    });

    testWidgets('con «riduci movimento», cambio del numero di persone: disposizione nuova al primo fotogramma, senza animazioni',
        (tester) async {
      await tester.pumpWidget(_app(_palco(_persone(2)), riduci: true));
      await tester.pumpWidget(_app(_palco(_persone(5)), riduci: true));
      expect(_presenze(), findsNWidgets(5));
      final centri = _centri(tester);
      final attesi = _attesi(5, _scatola, _telefono);
      for (var i = 0; i < 5; i++) {
        expect(centri[i].dx, closeTo(attesi[i].dx, 1e-6));
        expect(centri[i].dy, closeTo(attesi[i].dy, 1e-6));
      }
      expect(tester.hasRunningAnimations, isFalse);
      await tester.pumpWidget(_app(_palco(_persone(3)), riduci: true));
      expect(_presenze(), findsNWidgets(3));
      expect(tester.hasRunningAnimations, isFalse);
    });

    // ---- L'assestamento (055c, A151): 320 ms, solo la posizione e il diametro di chi c'era.

    /// Il diametro della presenza i-esima (nell'ordine della lista).
    double diametroDi(WidgetTester tester, int i) =>
        tester.getSize(_presenze().at(i)).width - 2 * BaPresenza.banda;

    /// Ogni sagoma almeno al minimo e dentro la scatola del palco.
    void dentro(WidgetTester tester, String quando) {
      final centri = _centri(tester);
      for (var i = 0; i < centri.length; i++) {
        final d = diametroDi(tester, i);
        expect(d, greaterThanOrEqualTo(BaPresenzaTokens.minimo - 1e-6), reason: '$quando: presenza $i sotto il minimo');
        expect(centri[i].dx - d / 2, greaterThanOrEqualTo(-0.01), reason: '$quando: presenza $i fuori a sinistra');
        expect(centri[i].dy - d / 2, greaterThanOrEqualTo(-0.01), reason: '$quando: presenza $i fuori in alto');
        expect(centri[i].dx + d / 2, lessThanOrEqualTo(_scatola.width + 0.01), reason: '$quando: presenza $i fuori a destra');
        expect(centri[i].dy + d / 2, lessThanOrEqualTo(_scatola.height + 0.01), reason: '$quando: presenza $i fuori in basso');
      }
      expect(find.descendant(of: find.byType(BaPalco), matching: find.byType(Scrollable)), findsNothing, reason: 'il palco non scorre mai');
    }

    testWidgets('salgono tre persone: chi c\'era si assesta in 320 ms, chi arriva sta già al suo posto', (tester) async {
      await tester.pumpWidget(_app(_palco(_persone(2))));
      await tester.pumpAndSettle();
      final prima = _attesi(2, _scatola, _telefono);
      final dopo = _attesi(5, _scatola, _telefono);
      final d2 = disponiPalco(persone: 2, scatola: _scatola, larghezzaSchermo: 360).diametro;
      final d5 = disponiPalco(persone: 5, scatola: _scatola, larghezzaSchermo: 360).diametro;
      expect(d5, lessThan(d2), reason: 'la prova ha senso: cambiano posizione e diametro');

      await tester.pumpWidget(_app(_palco(_persone(5))));
      expect(tester.hasRunningAnimations, isTrue, reason: 'un solo controllo, in corso');
      // Primo fotogramma: chi c'era è dov'era; chi arriva compare già alla sua posizione e al suo
      // diametro finali, senza effetti. Mentre gli altri si muovono possono sovrapporsi per un
      // attimo: è voluto (T8: le presenze compaiono, solo chi c'era si sposta).
      var centri = _centri(tester);
      for (var i = 0; i < 2; i++) {
        expect(centri[i].dx, closeTo(prima[i].dx, 1e-6));
        expect(centri[i].dy, closeTo(prima[i].dy, 1e-6));
        expect(diametroDi(tester, i), closeTo(d2, 1e-6));
      }
      for (var i = 2; i < 5; i++) {
        expect(centri[i].dx, closeTo(dopo[i].dx, 1e-6), reason: 'chi arriva sta già al suo posto');
        expect(centri[i].dy, closeTo(dopo[i].dy, 1e-6));
        expect(diametroDi(tester, i), closeTo(d5, 1e-6), reason: 'e al suo diametro');
      }
      dentro(tester, 'a 0 ms');

      // A metà: chi c'era sta fra le due disposizioni, tutti dentro la scatola e almeno 32.
      await tester.pump(const Duration(milliseconds: 160));
      centri = _centri(tester);
      for (var i = 0; i < 2; i++) {
        final dMezzo = diametroDi(tester, i);
        expect(dMezzo, lessThan(d2));
        expect(dMezzo, greaterThan(d5));
        final c = prima[i] + (dopo[i] - prima[i]) * 0.5;
        expect((centri[i] - prima[i]).distance, greaterThan(0), reason: 'si è mosso');
        expect((centri[i] - dopo[i]).distance, greaterThan(0), reason: 'non è ancora arrivato');
        expect((centri[i] - c).distance, lessThan((dopo[i] - prima[i]).distance), reason: 'sta sul percorso, non fuori');
      }
      dentro(tester, 'a 160 ms');

      // A 320 ms: la disposizione di disponiPalco, esatta.
      await tester.pump(const Duration(milliseconds: 160));
      await tester.pumpAndSettle();
      expect(tester.hasRunningAnimations, isFalse);
      centri = _centri(tester);
      for (var i = 0; i < 5; i++) {
        expect(centri[i].dx, closeTo(dopo[i].dx, 1e-6));
        expect(centri[i].dy, closeTo(dopo[i].dy, 1e-6));
        expect(diametroDi(tester, i), closeTo(d5, 1e-6));
      }
      dentro(tester, 'a 320 ms');
    });

    testWidgets('chi esce sparisce subito e gli altri si assestano; un secondo cambio riparte dal punto in cui è', (tester) async {
      await tester.pumpWidget(_app(_palco(_persone(8))));
      await tester.pumpAndSettle();
      await tester.pumpWidget(_app(_palco(_persone(5))));
      expect(_presenze(), findsNWidgets(5), reason: 'chi esce non resta');
      await tester.pump(const Duration(milliseconds: 100));
      final aMeta = _centri(tester);
      final dMeta = diametroDi(tester, 0);
      dentro(tester, 'a 100 ms');
      // Ne arrivano due mentre il primo assestamento è in volo: riparte da dove sono.
      await tester.pumpWidget(_app(_palco(_persone(7))));
      final subito = _centri(tester);
      for (var i = 0; i < 5; i++) {
        expect(subito[i].dx, closeTo(aMeta[i].dx, 1e-6), reason: 'riparte dal punto in cui è');
        expect(subito[i].dy, closeTo(aMeta[i].dy, 1e-6));
      }
      expect(diametroDi(tester, 0), closeTo(dMeta, 1e-6));
      await tester.pumpAndSettle();
      final fine = _centri(tester);
      final attesi = _attesi(7, _scatola, _telefono);
      for (var i = 0; i < 7; i++) {
        expect(fine[i].dx, closeTo(attesi[i].dx, 1e-6));
        expect(fine[i].dy, closeTo(attesi[i].dy, 1e-6));
      }
      expect(tester.hasRunningAnimations, isFalse);
    });

    testWidgets('se cambia anche la scatola, o c\'è un foglio aperto, scatta senza animare', (tester) async {
      await tester.pumpWidget(_app(_palco(_persone(2))));
      await tester.pumpAndSettle();
      // Insieme e scatola cambiano nello stesso momento: si interpola solo sulla stessa scatola.
      const altra = Size(260, 300);
      await tester.pumpWidget(_app(_palco(_persone(5), scatola: altra)));
      final attesi = disponiPalco(persone: 5, scatola: altra, larghezzaSchermo: 360).centri;
      final centri = _centri(tester);
      for (var i = 0; i < 5; i++) {
        expect(centri[i].dx, closeTo(attesi[i].dx, 1e-6));
        expect(centri[i].dy, closeTo(attesi[i].dy, 1e-6));
      }
      await tester.pumpAndSettle();
      // Con un foglio aperto (`dietro`) l'assestamento non anima.
      Widget dietro(int n) => _app(SizedBox.fromSize(
            size: _scatola,
            child: BaPalco(persone: _persone(n), larghezzaSchermo: 360, semanticsLabel: 'Palco', dietro: true),
          ));
      await tester.pumpWidget(dietro(3));
      await tester.pumpWidget(dietro(6));
      final conFoglio = _centri(tester);
      final attesi6 = _attesi(6, _scatola, _telefono);
      for (var i = 0; i < 6; i++) {
        expect(conFoglio[i].dx, closeTo(attesi6[i].dx, 1e-6));
        expect(conFoglio[i].dy, closeTo(attesi6[i].dy, 1e-6));
      }
      expect(tester.hasRunningAnimations, isFalse);
    });

    testWidgets('8 persone: nessuna sparisce al restringersi della scatola', (tester) async {
      // L'avviso di sfora è atteso.
      await _cattura([], () async {
        var precedente = double.infinity;
        for (final lato in [320.0, 260.0, 200.0, 150.0, 120.0, 90.0]) {
          await tester.pumpWidget(_app(_palco(_persone(8), scatola: Size(lato, lato + 100))));
          expect(_presenze(), findsNWidgets(8), reason: 'scatola $lato');
          final d = _diametro(tester);
          expect(d, lessThanOrEqualTo(precedente), reason: 'non cresce mai');
          expect(d, greaterThanOrEqualTo(BaPresenzaTokens.minimo));
          precedente = d;
        }
      });
      expect(tester.takeException(), isNull);
    });
  });

  group('stato vuoto', () {
    testWidgets('0 persone: nessuna presenza e l\'invito', (tester) async {
      await tester.pumpWidget(_app(_palco(const [])));
      expect(_presenze(), findsNothing);
      expect(find.text('Il palco è libero.'), findsOneWidget);
      expect(find.text('Puoi salire quando vuoi.'), findsOneWidget);
    });

    testWidgets('l\'invito c\'è solo in vivo e con 0 persone', (tester) async {
      await tester.pumpWidget(_app(_palco(_persone(1))));
      expect(find.text('Il palco è libero.'), findsNothing);
      await tester.pumpWidget(_app(_palco(const [], stato: const BaStatoPalco.congelato())));
      expect(find.text('Il palco è libero.'), findsNothing);
      await tester.pumpWidget(_app(_palco(const [], stato: const BaStatoPalco.scheletro(0))));
      expect(find.text('Il palco è libero.'), findsNothing);
      await tester.pumpWidget(_app(_palco(const [], invito: false)));
      expect(find.byType(Text), findsNothing);
    });

    testWidgets('l\'invito non mette pressione: nessun conteggio, nessuna azione', (tester) async {
      await tester.pumpWidget(_app(_palco(const [])));
      expect(find.byType(Text), findsNWidgets(2));
      expect(find.byType(GestureDetector), findsNothing);
    });
  });

  group('le voci insieme', () {
    double scalaAnello(WidgetTester tester, int i) => tester
        .widget<ScaleTransition>(find.descendant(
          of: _presenze().at(i),
          matching: find.byType(ScaleTransition),
        ))
        .scale
        .value;

    testWidgets('due che parlano: tutte e due ricevono voci 2, anello più piccolo', (tester) async {
      await tester.pumpWidget(_app(_palco(_persone(3, parlano: {0}))));
      final unaVoce = scalaAnello(tester, 0);
      expect(_anelli(tester).map((a) => a.voci), [1]);

      await tester.pumpWidget(_app(_palco(_persone(3, parlano: {0, 2}))));
      expect(_anelli(tester).map((a) => a.voci), [2, 2]);
      expect(scalaAnello(tester, 0), lessThan(unaVoce));
      expect(scalaAnello(tester, 2), lessThan(unaVoce));
      expect(scalaAnello(tester, 0), closeTo(scalaAnello(tester, 2), 1e-9));
    });

    testWidgets('tre voci: voci 3; chi ha perso la linea non conta', (tester) async {
      await tester.pumpWidget(_app(_palco(_persone(4, parlano: {0, 1, 2}))));
      expect(_anelli(tester).map((a) => a.voci), [3, 3, 3]);
      await tester.pumpWidget(_app(_palco(_persone(4, parlano: {0, 1, 2}, perse: {2}))));
      expect(_anelli(tester).map((a) => a.voci), [2, 2]);
    });
  });

  group('stati', () {
    testWidgets('congelato: tutte persa, stessa disposizione', (tester) async {
      await tester.pumpWidget(_app(_palco(_persone(5, parlano: {1}))));
      final prima = _centri(tester);
      final diametro = _diametro(tester);
      await tester.pumpWidget(_app(_palco(
        _persone(5, parlano: {1}),
        stato: const BaStatoPalco.congelato(),
      )));
      // L'anello di chi parlava esce in 140 ms (canale veloce).
      await tester.pump();
      await tester.pump(BaMovimentoTokens.voceScomparsa + const Duration(milliseconds: 1));
      expect(find.byType(ColorFiltered), findsNWidgets(5));
      expect(find.byType(ScaleTransition), findsNothing, reason: 'nessun anello disegnato');
      expect(_centri(tester), prima);
      expect(_diametro(tester), diametro);
      for (final p in tester.widgetList<BaPresenza>(_presenze())) {
        expect(p.persa, isTrue);
      }
    });

    testWidgets('scheletro: conteggio presenze senza iniziali, con la disposizione di conteggio',
        (tester) async {
      await tester.pumpWidget(_app(_palco(
        const [],
        stato: const BaStatoPalco.scheletro(4),
      )));
      expect(_presenze(), findsNWidgets(4));
      for (final p in tester.widgetList<BaPresenza>(_presenze())) {
        expect(p.scheletro, isTrue);
      }
      expect(find.byType(Text), findsNothing, reason: 'nessuna iniziale, nessun invito');
      final attesi = _attesi(4, _scatola, _telefono);
      final centri = _centri(tester);
      for (var i = 0; i < 4; i++) {
        expect(centri[i].dx, closeTo(attesi[i].dx, 1e-6));
        expect(centri[i].dy, closeTo(attesi[i].dy, 1e-6));
      }
      expect(_diametro(tester), BaPresenzaTokens.diametro(4, 360));
    });

    testWidgets('scheletro: le persone si ignorano', (tester) async {
      await tester.pumpWidget(_app(_palco(_persone(8), stato: const BaStatoPalco.scheletro(2))));
      expect(_presenze(), findsNWidgets(2));
    });
  });

  group('testo di sistema', () {
    /// Una stanza di prova: intestazione e riga sotto crescono col testo, il
    /// palco prende quello che avanza.
    Widget stanza(double testo) => _app(
          SizedBox(
            width: 320,
            height: 345,
            child: Column(
              children: [
                Text('Intestazione', style: BaTestoTokens.stanza),
                Expanded(
                  child: BaPalco(
                    persone: _persone(8),
                    larghezzaSchermo: 360,
                    semanticsLabel: 'Palco di prova',
                  ),
                ),
                Text('Riga di stato', style: BaTestoTokens.minore),
              ],
            ),
          ),
          testo: testo,
        );

    testWidgets('a 2,0 il diametro scende, nessuna presenza sparisce, le iniziali non crescono',
        (tester) async {
      await tester.pumpWidget(stanza(1));
      final d1 = _diametro(tester);
      final iniziali1 = tester.widget<Text>(find.text('P0')).style!.fontSize!;
      expect(_presenze(), findsNWidgets(8));

      await _cattura([], () async {
        await tester.pumpWidget(stanza(2));
        final d2 = _diametro(tester);
        final testo2 = tester.widget<Text>(find.text('P0'));
        expect(_presenze(), findsNWidgets(8));
        expect(d2, lessThan(d1));
        expect(testo2.style!.fontSize, BaPresenzaTokens.iniziali(d2));
        expect(testo2.style!.fontSize!, lessThanOrEqualTo(iniziali1));
        expect(testo2.textScaler, TextScaler.noScaling);
      });
    });
  });

  group('accessibilità', () {
    /// Le etichette «Persona n» nell'ordine di traversal dello screen reader.
    List<String> lettura(WidgetTester tester) {
      final fuori = <String>[];
      void visita(SemanticsNode nodo) {
        if (nodo.label.startsWith('Persona')) fuori.add(nodo.label);
        for (final f in nodo.debugListChildrenInOrder(DebugSemanticsDumpOrder.traversalOrder)) {
          visita(f);
        }
      }

      visita(tester.getSemantics(find.byType(BaPalco)));
      return fuori;
    }

    testWidgets('ordine di lettura uguale all\'ordine dei centri', (tester) async {
      final semantica = tester.ensureSemantics();
      for (final n in [2, 3, 5, 7, 8]) {
        await tester.pumpWidget(_app(_palco(_persone(n))));
        await tester.pumpAndSettle(); // l'assestamento (055c)
        final centri = _centri(tester);
        // L'ordine della lista è anche l'ordine dei centri (dall'alto in
        // basso, da sinistra a destra)...
        final ordinati = [...centri]..sort((a, b) {
            final y = a.dy.compareTo(b.dy);
            return y != 0 ? y : a.dx.compareTo(b.dx);
          });
        for (var i = 0; i < n; i++) {
          expect(centri[i].dx, closeTo(ordinati[i].dx, 1e-6), reason: 'n = $n');
          expect(centri[i].dy, closeTo(ordinati[i].dy, 1e-6), reason: 'n = $n');
        }
        // ...e lo screen reader legge le persone in quell'ordine.
        expect(lettura(tester), [for (var i = 0; i < n; i++) 'Persona $i'], reason: 'n = $n');
      }
      semantica.dispose();
    });

    testWidgets('il palco ha la sua etichetta; chi parla porta «sta parlando»', (tester) async {
      final semantica = tester.ensureSemantics();
      await tester.pumpWidget(_app(_palco(_persone(3, parlano: {1}))));
      expect(find.bySemanticsLabel('Palco di prova'), findsOneWidget);
      expect(find.bySemanticsLabel('Persona 1, sta parlando'), findsOneWidget);
      expect(find.bySemanticsLabel('Persona 0'), findsOneWidget);
      semantica.dispose();
    });

    testWidgets('lo scheletro è fuori dalla semantica', (tester) async {
      final semantica = tester.ensureSemantics();
      await tester.pumpWidget(_app(_palco(const [], stato: const BaStatoPalco.scheletro(3))));
      expect(lettura(tester), isEmpty);
      for (final p in tester.widgetList<BaPresenza>(_presenze())) {
        expect(p.onTap, isNull);
      }
      semantica.dispose();
    });

    testWidgets('nessun annuncio all\'ingresso o all\'uscita di una persona', (tester) async {
      final semantica = tester.ensureSemantics();
      final annunci = <Object?>[];
      tester.binding.defaultBinaryMessenger.setMockDecodedMessageHandler<dynamic>(
        SystemChannels.accessibility,
        (messaggio) async {
          annunci.add(messaggio);
        },
      );
      addTearDown(() => tester.binding.defaultBinaryMessenger
          .setMockDecodedMessageHandler<dynamic>(SystemChannels.accessibility, null));

      await tester.pumpWidget(_app(_palco(_persone(2))));
      await tester.pumpWidget(_app(_palco(_persone(3))));
      await tester.pumpWidget(_app(_palco(_persone(2))));
      await tester.pump(const Duration(seconds: 1));
      expect(annunci, isEmpty);

      // E nessun nodo è una regione «live», che annuncerebbe i cambiamenti.
      var live = 0;
      void visita(SemanticsNode nodo) {
        if (nodo.getSemanticsData().flagsCollection.isLiveRegion) live++;
        nodo.visitChildren((f) {
          visita(f);
          return true;
        });
      }

      visita(tester.getSemantics(find.byType(BaPalco)));
      expect(live, 0);
      semantica.dispose();
    });
  });

  group('errori e avvisi', () {
    testWidgets('oltre 8 persone è un errore', (tester) async {
      await tester.pumpWidget(_app(_palco(_persone(9))));
      expect(tester.takeException(), isArgumentError);
    });

    testWidgets('lo stesso id su due persone è un errore in debug', (tester) async {
      final doppie = [..._persone(2), _persone(2).first];
      await tester.pumpWidget(_app(_palco(doppie)));
      final errore = tester.takeException();
      expect(errore, isA<FlutterError>());
      expect(errore.toString(), contains('p0'));
    });

    testWidgets('sfora: avviso in debug una volta sola, nessuna presenza tolta', (tester) async {
      final messaggi = <String?>[];
      await _cattura(messaggi, () async {
        const piccola = Size(60, 60);
        await tester.pumpWidget(_app(_palco(_persone(8), scatola: piccola)));
        expect(_presenze(), findsNWidgets(8));
        expect(messaggi.where((m) => m!.contains('BaPalco')), hasLength(1));
        await tester.pumpWidget(_app(_palco(_persone(8), scatola: piccola)));
        expect(messaggi.where((m) => m!.contains('BaPalco')), hasLength(1), reason: 'non si ripete');

        messaggi.clear();
        await tester.pumpWidget(_app(_palco(_persone(8))));
        expect(messaggi, isEmpty);
      });
    });

    testWidgets('una scatola senza altezza limitata è un errore in debug', (tester) async {
      await tester.pumpWidget(_app(SingleChildScrollView(
        child: BaPalco(
          persone: _persone(1),
          larghezzaSchermo: 360,
          semanticsLabel: 'Palco',
        ),
      )));
      expect(tester.takeException(), isAssertionError);
    });
  });

  group('stati con glifo', () {
    BaPersonaPalco con(
      int i, {
      bool parla = false,
      bool mutata = false,
      bool bloccata = false,
      bool microfonoSpento = false,
      bool haLaParola = false,
      bool io = false,
    }) =>
        BaPersonaPalco(
          id: 'p$i',
          indiceTinta: i,
          indiceSagoma: i % 5,
          iniziali: 'P$i',
          semanticsLabel: 'Persona $i',
          parla: parla,
          ampiezza: 1,
          mutata: mutata,
          bloccata: bloccata,
          microfonoSpento: microfonoSpento,
          haLaParola: haLaParola,
          io: io,
          onTap: () {},
        );

    testWidgets('i campi nuovi arrivano alle presenze', (tester) async {
      await tester.pumpWidget(_app(_palco([
        con(0, mutata: true),
        con(1, bloccata: true),
        con(2, microfonoSpento: true, io: true),
        con(3, haLaParola: true),
        con(4),
      ])));
      final p = tester.widgetList<BaPresenza>(_presenze()).toList();
      expect(p.map((e) => e.mutata), [true, false, false, false, false]);
      expect(p.map((e) => e.bloccata), [false, true, false, false, false]);
      expect(p.map((e) => e.microfonoSpento), [false, false, true, false, false]);
      expect(p.map((e) => e.io), [false, false, true, false, false]);
      expect(p.map((e) => e.haLaParola), [false, false, false, true, false]);
    });

    testWidgets('il limiter non conta le voci mutate né bloccate', (tester) async {
      await tester.pumpWidget(_app(_palco([
        con(0, parla: true),
        con(1, parla: true, mutata: true),
        con(2, parla: true, bloccata: true),
        con(3),
      ])));
      expect(_anelli(tester).map((a) => a.voci), [1], reason: 'solo la prima ha un anello');
      for (final p in tester.widgetList<BaPresenza>(_presenze())) {
        expect(p.voci, 1);
      }
      // Due voci con l'anello e una mutata che parla: voci 2, non 3.
      await tester.pumpWidget(_app(_palco([
        con(0, parla: true),
        con(1, parla: true),
        con(2, parla: true, mutata: true),
      ])));
      expect(_anelli(tester).map((a) => a.voci), [2, 2]);
    });

    testWidgets('l\'ordine di lettura non cambia con gli stati nuovi', (tester) async {
      final semantica = tester.ensureSemantics();
      await tester.pumpWidget(_app(_palco([
        con(0, mutata: true),
        con(1, bloccata: true),
        con(2, microfonoSpento: true),
        con(3, haLaParola: true),
        con(4, parla: true),
      ])));
      final fuori = <String>[];
      void visita(SemanticsNode nodo) {
        if (nodo.label.startsWith('Persona')) fuori.add(nodo.label);
        for (final f in nodo.debugListChildrenInOrder(DebugSemanticsDumpOrder.traversalOrder)) {
          visita(f);
        }
      }

      visita(tester.getSemantics(find.byType(BaPalco)));
      expect(fuori, [for (var i = 0; i < 5; i++) 'Persona $i']);
      semantica.dispose();
    });

    testWidgets('dischi e tacche stanno dentro la scatola che il palco riserva', (tester) async {
      await tester.pumpWidget(_app(_palco([
        for (var i = 0; i < 8; i++) con(i, haLaParola: true, microfonoSpento: true),
      ])));
      final palco = tester.getRect(find.byType(BaPalco));
      expect(find.byType(BaTaccaParola), findsNWidgets(8));
      // I widget const sono la stessa istanza: si cerca per posizione.
      for (final r in [
        for (var i = 0; i < 8; i++) tester.getRect(find.byType(BaTaccaParola).at(i)),
        for (var i = 0; i < 8; i++) tester.getRect(find.byType(BaDiscoGlifo).at(i)),
      ]) {
        expect(palco.contains(r.topLeft) && palco.contains(r.bottomRight), isTrue, reason: '$r fuori da $palco');
      }
    });
  });

  group('dietro un foglio (021b)', () {
    Widget palco(List<BaPersonaPalco> persone, {required bool dietro, bool riduci = false}) => Directionality(
          textDirection: TextDirection.ltr,
          child: MediaQuery(
            data: MediaQueryData(size: _telefono, disableAnimations: riduci),
            child: Align(
              alignment: Alignment.topLeft,
              child: SizedBox.fromSize(
                size: _scatola,
                child: BaPalco(
                  persone: persone,
                  larghezzaSchermo: _telefono.width,
                  semanticsLabel: 'Palco di prova',
                  dietro: dietro,
                ),
              ),
            ),
          ),
        );

    Finder gruppoOpacita() => find.descendant(
          of: find.byType(BaPalco),
          matching: find.byWidgetPredicate((w) => w is Opacity && w.opacity != 0.0 && w.child is ImageFiltered),
        );
    Finder gruppoSfocatura() => find.descendant(of: find.byType(BaPalco), matching: find.byType(ImageFiltered));

    testWidgets('con dietro: tutte le presenze insieme a 0,22 e sfocate di 1,5, in un solo gruppo', (tester) async {
      await tester.pumpWidget(palco(_persone(5, parlano: {0}), dietro: true));
      expect(gruppoOpacita(), findsOneWidget);
      expect(tester.widget<Opacity>(gruppoOpacita()).opacity, BaPresenzaTokens.dietroOpacita);
      expect(BaPresenzaTokens.dietroOpacita, 0.22);
      final filtro = tester.widget<ImageFiltered>(gruppoSfocatura());
      expect(filtro.enabled, isTrue);
      expect(
        filtro.imageFilter,
        ImageFilter.blur(sigmaX: BaPresenzaTokens.dietroSfocatura, sigmaY: BaPresenzaTokens.dietroSfocatura),
      );
      expect(BaPresenzaTokens.dietroSfocatura, 1.5);
      // Tutte e cinque dentro lo stesso gruppo, non una per una.
      expect(find.descendant(of: gruppoSfocatura(), matching: _presenze()), findsNWidgets(5));
      expect(find.descendant(of: gruppoOpacita(), matching: gruppoSfocatura()), findsOneWidget,
          reason: 'sfocatura dentro, opacità fuori: prima il filtro, poi l\'opacità');
    });

    testWidgets('senza dietro: opacità 1 e filtro spento (nessun livello)', (tester) async {
      await tester.pumpWidget(palco(_persone(5), dietro: false));
      expect(tester.widget<Opacity>(gruppoOpacita()).opacity, 1);
      expect(tester.widget<ImageFiltered>(gruppoSfocatura()).enabled, isFalse);
    });

    testWidgets('la disposizione non cambia: stesse posizioni e stesso diametro', (tester) async {
      await tester.pumpWidget(palco(_persone(8, parlano: {1}), dietro: false));
      final prima = [for (var i = 0; i < 8; i++) tester.getRect(_presenze().at(i))];
      await tester.pumpWidget(palco(_persone(8, parlano: {1}), dietro: true));
      final dopo = [for (var i = 0; i < 8; i++) tester.getRect(_presenze().at(i))];
      expect(dopo, prima);
    });

    testWidgets('l\'albero resta lo stesso: lo stato delle presenze sopravvive al cambio', (tester) async {
      await tester.pumpWidget(palco(_persone(3, parlano: {0}), dietro: false));
      await tester.pump(const Duration(milliseconds: 300)); // l'anello è a metà
      final anello = tester.state(find.byType(BaAnello).first);
      final palcoState = tester.state(find.byType(BaPalco));
      final scala = tester.widget<Transform>(
        find.descendant(of: find.byType(BaAnello).first, matching: find.byType(Transform)).first,
      ).transform.storage.toList();

      await tester.pumpWidget(palco(_persone(3, parlano: {0}), dietro: true));
      expect(identical(tester.state(find.byType(BaAnello).first), anello), isTrue, reason: 'stesso State');
      expect(identical(tester.state(find.byType(BaPalco)), palcoState), isTrue);
      final dopo = tester.widget<Transform>(
        find.descendant(of: find.byType(BaAnello).first, matching: find.byType(Transform)).first,
      ).transform.storage.toList();
      expect(dopo, scala, reason: 'l\'anello non riparte: è dov\'era');

      await tester.pumpWidget(palco(_persone(3, parlano: {0}), dietro: false));
      expect(identical(tester.state(find.byType(BaAnello).first), anello), isTrue);
    });

    for (final riduci in [false, true]) {
      testWidgets('è immediato, anche senza «riduci movimento» (riduci: $riduci)', (tester) async {
        await tester.pumpWidget(palco(_persone(4), dietro: false, riduci: riduci));
        await tester.pumpWidget(palco(_persone(4), dietro: true, riduci: riduci));
        // Un solo frame, nessuna durata passata: già a 0,22, e niente anima.
        expect(tester.widget<Opacity>(gruppoOpacita()).opacity, 0.22);
        expect(tester.hasRunningAnimations, isFalse);
        await tester.pumpWidget(palco(_persone(4), dietro: false, riduci: riduci));
        expect(tester.widget<Opacity>(gruppoOpacita()).opacity, 1);
        expect(tester.hasRunningAnimations, isFalse);
      });
    }

    testWidgets('anche il palco vuoto (l\'invito) va dietro, e le etichette restano', (tester) async {
      final semantica = tester.ensureSemantics();
      await tester.pumpWidget(palco(_persone(2), dietro: true));
      expect(find.bySemanticsLabel('Persona 0'), findsOneWidget);
      expect(find.bySemanticsLabel('Persona 1'), findsOneWidget);
      await tester.pumpWidget(palco(const [], dietro: true));
      expect(tester.takeException(), isNull);
      semantica.dispose();
    });
  });
}
