import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ba/design_system/pillola.dart';
import 'package:ba/design_system/presenza.dart';
import 'package:ba/design_system/riga_bloccata.dart';
import 'package:ba/design_system/touchable.dart';
import 'package:ba/design_system/tokens.dart';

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

BaRigaBloccata _riga({BaStatoRigaBloccata stato = BaStatoRigaBloccata.bloccata, VoidCallback? onSblocca, String nome = 'Dario V.', bool sbloccoFatto = true}) => BaRigaBloccata(
      nome: nome,
      iniziali: 'DV',
      tinta: 1,
      sagoma: 2,
      data: 'in aprile',
      stato: stato,
      sbloccaTesto: 'Sblocca',
      sbloccoInCorsoTesto: 'Sblocco in corso',
      sbloccoFattoTesto: sbloccoFatto ? '✓ Sblocco fatto' : null,
      sbloccoNonRiuscitoTesto: '! Sblocco non riuscito',
      riprovaTesto: 'Riprova',
      onSblocca: onSblocca ?? () {},
    );

BaPillola _azione(WidgetTester tester) => tester.widget<BaPillola>(find.byType(BaPillola));

void main() {
  group('bloccata', () {
    testWidgets('la sagoma neutra, il nome, la data in sans 14 smorzato e «Sblocca» (041, A124)', (tester) async {
      await tester.pumpWidget(_app(_riga()));
      final presenza = tester.widget<BaPresenza>(find.byType(BaPresenza));
      expect(presenza.bloccata, isTrue);
      expect(find.text('Dario V.'), findsOneWidget);
      expect(find.text('in aprile'), findsOneWidget, reason: 'la data com\'è, non in maiuscolo');
      final data = tester.widget<Text>(find.text('in aprile')).style!;
      expect(data.fontFamily, BaTestoTokens.minore.fontFamily, reason: 'sans, non mono');
      expect(data.fontSize, BaTestoTokens.minore.fontSize);
      expect(data.color, BaColorTokens.testoSecondo, reason: 'smorzato, come l\'alias delle altre righe di persona');
      expect(find.text('Sblocca'), findsOneWidget);
      expect(_azione(tester).variante, BaVariantePillola.attiva, reason: '043, A131: la voce unica di una riga di lista è attiva');
      expect(find.text('Sblocca'), findsOneWidget);
    });

    testWidgets('la sagoma ha il diametro BaPresenzaTokens.minimo (32), non 44', (tester) async {
      await tester.pumpWidget(_app(_riga()));
      expect(tester.widget<BaDiametro>(find.byType(BaDiametro)).diametro, BaPresenzaTokens.minimo);
    });

    testWidgets('«Sblocca» ha almeno areaMinima e chiama onSblocca', (tester) async {
      var sbloccate = 0;
      await tester.pumpWidget(_app(_riga(onSblocca: () => sbloccate++)));
      expect(tester.getSize(find.byType(BaPillola)).height, greaterThanOrEqualTo(BaControlloTokens.areaMinima));
      await tester.tap(find.text('Sblocca'));
      expect(sbloccate, 1);
    });
  });

  group('sblocco in corso', () {
    testWidgets('una parola senza contorno, la frase ferma del chiamante: nessuna pillola, nessuno spinner, nessun timer (040)', (tester) async {
      var sbloccate = 0;
      await tester.pumpWidget(_app(_riga(stato: BaStatoRigaBloccata.sbloccoInCorso, onSblocca: () => sbloccate++)));
      expect(find.text('Sblocco in corso'), findsOneWidget);
      expect(find.text('Sblocca'), findsNothing);
      expect(find.byType(BaPillola), findsNothing, reason: 'senza contorno: non è un pulsante, non si tocca due volte');
      // La sagoma (BaPresenza) ha il suo BaTouchable: conta quello sopra la parola, che non c'è.
      expect(find.ancestor(of: find.text('Sblocco in corso'), matching: find.byType(BaTouchable)), findsNothing, reason: 'la parola non è dentro nessuna area toccabile');
      expect(sbloccate, 0);
      expect(tester.widget<Text>(find.text('Sblocco in corso')).style?.color, BaColorTokens.testoSecondo);
      expect(tester.binding.transientCallbackCount, 0);
      expect(find.text('Dario V.'), findsOneWidget, reason: "la persona è ancora nell'elenco");
    });

    testWidgets('senza un testo suo la parola resta «Sblocca», ma senza contorno e senza azione', (tester) async {
      await tester.pumpWidget(_app(const BaRigaBloccata(nome: 'Dario V.', stato: BaStatoRigaBloccata.sbloccoInCorso, sbloccaTesto: 'Sblocca')));
      expect(find.text('Sblocca'), findsOneWidget);
      expect(find.byType(BaPillola), findsNothing);
    });
  });

  group('sbloccata', () {
    testWidgets('«✓ Sblocco fatto» (un fatto, senza contorno): la riga resta finché il chiamante non la toglie (040)', (tester) async {
      await tester.pumpWidget(_app(_riga(stato: BaStatoRigaBloccata.sbloccata)));
      expect(find.text('✓ Sblocco fatto'), findsOneWidget);
      expect(find.text('Dario V.'), findsOneWidget, reason: 'la riga resta');
      expect(find.byType(BaPillola), findsNothing);
      expect(find.byType(BaPresenza), findsOneWidget);
      expect(tester.widget<Text>(find.text('✓ Sblocco fatto')).style?.color, BaColorTokens.testoSecondo);
      expect(tester.binding.transientCallbackCount, 0, reason: 'nessun timer, nessuna animazione');
      await tester.pump(const Duration(seconds: 60));
      expect(find.text('✓ Sblocco fatto'), findsOneWidget, reason: 'il tempo non la toglie');
    });

    testWidgets("esce dall'elenco: senza il testo del fatto la riga non si disegna e non lascia spazio", (tester) async {
      await tester.pumpWidget(_app(_riga(stato: BaStatoRigaBloccata.sbloccata, sbloccoFatto: false)));
      expect(find.text('Dario V.'), findsNothing);
      expect(find.byType(BaPillola), findsNothing);
      expect(find.byType(BaPresenza), findsNothing);
      expect(tester.getSize(find.byType(BaRigaBloccata)).height, 0);
    });
  });

  group('sblocco non riuscito (042, A127)', () {
    BaRigaBloccata errore({VoidCallback? onRiprova, VoidCallback? onSblocca, String? testo = '! Sblocco non riuscito', String? riprova = 'Riprova'}) =>
        BaRigaBloccata(
          nome: 'Dario V.',
          iniziali: 'DV',
          tinta: 1,
          sagoma: 2,
          data: 'in aprile',
          stato: BaStatoRigaBloccata.sbloccoNonRiuscito,
          sbloccaTesto: 'Sblocca',
          sbloccoNonRiuscitoTesto: testo,
          riprovaTesto: riprova,
          onSblocca: onSblocca ?? () {},
          onRiprova: onRiprova ?? () {},
        );

    testWidgets('al posto della data: «! Sblocco non riuscito» in erroreTesto, il segno e le parole; la persona resta bloccata', (tester) async {
      await tester.pumpWidget(_app(errore()));
      final testo = tester.widget<Text>(find.text('! Sblocco non riuscito')).style!;
      expect(testo.color, BaColorTokens.erroreTesto, reason: 'il rosso del testo di errore');
      expect(testo.fontSize, BaTestoTokens.minore.fontSize);
      expect(find.textContaining('!'), findsOneWidget, reason: 'il segno e le parole: non solo il colore');
      expect(find.text('in aprile'), findsNothing, reason: 'l’errore sostituisce la data');
      expect(find.text('Dario V.'), findsOneWidget);
      expect(tester.widget<BaPresenza>(find.byType(BaPresenza)).bloccata, isTrue, reason: 'resta bloccata');
      expect(find.text('Sblocca'), findsNothing);
    });

    testWidgets('la voce è «Riprova», con la stessa variante di «Sblocca» (attiva, 043) e almeno areaMinima', (tester) async {
      await tester.pumpWidget(_app(errore()));
      expect(find.text('Riprova'), findsOneWidget);
      // 043, A131: «Riprova» e «Sblocca» hanno la stessa variante, attiva; nell'errore «Sblocca» non c'è, la voce è una sola.
      expect(_azione(tester).variante, BaVariantePillola.attiva, reason: '043, A131: come «Sblocca»');
      expect(find.byType(BaPillola), findsOneWidget, reason: 'una voce sola');
      expect(find.text('Sblocca'), findsNothing, reason: 'durante l’errore la riga mostra solo «Riprova»');
      expect(tester.getSize(find.byType(BaPillola)).height, greaterThanOrEqualTo(BaControlloTokens.areaMinima));
    });

    testWidgets('«Riprova» chiama onRiprova (non onSblocca); il chiamante rimette «Sblocco in corso», senza timer', (tester) async {
      var sblocca = 0;
      var riprova = 0;
      await tester.pumpWidget(_app(_Giro(onSblocca: () => sblocca++, onRiprova: () => riprova++)));
      expect(find.text('Riprova'), findsOneWidget);
      await tester.tap(find.text('Riprova'));
      await tester.pump();
      expect(riprova, 1);
      expect(sblocca, 0);
      expect(find.text('Sblocco in corso'), findsOneWidget, reason: 'un nuovo tocco rimette «Sblocco in corso»');
      expect(find.byType(BaPillola), findsNothing, reason: 'una parola senza contorno, non toccabile');
      await tester.pump(const Duration(seconds: 60));
      expect(find.text('Sblocco in corso'), findsOneWidget, reason: 'nessun timer lo cambia');
    });

    testWidgets('senza sbloccoNonRiuscitoTesto o riprovaTesto non ripiega su un’altra forma: assert in debug', (tester) async {
      expect(() => errore(testo: null), throwsAssertionError);
      expect(() => errore(riprova: null), throwsAssertionError);
    });

    testWidgets('per lo screen reader: il nome con l’errore, e «Riprova» è il bottone', (tester) async {
      final semantica = tester.ensureSemantics();
      await tester.pumpWidget(_app(errore()));
      expect(find.bySemanticsLabel('Dario V.. ! Sblocco non riuscito'), findsOneWidget);
      expect(tester.getSemantics(find.bySemanticsLabel('Riprova')).flagsCollection.isButton, isTrue);
      semantica.dispose();
    });
  });

  group('per lo screen reader', () {
    testWidgets('due elementi: il nome con la data e il bottone, e la sagoma non si ripete', (tester) async {
      final semantica = tester.ensureSemantics();
      await tester.pumpWidget(_app(_riga()));
      expect(find.bySemanticsLabel('Dario V.. in aprile'), findsOneWidget);
      expect(find.bySemanticsLabel('Dario V.'), findsNothing, reason: 'la sagoma non ha un\'etichetta sua');
      expect(tester.getSemantics(find.bySemanticsLabel('Sblocca')).flagsCollection.isButton, isTrue);
      semantica.dispose();
    });

    testWidgets('i due stati dello sblocco si leggono come testo, non come pulsante (040)', (tester) async {
      final semantica = tester.ensureSemantics();
      for (final (stato, parola) in [(BaStatoRigaBloccata.sbloccoInCorso, 'Sblocco in corso'), (BaStatoRigaBloccata.sbloccata, '✓ Sblocco fatto')]) {
        await tester.pumpWidget(_app(_riga(stato: stato)));
        expect(find.bySemanticsLabel('Dario V.. in aprile'), findsOneWidget);
        expect(tester.getSemantics(find.bySemanticsLabel(parola)).flagsCollection.isButton, isFalse, reason: parola);
      }
      semantica.dispose();
    });
  });

  group('disposizione della voce (041, A124): a destra fino a 1,2, sotto da 1,3', () {
    // Testi corti: con il carattere di prova (Ahem, ogni lettera larga quanto la taglia) la riga ha posto per la voce accanto
    // fino a 1,2. Il dato con il font vero (it e de) è in `misure_font_vero.dart`.
    for (final stato in BaStatoRigaBloccata.values) {
      for (final (scala, sotto) in const [(1.0, false), (1.2, false), (1.3, true), (2.0, true)]) {
        testWidgets('$stato a testo $scala: la voce sta ${sotto ? 'sotto' : 'a destra'}', (tester) async {
          await tester.pumpWidget(_app(
            BaRigaBloccata(
              nome: 'Dario',
              data: 'ad',
              stato: stato,
              sbloccaTesto: 'Sb',
              sbloccoInCorsoTesto: 'In',
              sbloccoFattoTesto: 'Ok',
              sbloccoNonRiuscitoTesto: '!E',
              riprovaTesto: 'Ri',
              onSblocca: () {},
            ),
            testo: scala,
          ));
          expect(tester.takeException(), isNull);
          final nome = tester.getRect(find.text('Dario'));
          final voce = tester.getRect(find.text(switch (stato) {
            BaStatoRigaBloccata.bloccata => 'Sb',
            BaStatoRigaBloccata.sbloccoInCorso => 'In',
            BaStatoRigaBloccata.sbloccata => 'Ok',
            BaStatoRigaBloccata.sbloccoNonRiuscito => 'Ri',
          }));
          final riga = tester.getRect(find.byType(BaRigaBloccata));
          if (sotto) {
            expect(voce.top, greaterThanOrEqualTo(tester.getRect(find.text(stato == BaStatoRigaBloccata.sbloccoNonRiuscito ? '!E' : 'ad')).bottom - 0.5), reason: 'sotto nome e data (o errore)');
            expect(voce.left, lessThan(nome.left + 60), reason: 'a sinistra, sotto la colonna dei testi');
          } else {
            expect(voce.left, greaterThan(nome.right), reason: 'a destra del nome');
            expect(voce.right, lessThanOrEqualTo(riga.right + 0.01));
          }
        });
      }
    }
  });

  group('testo grande e larghezze', () {
    for (final larghezza in [360.0, 744.0]) {
      testWidgets('a 2,0 su ${larghezza.round()} dp: un nome lungo non si taglia né sborda', (tester) async {
        for (final stato in BaStatoRigaBloccata.values) {
          await tester.pumpWidget(_app(_riga(stato: stato, nome: 'Maria Antonietta Bianchi-Rossi'), testo: BaScalaTokens.maxTesto, larghezza: larghezza));
          expect(tester.takeException(), isNull);
          final r = tester.getRect(find.byType(BaRigaBloccata));
          for (final t in tester.widgetList<Text>(find.descendant(of: find.byType(BaRigaBloccata), matching: find.byType(Text)))) {
            expect(tester.getRect(find.byWidget(t)).right, lessThanOrEqualTo(r.right), reason: t.data);
          }
        }
      });
    }
  });
}

/// Un chiamante di prova: parte in errore e, a «Riprova», rimette «Sblocco in corso» (lo fa il chiamante, non la riga).
class _Giro extends StatefulWidget {
  const _Giro({required this.onSblocca, required this.onRiprova});
  final VoidCallback onSblocca;
  final VoidCallback onRiprova;

  @override
  State<_Giro> createState() => _GiroState();
}

class _GiroState extends State<_Giro> {
  BaStatoRigaBloccata _stato = BaStatoRigaBloccata.sbloccoNonRiuscito;

  @override
  Widget build(BuildContext context) => BaRigaBloccata(
        nome: 'Dario V.',
        data: 'in aprile',
        stato: _stato,
        sbloccaTesto: 'Sblocca',
        sbloccoInCorsoTesto: 'Sblocco in corso',
        sbloccoNonRiuscitoTesto: '! Sblocco non riuscito',
        riprovaTesto: 'Riprova',
        onSblocca: widget.onSblocca,
        onRiprova: () {
          widget.onRiprova();
          setState(() => _stato = BaStatoRigaBloccata.sbloccoInCorso);
        },
      );
}
