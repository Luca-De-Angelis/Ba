import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ba/design_system/barra_azioni.dart';
import 'package:ba/design_system/barra_navigazione.dart';
import 'package:ba/design_system/icone.dart';
import 'package:ba/design_system/logo.dart';
import 'package:ba/design_system/scheda_den.dart';
import 'package:ba/design_system/splash.dart';
import 'package:ba/design_system/pillola.dart';
import 'package:ba/design_system/tokens.dart';
import 'package:ba/design_system/touchable.dart';

Widget _app(Widget barra, {double testo = 1.0, double larghezza = 360}) => Directionality(
      textDirection: TextDirection.ltr,
      child: MediaQuery(
        data: MediaQueryData(size: Size(larghezza, 800), textScaler: TextScaler.linear(testo)),
        child: Align(
          alignment: Alignment.bottomCenter,
          child: SizedBox(width: larghezza, child: barra),
        ),
      ),
    );

/// `n` azioni: la prima è la primaria, la seconda e la terza sono fisse.
List<BaAzioneBarra> _azioni(int n, {VoidCallback? onTap}) => [
      for (var i = 0; i < n; i++)
        BaAzioneBarra(
          ruolo: i == 0 ? BaRuoloAzione.primaria : BaRuoloAzione.secondaria,
          testo: 'Azione ${i + 1}',
          semanticsLabel: 'azione ${i + 1}',
          fissa: i < 3,
          onTap: onTap ?? () {},
        ),
    ];

Widget _barra(int n, {VoidCallback? onAltro, VoidCallback? onTap}) => BaBarraAzioni(
      azioni: _azioni(n, onTap: onTap),
      onAltro: onAltro,
      semanticsLabelAltro: 'Altro',
    );

/// La maschera (l'alfa di ogni pixel) di un'icona disegnata a [lato], sempre dello stesso colore: confronta le forme, non i colori.
Future<List<int>> _maschera(WidgetTester tester, BaTipoIcona tipo, double lato) async {
  final chiave = GlobalKey();
  await tester.pumpWidget(Directionality(
    textDirection: TextDirection.ltr,
    child: Align(
      alignment: Alignment.topLeft,
      child: RepaintBoundary(key: chiave, child: BaIcona(tipo: tipo, lato: lato, colore: const Color(0xFFFFFFFF))),
    ),
  ));
  return (await tester.runAsync(() async {
    final r = chiave.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    final img = await r.toImage();
    final dati = (await img.toByteData())!;
    return [for (var i = 3; i < dati.lengthInBytes; i += 4) dati.getUint8(i)];
  }))!;
}

int _diversi(List<int> a, List<int> b) {
  var n = 0;
  for (var i = 0; i < a.length; i++) {
    if ((a[i] - b[i]).abs() > 64) n++;
  }
  return n;
}

void main() {
  group('i tre posti e «Altro»', () {
    for (final n in [1, 2, 3]) {
      testWidgets('con $n azioni non c\'è «Altro»', (tester) async {
        await tester.pumpWidget(_app(_barra(n)));
        expect(find.byKey(BaBarraAzioni.chiaveAltro), findsNothing);
        expect(find.byType(BaPillola), findsNWidgets(n));
        expect(BaBarraAzioniTokens.inAltro(n), 0);
      });
    }

    for (final (n, inAltro) in [(4, 1), (5, 2), (6, 3)]) {
      testWidgets('con $n azioni compare «Altro», 48 × 48, e ne restano $inAltro dentro', (tester) async {
        await tester.pumpWidget(_app(_barra(n)));
        expect(find.byType(BaPillola), findsNWidgets(3));
        expect(
          tester.getSize(find.byKey(BaBarraAzioni.chiaveAltro)),
          const Size(BaBarraAzioniTokens.altroLato, BaBarraAzioniTokens.altroLato),
        );
        expect(BaBarraAzioniTokens.altroLato, 48);
        expect(BaBarraAzioniTokens.inAltro(n), inAltro);
        expect(find.text('Azione 4'), findsNothing); // nel foglio, non qui
      });
    }

    testWidgets('«Altro» chiama onAltro', (tester) async {
      var chiamate = 0;
      await tester.pumpWidget(_app(_barra(4, onAltro: () => chiamate++)));
      await tester.tap(find.byKey(BaBarraAzioni.chiaveAltro));
      expect(chiamate, 1);
    });

    testWidgets('«Altro» sta a destra delle due secondarie, sulla loro riga', (tester) async {
      await tester.pumpWidget(_app(_barra(4)));
      final altro = tester.getRect(find.byKey(BaBarraAzioni.chiaveAltro));
      final seconda = tester.getRect(find.text('Azione 3'));
      expect(altro.left, greaterThan(seconda.right));
      expect(altro.center.dy, closeTo(seconda.center.dy, 1));
    });
  });

  group('disposizione e ordine', () {
    testWidgets('la primaria sopra a tutta larghezza, le secondarie sotto nell\'ordine passato',
        (tester) async {
      await tester.pumpWidget(_app(_barra(3)));
      final primaria = tester.getRect(find.byType(BaPillola).at(0));
      final s1 = tester.getRect(find.byType(BaPillola).at(1));
      final s2 = tester.getRect(find.byType(BaPillola).at(2));
      expect(primaria.width, 360);
      expect(primaria.height, greaterThanOrEqualTo(BaControlloTokens.primario));
      expect(s1.top, greaterThan(primaria.bottom));
      expect(s1.top, s2.top);
      expect(s1.left, lessThan(s2.left));
      expect(find.text('Azione 2'), findsOneWidget);
      expect(tester.getRect(find.text('Azione 2')).left, lessThan(tester.getRect(find.text('Azione 3')).left));
    });

    testWidgets('la primaria non in testa alla lista sta comunque sopra', (tester) async {
      await tester.pumpWidget(_app(BaBarraAzioni(
        azioni: const [
          BaAzioneBarra(ruolo: BaRuoloAzione.secondaria, testo: 'Esci', semanticsLabel: 'e', fissa: true),
          BaAzioneBarra(ruolo: BaRuoloAzione.primaria, testo: 'Parla', semanticsLabel: 'p'),
          BaAzioneBarra(ruolo: BaRuoloAzione.secondaria, testo: 'Altra', semanticsLabel: 'a'),
        ],
      )));
      expect(tester.getRect(find.text('Parla')).top, lessThan(tester.getRect(find.text('Esci')).top));
    });

    testWidgets('con due azioni la secondaria è una, centrata', (tester) async {
      await tester.pumpWidget(_app(_barra(2)));
      final p = tester.getRect(find.byType(BaPillola).at(0));
      final s = tester.getRect(find.byType(BaPillola).at(1));
      expect(s.center.dx, closeTo(p.center.dx, 0.01));
      expect(s.width, closeTo((360 - BaControlloTokens.gapCoppia) / 2, 0.01));
    });

    testWidgets('variante di default: primaria attiva, secondarie spente; la chiara la sceglie chi chiama',
        (tester) async {
      await tester.pumpWidget(_app(_barra(3)));
      final v = tester.widgetList<BaPillola>(find.byType(BaPillola)).map((p) => p.variante).toList();
      expect(v, [BaVariantePillola.attiva, BaVariantePillola.spenta, BaVariantePillola.spenta]);

      await tester.pumpWidget(_app(BaBarraAzioni(
        azioni: const [
          BaAzioneBarra(
            ruolo: BaRuoloAzione.primaria,
            testo: 'Sali sul palco',
            semanticsLabel: 's',
            variante: BaVariantePillola.chiara,
          ),
          BaAzioneBarra(ruolo: BaRuoloAzione.secondaria, testo: 'Esci', semanticsLabel: 'e', fissa: true),
        ],
      )));
      expect(tester.widget<BaPillola>(find.byType(BaPillola).first).variante, BaVariantePillola.chiara);
    });
  });

  group('assert in debug', () {
    test('la primaria fuori dalle prime tre', () {
      expect(
        () => BaBarraAzioni(azioni: [
          for (var i = 0; i < 4; i++)
            BaAzioneBarra(
              ruolo: i == 3 ? BaRuoloAzione.primaria : BaRuoloAzione.secondaria,
              testo: 't$i',
              semanticsLabel: 's$i',
            ),
        ]),
        throwsAssertionError,
      );
    });

    test('un\'azione fissa che finirebbe in «Altro»', () {
      final azioni = _azioni(4).toList()
        ..[3] = const BaAzioneBarra(
          ruolo: BaRuoloAzione.secondaria,
          testo: 'Esci',
          semanticsLabel: 'e',
          fissa: true,
        );
      expect(() => BaBarraAzioni(azioni: azioni), throwsAssertionError);
    });

    test('nessuna primaria, o due', () {
      expect(() => BaBarraAzioni(azioni: const []), throwsAssertionError);
      expect(
        () => BaBarraAzioni(azioni: const [
          BaAzioneBarra(ruolo: BaRuoloAzione.primaria, testo: 'a', semanticsLabel: 'a'),
          BaAzioneBarra(ruolo: BaRuoloAzione.primaria, testo: 'b', semanticsLabel: 'b'),
        ]),
        throwsAssertionError,
      );
    });

    test('più di una pillola chiara', () {
      expect(
        () => BaBarraAzioni(azioni: const [
          BaAzioneBarra(
            ruolo: BaRuoloAzione.primaria,
            testo: 'a',
            semanticsLabel: 'a',
            variante: BaVariantePillola.chiara,
          ),
          BaAzioneBarra(
            ruolo: BaRuoloAzione.secondaria,
            testo: 'b',
            semanticsLabel: 'b',
            variante: BaVariantePillola.chiara,
          ),
        ]),
        throwsAssertionError,
      );
    });

    test('una chiara sola va bene', () {
      expect(
        () => BaBarraAzioni(azioni: const [
          BaAzioneBarra(
            ruolo: BaRuoloAzione.primaria,
            testo: 'a',
            semanticsLabel: 'a',
            variante: BaVariantePillola.chiara,
          ),
        ]),
        returnsNormally,
      );
    });
  });

  group('testo grande', () {
    for (final n in [3, 6]) {
      testWidgets('a testo 2,0 con $n azioni nessuna azione si perde, nessun overflow', (tester) async {
        await tester.pumpWidget(_app(_barra(n), testo: 2.0));
        expect(tester.takeException(), isNull);
        expect(find.byType(BaPillola), findsNWidgets(3));
        expect(find.text('Azione 1'), findsOneWidget);
        expect(find.text('Azione 2'), findsOneWidget);
        expect(find.text('Azione 3'), findsOneWidget);
        expect(find.byKey(BaBarraAzioni.chiaveAltro), n > 3 ? findsOneWidget : findsNothing);
      });
    }

    testWidgets('la barra resta ancorata in basso e cresce solo verso l\'alto', (tester) async {
      await tester.pumpWidget(_app(_barra(4), testo: 1.0));
      final basso1 = tester.getRect(find.byType(BaBarraAzioni)).bottom;
      final alto1 = tester.getRect(find.byType(BaBarraAzioni)).top;
      await tester.pumpWidget(_app(_barra(4), testo: 2.0));
      final r = tester.getRect(find.byType(BaBarraAzioni));
      expect(r.bottom, basso1);
      expect(r.top, lessThanOrEqualTo(alto1));
    });
  });

  group('stessa altezza e ripiego in colonna (020b)', () {
    List<BaAzioneBarra> conTesti(List<String> testi) => [
          for (var i = 0; i < testi.length; i++)
            BaAzioneBarra(
              ruolo: i == 0 ? BaRuoloAzione.primaria : BaRuoloAzione.secondaria,
              testo: testi[i],
              semanticsLabel: testi[i],
              fissa: i < 3,
              onTap: () {},
            ),
        ];
    Widget barra(List<String> testi) => BaBarraAzioni(
          azioni: conTesti(testi),
          onAltro: () {},
          semanticsLabelAltro: 'Altro',
        );

    /// Quante righe occupa un testo di una pillola e quante ne avrebbe se nessuna
    /// parola si spezzasse: se sono uguali, nessuna parola è spezzata.
    int righe(WidgetTester tester, String testo) {
      final p = tester.renderObject<RenderParagraph>(find.text(testo));
      final una = TextPainter(
        text: TextSpan(text: 'x', style: p.text.style),
        textDirection: TextDirection.ltr,
        textScaler: p.textScaler,
      )..layout();
      return (p.size.height / una.height).round();
    }

    // Task 036: prima, se la lunga non entrava in riga andava a capo dentro la sua pillola (stessa riga,
    // riga più alta); ora la regola è riga → colonna: appena una secondaria non sta intera su una riga,
    // tutte in colonna a tutta larghezza. Nei test il font è Ahem (lettere larghe quanto la taglia).
    testWidgets('etichette di lunghezza diversa che non stanno insieme in riga: in colonna, ognuna su una riga, stessa altezza', (tester) async {
      await tester.pumpWidget(_app(barra(['Microfono', 'Esci', 'Scendi dal palco ora'])));
      final a = tester.getRect(find.byType(BaPillola).at(1));
      final b = tester.getRect(find.byType(BaPillola).at(2));
      expect(b.top, greaterThanOrEqualTo(a.bottom), reason: 'una sotto l\'altra: la lunga non sta in riga con «Esci»');
      expect(a.height, b.height);
      expect(b.width, a.width, reason: 'a tutta larghezza, uguali');
    });

    // Task 036: come sopra; «Altro» sta sulla riga dell'ultima secondaria, in colonna (prima, in riga,
    // era sulla riga delle due).
    testWidgets('con «Altro»: in colonna, «Altro» 48 × 48 e centrato sulla riga dell\'ultima', (tester) async {
      await tester.pumpWidget(_app(barra(['Microfono', 'Esci', 'Scendi dal palco ora', 'Invita'])));
      final a = tester.getRect(find.byType(BaPillola).at(1));
      final b = tester.getRect(find.byType(BaPillola).at(2));
      final altro = tester.getRect(find.byKey(BaBarraAzioni.chiaveAltro));
      expect(a.height, BaControlloTokens.coppia, reason: 'in colonna ogni pillola ha la sua altezza: «Esci» 48');
      expect(b.height, greaterThanOrEqualTo(BaControlloTokens.coppia), reason: 'la lunga, accanto ad «Altro», può andare a capo (Ahem) e crescere');
      expect(altro.size, const Size(48, 48));
      expect(altro.center.dy, closeTo(b.center.dy, 0.01));
    });

    testWidgets('testo 1,0: «Scendi dal palco» e «Esci» restano affiancate', (tester) async {
      await tester.pumpWidget(_app(barra(['Microfono', 'Scendi dal palco', 'Esci'])));
      final a = tester.getRect(find.byType(BaPillola).at(1));
      final b = tester.getRect(find.byType(BaPillola).at(2));
      expect(a.top, b.top);
      expect(a.left, lessThan(b.left));
    });

    testWidgets('testo 2,0: le secondarie vanno in colonna, a tutta larghezza, senza parole spezzate',
        (tester) async {
      await tester.pumpWidget(_app(barra(['Microfono', 'Scendi dal palco', 'Esci']), testo: 2.0));
      expect(tester.takeException(), isNull);
      final a = tester.getRect(find.byType(BaPillola).at(1));
      final b = tester.getRect(find.byType(BaPillola).at(2));
      expect(b.top, greaterThanOrEqualTo(a.bottom), reason: 'una sotto l\'altra');
      expect(a.width, 360);
      expect(b.width, 360);
      expect(righe(tester, 'Scendi dal palco'), 2, reason: 'a capo fra le parole: «Scendi» e «dal palco»');
      expect(righe(tester, 'Esci'), 1);
      expect(find.byType(BaPillola), findsNWidgets(3));
    });

    testWidgets('testo 2,0 con «Altro»: in colonna, «Altro» a destra in fondo sulla riga dell\'ultima, 48 × 48',
        (tester) async {
      await tester.pumpWidget(_app(barra(['Microfono', 'Scendi dal palco', 'Esci', 'Invita']), testo: 2.0));
      expect(tester.takeException(), isNull);
      final a = tester.getRect(find.byType(BaPillola).at(1));
      final b = tester.getRect(find.byType(BaPillola).at(2));
      final altro = tester.getRect(find.byKey(BaBarraAzioni.chiaveAltro));
      expect(b.top, greaterThanOrEqualTo(a.bottom));
      expect(a.width, 360);
      expect(altro.size, const Size(48, 48));
      expect(altro.left, greaterThanOrEqualTo(b.right));
      expect(altro.right, a.right);
      expect(altro.center.dy, closeTo(b.center.dy, 0.01));
      expect(righe(tester, 'Scendi dal palco'), 2);
      expect(find.byType(BaPillola), findsNWidgets(3));
    });

    // Task 036: con Ahem «Scendi dal palco» + «Esci» + «Altro» non stanno in una riga di 360 dp (col font
    // vero sì: vedi `moduli/misure_font_vero.dart`); qui etichette brevi, che in riga stanno anche in Ahem.
    testWidgets('con il testo normale la disposizione non cambia: «Altro» 48 × 48 e tre pillole',
        (tester) async {
      await tester.pumpWidget(_app(barra(['Microfono', 'Scendi', 'Esci', 'Invita'])));
      expect(find.byType(BaPillola), findsNWidgets(3));
      expect(tester.getSize(find.byKey(BaBarraAzioni.chiaveAltro)), const Size(48, 48));
      final a = tester.getRect(find.byType(BaPillola).at(1));
      final b = tester.getRect(find.byType(BaPillola).at(2));
      expect(a.top, b.top);
    });
  });

  group('«Altro» con i token di BaBarraAzioniTokens (021b)', () {
    Finder punti() => find.descendant(
          of: find.byKey(BaBarraAzioni.chiaveAltro),
          matching: find.byWidgetPredicate((w) =>
              w is DecoratedBox &&
              w.decoration is BoxDecoration &&
              (w.decoration as BoxDecoration).color == BaColorTokens.testoPrimo),
        );

    testWidgets('tre punti da altroPuntoLato, a distanza altroPuntoGap', (tester) async {
      await tester.pumpWidget(_app(_barra(4)));
      expect(punti(), findsNWidgets(3));
      expect(BaBarraAzioniTokens.altroPuntoLato, 4);
      expect(BaBarraAzioniTokens.altroPuntoGap, 3);
      final r = [for (var i = 0; i < 3; i++) tester.getRect(punti().at(i))];
      for (final p in r) {
        expect(p.size, const Size.square(BaBarraAzioniTokens.altroPuntoLato));
      }
      expect(r[1].left - r[0].right, BaBarraAzioniTokens.altroPuntoGap);
      expect(r[2].left - r[1].right, BaBarraAzioniTokens.altroPuntoGap);
      // I tre punti stanno al centro del cerchio.
      final altro = tester.getRect(find.byKey(BaBarraAzioni.chiaveAltro));
      expect((r.first.left + r.last.right) / 2, closeTo(altro.center.dx, 0.01));
    });

    testWidgets('il filetto è altroBordo (a32), non filettoMarcato', (tester) async {
      await tester.pumpWidget(_app(_barra(4)));
      final cerchio = tester.widget<Container>(find.descendant(
        of: find.byKey(BaBarraAzioni.chiaveAltro),
        matching: find.byWidgetPredicate((w) =>
            w is Container && w.decoration is BoxDecoration && w.constraints?.maxWidth == BaBarraAzioniTokens.altroLato),
      ));
      final bordo = (cerchio.decoration! as BoxDecoration).border! as Border;
      expect(bordo.top.color, BaBarraAzioniTokens.altroBordo);
      expect(bordo.top.color, isNot(BaColorTokens.filettoMarcato));
      expect(BaBarraAzioniTokens.altroBordo.a, closeTo(0.32, 0.005));
    });
  });

  group('secondarie a 14 e larghezze dal contenuto (task 032)', () {
    BaBarraAzioni barra(List<String> testi) => BaBarraAzioni(
          azioni: [
            for (var i = 0; i < testi.length; i++)
              BaAzioneBarra(
                ruolo: i == 0 ? BaRuoloAzione.primaria : BaRuoloAzione.secondaria,
                testo: testi[i],
                semanticsLabel: testi[i],
                fissa: i < 3,
                onTap: () {},
              ),
          ],
          onAltro: () {},
          semanticsLabelAltro: 'Altro',
        );

    testWidgets('la primaria resta a 16/500, le secondarie sono a 14', (tester) async {
      await tester.pumpWidget(_app(barra(['Microfono', 'Esci', 'Invita'])));
      expect(tester.widget<Text>(find.text('Microfono')).style!.fontSize, 16);
      expect(tester.widget<Text>(find.text('Microfono')).style!.fontWeight, FontWeight.w500);
      expect(tester.widget<Text>(find.text('Esci')).style!.fontSize, BaTestoTokens.azione.fontSize);
      expect(tester.widget<Text>(find.text('Invita')).style!.fontSize, 14);
    });

    testWidgets('le secondarie hanno la larghezza del testo più l\'avanzo, non tutte uguali; stessa altezza', (tester) async {
      await tester.pumpWidget(_app(barra(['Microfono', 'Esci', 'Invita'])));
      final a = tester.getRect(find.byType(BaPillola).at(1));
      final b = tester.getRect(find.byType(BaPillola).at(2));
      final primaria = tester.getRect(find.byType(BaPillola).at(0));
      expect(a.top, b.top);
      expect(a.height, b.height);
      expect(a.width, isNot(closeTo(b.width, 1)), reason: '«Invita» è più lunga di «Esci»: non sono uguali');
      expect(b.width, greaterThan(a.width));
      expect(a.left, primaria.left);
      expect(b.left - a.right, BaControlloTokens.gapCoppia);
      expect(b.right, closeTo(primaria.right, 0.01), reason: 'l\'avanzo si divide: la riga è piena');
      // L'avanzo è uguale per tutte: la differenza fra le larghezze è quella dei testi.
      final testoA = tester.getSize(find.text('Esci')).width;
      final testoB = tester.getSize(find.text('Invita')).width;
      expect(b.width - a.width, closeTo(testoB - testoA, 0.5));
    });

    testWidgets('con «Altro»: stessa regola, e «Altro» resta 48 × 48 a destra, centrato sulla riga', (tester) async {
      await tester.pumpWidget(_app(barra(['Microfono', 'Esci', 'Invita', 'Più'])));
      final a = tester.getRect(find.byType(BaPillola).at(1));
      final b = tester.getRect(find.byType(BaPillola).at(2));
      final altro = tester.getRect(find.byKey(BaBarraAzioni.chiaveAltro));
      expect(a.height, b.height);
      expect(altro.size, const Size(48, 48));
      expect(altro.right, closeTo(tester.getRect(find.byType(BaPillola).at(0)).right, 0.01));
      expect(altro.center.dy, closeTo(a.center.dy, 0.01));
      expect(b.width, greaterThan(a.width));
    });

    testWidgets('a testo grande non peggiora: le secondarie vanno in colonna come prima, senza overflow', (tester) async {
      await tester.pumpWidget(_app(barra(['Microfono', 'Scendi dal palco', 'Esci', 'Invita']), testo: 2.0));
      expect(tester.takeException(), isNull);
      final a = tester.getRect(find.byType(BaPillola).at(1));
      final b = tester.getRect(find.byType(BaPillola).at(2));
      expect(b.top, greaterThanOrEqualTo(a.bottom), reason: 'una sotto l\'altra: il ripiego a colonna non si tocca');
      expect(a.width, 360);
    });
  });

  group('la barra in basso di Sipario, il logo e le icone (050)', () {
    BaBarraNavigazione barra({int attiva = 0, VoidCallback? cerca}) => BaBarraNavigazione(
          attiva: attiva,
          voci: [
            BaVoceNavigazione(icona: BaTipoIcona.casa, nome: 'Home', onTap: () {}),
            BaVoceNavigazione(icona: BaTipoIcona.lente, nome: 'Cerca, non ancora disponibile', onTap: cerca),
            BaVoceNavigazione(icona: BaTipoIcona.piu, nome: 'Crea un DEN', onTap: () {}, centrale: true),
            BaVoceNavigazione(icona: BaTipoIcona.persone, nome: 'Persone', onTap: () {}),
            BaVoceNavigazione(icona: BaTipoIcona.io, nome: 'Io', onTap: () {}),
          ],
        );

    testWidgets('cinque voci di sole icone, con il nome per lo screen reader e nessun testo', (tester) async {
      final semantica = tester.ensureSemantics();
      await tester.pumpWidget(_app(barra()));
      expect(find.byType(Text), findsNothing, reason: 'la barra non scrive parole');
      expect(find.byType(BaIcona), findsNWidgets(5));
      for (final nome in ['Home', 'Cerca, non ancora disponibile', 'Crea un DEN', 'Persone', 'Io']) {
        expect(find.bySemanticsLabel(nome), findsOneWidget, reason: nome);
      }
      semantica.dispose();
    });

    testWidgets('«Crea un DEN» è il bottone giallo di 56: la sola chiara; la voce attiva ha la pillola 64 × 44', (tester) async {
      await tester.pumpWidget(_app(barra()));
      final dischi = tester.widgetList<Container>(find.byType(Container)).where((c) {
        final d = c.decoration;
        return d is BoxDecoration && d.gradient is LinearGradient && (d.gradient! as LinearGradient).colors == BaColorTokens.azioneChiaraPiena;
      });
      expect(dischi.length, 1, reason: 'una sola chiara');
      expect(dischi.single.constraints!.maxWidth, BaControlloTokens.primario);
      expect((dischi.single.decoration! as BoxDecoration).boxShadow!.single.color, BaColorTokens.azioneChiaraOmbra);
      final pillole = tester.widgetList<AnimatedContainer>(find.byType(AnimatedContainer)).where((c) => c.decoration is BoxDecoration && (c.decoration! as BoxDecoration).gradient != null);
      expect(pillole.length, 1, reason: 'solo la voce attiva ha la pillola');
      expect(tester.getSize(find.byType(AnimatedContainer).first), const Size(64, 44));
    });

    testWidgets('una voce non disponibile non prende il tocco e ha il colore dell\'inattivo', (tester) async {
      var toccato = false;
      await tester.pumpWidget(_app(barra()));
      BaTouchable voce() => tester.widgetList<BaTouchable>(find.byType(BaTouchable)).firstWhere((t) => t.semanticsLabel == 'Cerca, non ancora disponibile');
      expect(voce().onTap, isNull, reason: 'nessun tocco, nessun focus');
      final lente = tester.widgetList<BaIcona>(find.byType(BaIcona)).firstWhere((i) => i.tipo == BaTipoIcona.lente);
      expect(lente.colore, BaColorTokens.testoInattivo);
      await tester.pumpWidget(_app(barra(cerca: () => toccato = true)));
      expect(voce().onTap, isNotNull);
      voce().onTap!();
      expect(toccato, isTrue);
    });

    testWidgets('il logo ha un nome e il lato che gli si dà; le icone non hanno semantica propria', (tester) async {
      final semantica = tester.ensureSemantics();
      await tester.pumpWidget(_app(const Column(children: [
        BaLogo(lato: 48, semanticsLabel: 'BA'),
        BaIcona(tipo: BaTipoIcona.lucchettoAperto, lato: 24, colore: BaColorTokens.testoPrimo),
      ])));
      expect(tester.getSize(find.byType(BaLogo)), const Size(48, 48));
      expect(find.bySemanticsLabel('BA'), findsOneWidget);
      semantica.dispose();
    });

    testWidgets('«in corso»: il punto pulsa; con «riduci animazioni» sta fermo e pieno (050)', (tester) async {
      Widget scheda({required bool ridotta}) => Directionality(
            textDirection: TextDirection.ltr,
            child: MediaQuery(
              data: MediaQueryData(size: const Size(360, 800), disableAnimations: ridotta),
              child: const BaSchedaDen(
                nome: 'Cucina di notte',
                semanticsLabel: 'Cucina di notte',
                tinta: 0,
                tinte: [0],
                sagome: [0],
                inCorso: 'in corso',
                informazioni: [BaInfoScheda(icona: BaTipoIcona.lucchettoAperto, nome: 'Aperto: entra chiunque')],
              ),
            ),
          );
      await tester.pumpWidget(scheda(ridotta: true));
      await tester.pumpAndSettle();
      final fermo = tester.widget<FadeTransition>(find.byType(FadeTransition).first);
      expect(fermo.opacity.value, 1.0, reason: 'fermo e pieno');
      expect(find.text('Aperto'), findsNothing, reason: 'il lucchetto non ha la parola (051c, D-067)');
      expect(tester.widget<BaSchedaDen>(find.byType(BaSchedaDen)).informazioni.single.nome, 'Aperto: entra chiunque', reason: 'ma ha il suo nome accessibile');
      await tester.pumpWidget(scheda(ridotta: false));
      await tester.pump(const Duration(milliseconds: 900));
      expect(tester.widget<FadeTransition>(find.byType(FadeTransition).first).opacity.value, lessThan(1.0), reason: 'a metà del respiro il punto è più tenue');
      await tester.pumpWidget(const SizedBox());
    });
  });

  group('BaSchedaDen: segno senza parola e stessa altezza in una riga (051c, D-067)', () {
    // Come le dispone la home: una Row in IntrinsicHeight dentro lo scroll orizzontale.
    Widget riga(List<Widget> schede) => SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: IntrinsicHeight(
            child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [for (final w in schede) ...[w, const SizedBox(width: BaSpazioTokens.m)]]),
          ),
        );
    const informazioni = [
      BaInfoScheda(icona: BaTipoIcona.lucchettoAperto, nome: 'Aperto: entra chiunque'),
      BaInfoScheda(icona: BaTipoIcona.persone, nome: '8 sul palco', parola: '8'),
    ];

    for (final testo in [1.0, 2.0]) {
      testWidgets('a testo $testo una scheda con otto presenze e «Perché» e una scheda breve hanno la stessa altezza', (tester) async {
        // Con Ahem ogni lettera è larga quanto la taglia: il titolo lungo a 2,0 è alto, serve uno schermo alto.
        tester.view.physicalSize = const Size(360, 3000);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        await tester.pumpWidget(_app(
          riga(const [
            BaSchedaDen(
              nome: 'Cucina di notte per tutti quelli che restano svegli',
              semanticsLabel: 'lunga',
              tinta: 0,
              tinte: [0, 1, 2],
              sagome: [0, 1, 2, 3, 4, 0, 1, 2],
              informazioni: informazioni,
              motivo: 'Perché: tema Cucina',
              larghezza: 280,
            ),
            BaSchedaDen(
              nome: 'Radio',
              semanticsLabel: 'breve',
              tinta: 1,
              tinte: [1],
              sagome: [],
              informazioni: [BaInfoScheda(icona: BaTipoIcona.lucchettoChiuso, nome: 'Su invito')],
              larghezza: 280,
            ),
          ]),
          testo: testo,
        ));
        final schede = find.byType(BaSchedaDen);
        final alta = tester.getSize(schede.at(0)).height;
        final bassa = tester.getSize(schede.at(1)).height;
        expect(bassa, alta, reason: 'la più bassa prende l\'altezza della più alta');
        expect(tester.takeException(), isNull, reason: 'nessun overflow a testo $testo');
        expect(find.text('Perché: tema Cucina'), findsOneWidget, reason: 'il motivo non si taglia');
      });
    }

    for (final testo in [1.0, 2.0]) {
      testWidgets('a testo $testo le icone delle informazioni stanno sulla stessa linea di centro, anche su due righe (051c)', (tester) async {
        tester.view.physicalSize = const Size(360, 3000);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        await tester.pumpWidget(_app(
          const BaSchedaDen(
            nome: 'Fra due turni',
            semanticsLabel: 'Fra due turni',
            tinta: 0,
            tinte: [0],
            sagome: [0, 1],
            larghezza: 200,
            informazioni: [
              BaInfoScheda(icona: BaTipoIcona.lucchettoAperto, nome: 'Aperto: entra chiunque'),
              BaInfoScheda(icona: BaTipoIcona.persone, nome: '2 sul palco', parola: '2'),
              BaInfoScheda(icona: BaTipoIcona.persone, nome: '12 sul palco', parola: '12'),
              BaInfoScheda(icona: BaTipoIcona.lucchettoChiuso, nome: 'Su invito'),
            ],
          ),
          testo: testo,
          larghezza: 200,
        ));
        final icone = find.byType(BaIcona);
        expect(icone, findsNWidgets(4));
        final c = [for (var i = 0; i < 4; i++) tester.getCenter(icone.at(i)).dy];
        expect(c[1], closeTo(c[0], 0.5), reason: 'lucchetto e persone con il numero, stessa linea (testo $testo)');
        if (testo == 2.0) {
          expect(c[2], greaterThan(c[0] + BaSpazioTokens.xl), reason: 'a 2,0 vanno a capo: due righe');
          expect(c[3], closeTo(c[2], 0.5), reason: 'seconda riga: stessa linea');
        } else {
          expect(c[2], closeTo(c[0], 0.5), reason: 'a 1,0 tre icone sulla prima riga, stessa linea');
        }
        expect(tester.takeException(), isNull, reason: 'nessun overflow');
      });
    }

    // A160, D-069: le icone delle informazioni crescono a gradini con il testo (20 · 24 da 1,3 · 28 da 1,8).
    for (final (testo, lato) in [(1.0, 20.0), (1.5, 24.0), (2.0, 28.0)]) {
      testWidgets('a testo $testo le icone delle informazioni (lucchetto, segnaposto, persone, tema) sono $lato dp, sulla stessa linea di centro (053c)', (tester) async {
        tester.view.physicalSize = const Size(360, 3000);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        await tester.pumpWidget(_app(
          const BaSchedaDen(
            nome: 'Cena',
            semanticsLabel: 'Cena',
            tinta: 0,
            tinte: [0],
            sagome: [0],
            larghezza: 360,
            informazioni: [
              BaInfoScheda(icona: BaTipoIcona.lucchettoAperto, nome: 'Aperto: entra chiunque'),
              BaInfoScheda(icona: BaTipoIcona.persone, nome: '5 sul palco', parola: '5'),
              BaInfoScheda(icona: BaTipoIcona.cucina, nome: 'Cucina'),
            ],
          ),
          testo: testo,
        ));
        final icone = find.byType(BaIcona);
        expect(icone, findsNWidgets(3));
        for (var i = 0; i < 3; i++) {
          expect(tester.getSize(icone.at(i)), Size(lato, lato), reason: 'icona $i a testo $testo');
        }
        final c0 = tester.getCenter(icone.at(0)).dy;
        expect(tester.getCenter(icone.at(1)).dy, closeTo(c0, 0.5), reason: 'persone sulla linea del lucchetto');
        expect(tester.getCenter(icone.at(2)).dy, closeTo(c0, 0.5), reason: 'tema sulla linea del lucchetto');
        expect(tester.takeException(), isNull, reason: 'nessun overflow a testo $testo');
      });
    }

    testWidgets('il lucchetto non ha la parola, il numero sì; il nome accessibile resta', (tester) async {
      await tester.pumpWidget(_app(const BaSchedaDen(nome: 'Cucina', semanticsLabel: 'Cucina', tinta: 0, tinte: [0], sagome: [0], informazioni: informazioni, larghezza: 280)));
      expect(find.text('Aperto'), findsNothing);
      expect(find.text('sul palco'), findsNothing);
      expect(find.text('8'), findsOneWidget, reason: 'le persone: icona e numero');
      expect(tester.widget<BaSchedaDen>(find.byType(BaSchedaDen)).informazioni.map((i) => i.nome), ['Aperto: entra chiunque', '8 sul palco'], reason: 'i nomi accessibili restano');
    });

    testWidgets('il lucchetto aperto e il chiuso si distinguono per forma, senza il colore', (tester) async {
      final aperto = await _maschera(tester, BaTipoIcona.lucchettoAperto, BaSpazioTokens.xl);
      final chiuso = await _maschera(tester, BaTipoIcona.lucchettoChiuso, BaSpazioTokens.xl);
      expect(aperto.length, chiuso.length);
      final diversi = _diversi(aperto, chiuso);
      // ignore: avoid_print
      print('MISURA lucchetti a 20 dp: $diversi pixel diversi su ~${aperto.where((a) => a > 64).length} accesi');
      expect(diversi, greaterThanOrEqualTo(8), reason: 'lo stesso colore, la stessa taglia: la forma sola li distingue. La soglia è bassa (misurati 10 pixel, il 051 ne faceva 6) perché Luca ha scelto l\'aperto classico, con l\'arco attaccato al corpo, al posto dell\'arco staccato (46 pixel): scelta sua, riaperta in A158, da verificare con persone vere');
    });

    testWidgets('le otto icone dei temi si vedono a 20 dp e si distinguono tra loro per forma (053c)', (tester) async {
      const temi = [
        BaTipoIcona.chiacchiere, BaTipoIcona.musica, BaTipoIcona.libri, BaTipoIcona.cucina,
        BaTipoIcona.notte, BaTipoIcona.sport, BaTipoIcona.lavoro, BaTipoIcona.imparare,
      ];
      final maschere = [for (final t in temi) await _maschera(tester, t, BaSpazioTokens.xl)];
      for (var i = 0; i < temi.length; i++) {
        expect(maschere[i].where((a) => a > 64).length, greaterThan(30), reason: '${temi[i].name} si vede a 20 dp');
      }
      var minimo = 1 << 30;
      for (var i = 0; i < temi.length; i++) {
        for (var j = i + 1; j < temi.length; j++) {
          final d = _diversi(maschere[i], maschere[j]);
          if (d < minimo) minimo = d;
          expect(d, greaterThanOrEqualTo(60), reason: '${temi[i].name} e ${temi[j].name}: forme diverse a 20 dp');
        }
      }
      // ignore: avoid_print
      print('MISURA temi a 20 dp: coppia più simile $minimo pixel diversi');
    });
  });

  group('BaLogo animato e BaSplash (052c)', () {
    Future<List<int>> disegna(WidgetTester tester, Widget logo) async {
      final chiave = GlobalKey();
      await tester.pumpWidget(Directionality(
        textDirection: TextDirection.ltr,
        child: Align(alignment: Alignment.topLeft, child: RepaintBoundary(key: chiave, child: logo)),
      ));
      return (await tester.runAsync(() async {
        final r = chiave.currentContext!.findRenderObject()! as RenderRepaintBoundary;
        final dati = (await (await r.toImage()).toByteData())!;
        return [for (var i = 0; i < dati.lengthInBytes; i++) dati.getUint8(i)];
      }))!;
    }

    testWidgets('senza animazione il logo è quello di sempre; a onda finita l\'animato è identico al fermo', (tester) async {
      final fermo = await disegna(tester, const BaLogo(lato: 128, semanticsLabel: 'BA'));
      expect(fermo.where((b) => b != 0).length, greaterThan(1000), reason: 'il logo si vede');
      final fine = BaAnimazioneLogo(
        orologio: const AlwaysStoppedAnimation(1.0),
        raggio: BaSplashMovimento.raggio,
        scala: BaSplashMovimento.scala,
        lettere: BaSplashMovimento.lettere,
      );
      final animato = await disegna(tester, BaLogo(lato: 128, semanticsLabel: 'BA', animazione: fine));
      expect(animato, fermo, reason: 'raggi tutti accesi, scala 1, «ba» pieno: lo stesso disegno, pixel per pixel');
      final inizio = BaAnimazioneLogo(orologio: const AlwaysStoppedAnimation(0.0), raggio: BaSplashMovimento.raggio, scala: BaSplashMovimento.scala, lettere: BaSplashMovimento.lettere);
      final primo = await disegna(tester, BaLogo(lato: 128, semanticsLabel: 'BA', animazione: inizio));
      expect(primo, isNot(fermo), reason: 'all\'istante 0 i raggi sono al 30% e «ba» non c\'è');
    });

    test('l\'onda parte dall\'alto, i raggi si accendono in ordine e il passo chiude a 1180 ms', () {
      expect(BaLogo.numeroRaggi, 28);
      expect(BaSplashMovimento.raggio(0, 0), 0);
      expect(BaSplashMovimento.raggio(0.1, 0), 0, reason: 'il primo parte a 120 ms (0,1 × 1180 = 118)');
      expect(BaSplashMovimento.raggio(0.2, 0), greaterThan(0));
      expect(BaSplashMovimento.raggio(0.2, 5), lessThan(BaSplashMovimento.raggio(0.2, 0)), reason: 'chi parte dopo è più indietro');
      expect(BaSplashMovimento.raggio(1, 27), closeTo(1, 0.001), reason: 'l\'ultimo finisce a 1180 ms');
      expect(BaSplashMovimento.scala(0.25), closeTo(BaSplashTokens.pulsazionePicco, 0.02), reason: 'primo picco a metà del primo ciclo');
      expect(BaSplashMovimento.scala(0.75), closeTo(BaSplashTokens.pulsazionePicco, 0.02), reason: 'secondo picco');
      expect(BaSplashMovimento.scala(0.5), closeTo(1, 0.001));
      expect(BaSplashMovimento.scala(1), closeTo(1, 0.001));
    });

    Widget splash({bool ridotto = false, double larghezza = 360}) => Directionality(
          textDirection: TextDirection.ltr,
          child: MediaQuery(
            data: MediaQueryData(size: Size(larghezza, 800), disableAnimations: ridotto),
            child: BaSplash(
              nome: 'BA',
              valoreAvvio: 'Sto aprendo BA',
              valoreMeta: 'A metà',
              valorePronto: 'Quasi pronto',
              dopo: (_) => const Text('Accesso'),
            ),
          ),
        );

    SemanticsNode nodo(WidgetTester tester) =>
        tester.getSemantics(find.byWidgetPredicate((w) => w is Semantics && w.properties.liveRegion == true));

    Finder riempimento() => find.byType(FractionallySizedBox);

    testWidgets('lo screen reader sente un solo elemento «BA»: il valore cambia due volte (da 50% e da 90%), mai a ogni fotogramma', (tester) async {
      final sem = tester.ensureSemantics();
      await tester.pumpWidget(splash());
      final valori = <String>[];
      final quote = <double>[];
      for (var ms = 0; ms <= 1180; ms += 20) {
        if (ms > 0) await tester.pump(const Duration(milliseconds: 20));
        final n = nodo(tester);
        expect(n.label, 'BA');
        expect(n.flagsCollection.isLiveRegion, isTrue, reason: 'annuncio cortese');
        if (valori.isEmpty || valori.last != n.value) valori.add(n.value);
        if (tester.any(riempimento())) quote.add(tester.widget<FractionallySizedBox>(riempimento()).widthFactor!);
      }
      expect(valori, ['Sto aprendo BA', 'A metà', 'Quasi pronto'], reason: 'due passaggi, nell\'ordine: gli annunci sono due');
      for (var i = 1; i < quote.length; i++) {
        expect(quote[i], greaterThan(quote[i - 1]), reason: 'la barra non sta mai ferma');
      }
      expect(find.textContaining('%'), findsNothing, reason: 'nessuna percentuale');
      sem.dispose();
    });

    testWidgets('a 1500 ms la schermata che segue c\'è e la splash non si legge più; il login prima non esiste', (tester) async {
      final sem = tester.ensureSemantics();
      await tester.pumpWidget(splash());
      expect(find.text('Accesso'), findsNothing, reason: 'il login nasce all\'uscita (così prende il suo focus allora)');
      await tester.pump(const Duration(milliseconds: 1181));
      await tester.pump();
      expect(find.text('Accesso'), findsOneWidget);
      await tester.pump(const Duration(milliseconds: 320));
      expect(find.bySemanticsLabel('Accesso'), findsOneWidget);
      expect(find.bySemanticsLabel('Sto aprendo BA'), findsNothing, reason: 'la splash è tolta dalla lettura');
      expect(tester.takeException(), isNull);
      sem.dispose();
    });

    testWidgets('con «riduci movimento»: logo fermo, barra a quattro scatti sullo stesso orologio, uscita subito', (tester) async {
      await tester.pumpWidget(splash(ridotto: true));
      expect(tester.widget<BaLogo>(find.byType(BaLogo)).animazione, isNull, reason: 'nessuna onda, nessuna pulsazione');
      final scatti = <double>{};
      for (var ms = 0; ms <= 1180; ms += 20) {
        if (ms > 0) await tester.pump(const Duration(milliseconds: 20));
        if (tester.any(riempimento())) scatti.add(tester.widget<FractionallySizedBox>(riempimento()).widthFactor!);
      }
      expect(scatti, {0.25, 0.5, 0.75, 1.0});
      await tester.pump(const Duration(milliseconds: 40));
      await tester.pump();
      expect(find.text('Accesso'), findsOneWidget, reason: 'uscita immediata, durate 0 (D-066)');
      expect(tester.widget<Opacity>(find.ancestor(of: find.text('Accesso'), matching: find.byType(Opacity)).first).opacity, 1);
    });

    testWidgets('sul tablet il logo è 168 e la barra 200 × 4; sul telefono 128 e 160 × 4', (tester) async {
      await tester.pumpWidget(splash());
      expect(tester.getSize(find.byType(BaLogo)), const Size(128, 128));
      expect(tester.getSize(find.byType(DecoratedBox).first), const Size(160, BaSpazioTokens.xxs), reason: 'la traccia della barra');
      await tester.pumpWidget(splash(larghezza: 744));
      expect(tester.getSize(find.byType(BaLogo)), const Size(168, 168));
      expect(tester.getSize(find.byType(DecoratedBox).first), const Size(200, BaSpazioTokens.xxs));
      await tester.pump(const Duration(milliseconds: 1181));
      await tester.pump(const Duration(milliseconds: 400));
    });
  });
}
