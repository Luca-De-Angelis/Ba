import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ba/design_system/avviso_turno.dart';
import 'package:ba/design_system/fascia_coda.dart';
import 'package:ba/design_system/foglio.dart';
import 'package:ba/design_system/riga_coda.dart';
import 'package:ba/galleria/galleria_code_attesa.dart';
import 'package:ba/design_system/tokens.dart';
import 'package:ba/prototipo/stato.dart';
import 'package:ba/prototipo/strati.dart';
import 'package:ba/prototipo/testi.dart';

import '../prototipo_aiuti.dart';

// Code e attesa nel prototipo (task 039c, D-060): «In attesa» su un DEN vuoto, il tetto, «Entra» con un tap,
// chi non risponde. Gli avvisi non nominano nessuno e non hanno né posizione né conteggio. Nessun `Timer`: la
// scadenza e la chiusura dell'avviso le scatta il pannello.

final RegExp _nomi = RegExp(r'Sara|Marta|Andrea|Tommaso|Giulia|Nico|Luca|Davide|Ciccio');

/// I testi del banner dell'avviso, uno per uno.
List<String> _testiBanner(WidgetTester tester) => [
      for (final t in tester.widgetList<Text>(find.descendant(of: find.byType(BannerNotifica), matching: find.byType(Text))))
        t.data ?? '',
    ];

void _nessunNomeNessunNumero(List<String> testi, String dove) {
  expect(testi, isNotEmpty, reason: dove);
  for (final t in testi) {
    expect(_nomi.hasMatch(t), isFalse, reason: '$dove: l\'avviso non nomina una persona («$t»)');
    expect(RegExp(r'\d|°').hasMatch(t), isFalse, reason: '$dove: né posizione né conteggio («$t»)');
  }
}

void main() {
  group('code e attese (039, D-060)', () {
    testWidgets('«In attesa» su un DEN vuoto: barra, foglio, fascia, uscita, K1, e il DEN pieno non la offre', (tester) async {
      final stato = await dentro(tester);
      await tocca(tester, 'Tavolo lungo');
      expect(find.text(T.mettitiInAttesa), findsNothing, reason: 'il DEN pieno ha «Mettiti in coda», non l\'attesa');
      await tocca(tester, 'Esci');

      await tocca(tester, 'Radio insonni');
      expect(find.text('Sali sul palco'), findsOneWidget);
      expect(find.text(T.mettitiInAttesa), findsOneWidget, reason: 'A1: la seconda secondaria della barra');
      expect(pillolaDi(tester, T.mettitiInAttesa).variante.name, 'spenta', reason: 'A1: è una secondaria, non è luminosa');
      await tocca(tester, T.mettitiInAttesa);
      await sale(tester);
      expect(inFoglio(T.attesaFrase), findsOneWidget, reason: 'A2: la frase');
      expect(inFoglio(T.attesaNelFrattempo), findsOneWidget, reason: 'A2: nel frattempo, a microfono spento');
      await nelFoglio(tester, T.mettitiInAttesa);
      await sale(tester);

      expect(stato.attese, ['radio']);
      expect(stato.ruolo, Ruolo.inAttesa);
      expect(find.text(T.attesaStatoFrase), findsOneWidget, reason: 'A3: la fascia dice «Ti avvisiamo quando arriva qualcuno.»');
      expect(find.text(T.attesaStato), findsWidgets, reason: 'A3: la parola «In attesa»');
      expect(find.text(T.esciDallAttesa), findsOneWidget, reason: 'A3: l\'uscita');
      expect(find.text('Sali sul palco'), findsOneWidget, reason: 'A3: «Sali sul palco» resta possibile');

      await altro(tester);
      await nelFoglio(tester, T.codeTitolo);
      await sale(tester);
      expect(inFoglio('Radio insonni'), findsOneWidget, reason: 'K1: il DEN');
      expect(inFoglio(T.codeRigaAttesa), findsOneWidget, reason: 'K1: «In attesa», non «In coda»');
      await nelFoglio(tester, T.chiudi);
      await sale(tester);

      await tocca(tester, T.esciDallAttesa);
      expect(stato.attese, isEmpty);
      expect(stato.ruolo, Ruolo.pubblico);
      expect(find.text(T.attesaUscita('Radio insonni')), findsOneWidget, reason: 'A4: la frase che lo dice');
      expect(find.text(T.mettitiInAttesa), findsOneWidget, reason: 'A4: si può ricominciare');
    });

    testWidgets('il tetto legge BaCodaTokens e il messaggio non mostra il numero', (tester) async {
      final stato = await dentro(tester);
      stato.code = [for (var i = 0; i < BaCodaTokens.codeContemporaneePartenza; i++) 'x$i'];
      expect(stato.tettoRaggiunto, isTrue);
      stato.code = stato.code.sublist(1);
      expect(stato.tettoRaggiunto, isFalse, reason: 'una in meno: non è il tetto');
      stato.attese = ['y'];
      expect(stato.tettoRaggiunto, isTrue, reason: 'le attese contano come le code');
      stato.attese = [];
      stato.code = [for (var i = 0; i < BaCodaTokens.codeContemporaneePartenza; i++) 'x$i'];
      await tester.pump();

      await tocca(tester, 'Tavolo lungo');
      await tocca(tester, 'Mettiti in coda');
      await sale(tester);
      expect(inFoglio(T.tettoTitolo), findsOneWidget);
      expect(inFoglio(T.tettoFrase), findsOneWidget);
      for (final t in tester.widgetList<Text>(find.descendant(of: find.byType(BaFoglio), matching: find.byType(Text)))) {
        expect(RegExp(r'\d').hasMatch(t.data ?? ''), isFalse, reason: 'il tetto non si mostra: «${t.data}»');
      }
      expect(stato.code.length, BaCodaTokens.codeContemporaneePartenza, reason: 'oltre il tetto non si aggiunge nulla');
      await nelFoglio(tester, T.codeTitolo);
      await sale(tester);
      expect(inFoglio(T.codeFrase), findsOneWidget, reason: 'l\'azione porta a «Le tue code e attese»');
    });

    testWidgets('«Entra» con un tap: lascia l\'altro DEN, sul palco a microfono spento, nessun foglio, nessun nome', (tester) async {
      final stato = await dentro(tester);
      await tocca(tester, 'Tavolo lungo');
      await tocca(tester, 'Mettiti in coda');
      await sale(tester);
      await nelFoglio(tester, 'Mettiti in coda');
      await sale(tester);
      await tocca(tester, 'Esci');
      await tocca(tester, 'Cucina di notte');
      await tocca(tester, T.simLiberaPosto);
      _nessunNomeNessunNumero(_testiBanner(tester), 'avviso della coda');
      expect(find.text(T.entra), findsOneWidget);
      expect(find.text(T.esciDallaCoda), findsWidgets, reason: 'l\'uscita dell\'avviso');

      await tocca(tester, T.entra);
      await tester.pump(const Duration(seconds: 1));
      expect(find.byType(BaFoglio), findsNothing, reason: 'nessun foglio di conferma');
      expect(stato.denCorrente!.id, 'tavolo');
      expect(stato.ruolo, Ruolo.sulPalco);
      expect(stato.micAcceso, isFalse, reason: 'D-007: a microfono spento');
      expect(stato.code, isEmpty);
      expect(stato.banner, isNull);
      expect(find.text(T.passaggioFrase('Cucina di notte')), findsOneWidget, reason: 'N6: «Hai lasciato … Sei sul palco, il microfono è spento.»');
    });

    testWidgets('l\'attesa: l\'avviso va a chi aspetta; «Entra» entra a microfono spento; chiuso, si esce dall\'attesa', (tester) async {
      final stato = await dentro(tester);
      await tocca(tester, 'Radio insonni');
      await tocca(tester, T.mettitiInAttesa);
      await sale(tester);
      await nelFoglio(tester, T.mettitiInAttesa);
      await sale(tester);
      await tocca(tester, 'Esci');
      expect(stato.attese, ['radio'], reason: 'uscire dalla stanza non toglie dall\'attesa');

      await tocca(tester, T.simArrivaQualcuno);
      expect(find.text(T.bannerAttesa('Radio insonni')), findsOneWidget);
      _nessunNomeNessunNumero(_testiBanner(tester), 'avviso dell\'attesa');
      await tocca(tester, T.simAvvisoSiChiude);
      expect(stato.attese, isEmpty, reason: 'chi ignora o chiude l\'avviso esce dall\'attesa: senza finestra e senza turno');
      expect(stato.banner, isNull);
      expect(find.byType(BaFoglio), findsNothing, reason: 'l\'attesa non ha il foglio del turno scaduto');

      stato.attese = ['radio'];
      stato.arrivaQualcuno();
      await tester.pump();
      await tocca(tester, T.entra);
      expect(stato.denCorrente!.id, 'radio');
      expect(stato.ruolo, Ruolo.sulPalco);
      expect(stato.micAcceso, isFalse);
      expect(stato.attese, isEmpty);
      expect(find.textContaining('Hai lasciato'), findsNothing, reason: 'dall\'elenco non si lascia nessun DEN');
    });

    testWidgets('chi non risponde: con l\'avviso chiuso si esce dalla coda e il foglio lo dice, senza conto alla rovescia', (tester) async {
      final stato = await dentro(tester);
      await tocca(tester, 'Tavolo lungo');
      await tocca(tester, 'Mettiti in coda');
      await sale(tester);
      await nelFoglio(tester, 'Mettiti in coda');
      await sale(tester);
      await tocca(tester, T.simLiberaPosto);
      expect(BaCodaTokens.alScadereLaFinestraSiEsceDallaCoda, isTrue);
      await tocca(tester, T.simAvvisoSiChiude);
      await sale(tester);
      expect(inFoglio(T.turnoScadutoTitolo('Tavolo lungo')), findsOneWidget);
      expect(stato.code, isEmpty);
      expect(stato.ruolo, Ruolo.pubblico);
      for (final t in tester.widgetList<Text>(find.descendant(of: find.byType(BaFoglio), matching: find.byType(Text)))) {
        expect(RegExp(r'\d').hasMatch(t.data ?? ''), isFalse, reason: 'nessun conto alla rovescia: «${t.data}»');
      }
      await nelFoglio(tester, T.chiudi);
      await sale(tester);
      expect(stato.turnoScadutoDen, isNull);
    });

    testWidgets('la galleria si costruisce a 360 e 744, a testo 2,0, e non nomina nessuno né mostra posizioni o conteggi', (tester) async {
      for (final (larghezza, testo) in [(360.0, 1.0), (744.0, 1.0), (360.0, 2.0)]) {
        tester.view.physicalSize = Size(larghezza + 80, 1400);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        await tester.pumpWidget(Directionality(
          textDirection: TextDirection.ltr,
          child: MediaQuery(
            data: MediaQueryData(size: Size(larghezza + 80, 1400), textScaler: TextScaler.linear(testo)),
            child: Shortcuts(shortcuts: WidgetsApp.defaultShortcuts, child: const GalleriaCodeAttesa()),
          ),
        ));
        expect(tester.takeException(), isNull, reason: 'a $larghezza con testo $testo');
        for (final tipo in [BaAvvisoTurno, BaFasciaCoda, BaRigaCoda]) {
          final testi = [for (final t in tester.widgetList<Text>(find.descendant(of: find.byType(tipo), matching: find.byType(Text)))) t.data ?? ''];
          expect(testi, isNotEmpty, reason: '$tipo');
          for (final t in testi) {
            expect(_nomi.hasMatch(t), isFalse, reason: '$tipo non nomina una persona: «$t»');
            expect(RegExp(r'\d|°').hasMatch(t), isFalse, reason: '$tipo senza posizione né conteggio: «$t»');
          }
        }
      }
    });
  });
}
