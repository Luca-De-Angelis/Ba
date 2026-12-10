import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ba/design_system/conferma_revoca.dart';
import 'package:ba/design_system/foglio.dart';
import 'package:ba/design_system/pillola.dart';
import 'package:ba/design_system/tokens.dart';

import '../aiuti_tocco.dart';

// BaConfermaRevoca (task 039e, 037 R1, D1 e D3): un solo passo di conferma, «Non ora» chiara e «Revoca l'autorizzazione»
// spenta (gerarchia invertita, 047), come pagina e come foglio; la frase da dentro un DEN la passa il chiamante (A o B).

const _titolo = Text('Revocare l’autorizzazione?', key: ValueKey('titolo'));
const _p1 = 'Non potrai più parlare finché non dai di nuovo l’autorizzazione.';
const _p2 = 'Quello che hai già detto resta fino a quando è stato elaborato per la moderazione, poi si cancella.';
const _p3 = 'Per riaverla rifai il passaggio completo: numero, codice e consenso.';
const _dentroA = 'Se stai parlando, scendi dal palco: la voce si ferma. Resti in ascolto.';
const _dentroB = 'Uscirai da questo DEN.';

void _vista(WidgetTester tester, {double larghezza = 360, double altezza = 800, double testo = 1.0}) {
  tester.view.physicalSize = Size(larghezza, altezza);
  tester.view.devicePixelRatio = 1;
  tester.platformDispatcher.textScaleFactorTestValue = testo;
  addTearDown(() {
    tester.view.reset();
    tester.platformDispatcher.clearTextScaleFactorTestValue();
  });
}

Widget _app(Widget figlio) => WidgetsApp(
      color: BaColorTokens.fondoApp,
      pageRouteBuilder: <T>(settings, builder) => PageRouteBuilder<T>(
        settings: settings,
        pageBuilder: (context, _, _) => builder(context),
      ),
      home: figlio,
    );

BaConfermaRevoca _pagina({VoidCallback? onRevoca, VoidCallback? onNonOra}) => BaConfermaRevoca.pagina(
      titolo: _titolo,
      paragrafi: const [_p1, _p2],
      paragrafiMinori: const [_p3],
      revocaTesto: 'Revoca l’autorizzazione',
      nonOraTesto: 'Non ora',
      onRevoca: onRevoca,
      onNonOra: onNonOra,
    );

BaConfermaRevoca _foglio({String? dentro, VoidCallback? onRevoca, VoidCallback? onNonOra}) => BaConfermaRevoca.foglio(
      titoloFoglio: 'Revocare l’autorizzazione?',
      paragrafi: const [_p1],
      fraseDaDentro: dentro,
      paragrafiMinori: const [_p2],
      revocaTesto: 'Revoca l’autorizzazione',
      nonOraTesto: 'Non ora',
      onRevoca: onRevoca,
      onNonOra: onNonOra,
    );

BaPillola _p(WidgetTester tester, String testo) => tester.widget<BaPillola>(find.widgetWithText(BaPillola, testo));

void main() {
  group('un solo passo, due pulsanti a gerarchia invertita (047)', () {
    testWidgets('la revoca ha un solo passo di conferma (D-058): il token lo dice e il contenuto non ne ha un secondo', (tester) async {
      _vista(tester);
      expect(BaAutorizzazioniTokens.revocaPassiDiConferma, 1);
      await tester.pumpWidget(_app(_pagina()));
      expect(find.byType(BaPillola), findsNWidgets(2));
      await tester.pumpWidget(_app(_foglio()));
      await tester.pump();
      expect(find.byType(BaPillola), findsNWidgets(2));
    });

    testWidgets('«Non ora» è la chiara e «Revoca l’autorizzazione» è spenta: la revoca non è mai la chiara (047, D-056)', (tester) async {
      _vista(tester);
      for (final contenuto in [_pagina(), _foglio()]) {
        await tester.pumpWidget(_app(contenuto));
        await tester.pump();
        expect(_p(tester, 'Non ora').variante, BaVariantePillola.chiara);
        expect(_p(tester, 'Revoca l’autorizzazione').variante, BaVariantePillola.spenta);
        expect(_p(tester, 'Revoca l’autorizzazione').variante, isNot(BaVariantePillola.chiara));
        expect(_p(tester, 'Revoca l’autorizzazione').variante, isNot(_p(tester, 'Non ora').variante));
      }
    });
  });

  group('gerarchia invertita (047): due aspetti, due tocchi da almeno 44', () {
    testWidgets('«Non ora» e «Revoca l’autorizzazione» hanno un aspetto diverso, e tutte e due un tocco da almeno 44 (la revoca resta leggibile)', (tester) async {
      _vista(tester);
      for (final contenuto in [_pagina(onRevoca: () {}, onNonOra: () {}), _foglio(onRevoca: () {}, onNonOra: () {})]) {
        await tester.pumpWidget(_app(contenuto));
        await tester.pump();
        Color? colore(String testo) => tester.widget<Text>(find.descendant(of: find.widgetWithText(BaPillola, testo), matching: find.text(testo))).style?.color;
        expect(colore('Non ora'), isNotNull);
        expect(colore('Non ora'), isNot(colore('Revoca l’autorizzazione')));
        expect(tester.getRect(find.widgetWithText(BaPillola, 'Non ora')).height, greaterThanOrEqualTo(BaControlloTokens.areaMinima));
        expect(tester.getRect(find.widgetWithText(BaPillola, 'Revoca l’autorizzazione')).height, greaterThanOrEqualTo(BaControlloTokens.areaMinima));
      }
    });
  });

  group('come pagina (R1, fuori da un DEN)', () {
    testWidgets('titolo, due paragrafi, uno minore; le due azioni ancorate in basso, «Non ora» sopra «Revoca» (047)', (tester) async {
      _vista(tester);
      await tester.pumpWidget(_app(_pagina()));
      expect(find.byKey(const ValueKey('titolo')), findsOneWidget);
      for (final t in [_p1, _p2, _p3]) {
        expect(find.text(t), findsOneWidget);
      }
      final revoca = tester.getRect(find.widgetWithText(BaPillola, 'Revoca l’autorizzazione'));
      final nonOra = tester.getRect(find.widgetWithText(BaPillola, 'Non ora'));
      expect(nonOra.top, greaterThan(tester.getBottomLeft(find.text(_p3)).dy));
      expect(revoca.top, greaterThan(nonOra.bottom));
      expect(revoca.top - nonOra.bottom, closeTo(BaControlloTokens.gapCoppia, 0.01));
      expect(revoca.height, greaterThanOrEqualTo(BaControlloTokens.areaMinima));
      expect(nonOra.height, greaterThanOrEqualTo(BaControlloTokens.areaMinima));
    });

    testWidgets('il tocco chiama il callback giusto; la pagina non ha la frase da dentro un DEN', (tester) async {
      _vista(tester);
      var revoche = 0, nonOra = 0;
      await tester.pumpWidget(_app(_pagina(onRevoca: () => revoche++, onNonOra: () => nonOra++)));
      await toccaIlBersaglio(tester, find.text('Revoca l’autorizzazione'));
      await toccaIlBersaglio(tester, find.text('Non ora'));
      expect((revoche, nonOra), (1, 1));
      expect(find.text(_dentroA), findsNothing);
      expect(find.text(_dentroB), findsNothing);
    });

    testWidgets('i testi sono solo quelli passati: nessuna promessa di cancellare i dati', (tester) async {
      _vista(tester);
      await tester.pumpWidget(_app(_pagina()));
      final visibili = {for (final t in tester.widgetList<Text>(find.byType(Text))) t.data ?? ''};
      expect(visibili, {'Revocare l’autorizzazione?', _p1, _p2, _p3, 'Revoca l’autorizzazione', 'Non ora'});
    });
  });

  group('come foglio (D1, D3, da dentro un DEN)', () {
    testWidgets('è un BaFoglio con titolo, paragrafo, frase da dentro, paragrafo minore e le due azioni', (tester) async {
      _vista(tester);
      await tester.pumpWidget(_app(_foglio(dentro: _dentroA)));
      await tester.pump();
      expect(find.byType(BaFoglio), findsOneWidget);
      expect(find.text('Revocare l’autorizzazione?'), findsOneWidget);
      final p1 = tester.getTopLeft(find.text(_p1)).dy;
      final dentro = tester.getTopLeft(find.text(_dentroA)).dy;
      final p2 = tester.getTopLeft(find.text(_p2)).dy;
      expect(p1, lessThan(dentro));
      expect(dentro, lessThan(p2));
    });

    testWidgets('la frase da dentro è quella del chiamante, A o B: il componente non sceglie né legge il token', (tester) async {
      _vista(tester);
      await tester.pumpWidget(_app(_foglio(dentro: _dentroA)));
      await tester.pump();
      expect(find.text(_dentroA), findsOneWidget);
      expect(find.text(_dentroB), findsNothing);
      await tester.pumpWidget(_app(_foglio(dentro: _dentroB)));
      await tester.pump();
      expect(find.text(_dentroB), findsOneWidget);
      expect(find.text(_dentroA), findsNothing);
      await tester.pumpWidget(_app(_foglio()));
      await tester.pump();
      expect(find.text(_dentroA), findsNothing);
      expect(find.text(_dentroB), findsNothing);
    });

    testWidgets('il tocco chiama il callback giusto e i testi sono solo quelli passati', (tester) async {
      _vista(tester);
      var revoche = 0, nonOra = 0;
      await tester.pumpWidget(_app(_foglio(dentro: _dentroB, onRevoca: () => revoche++, onNonOra: () => nonOra++)));
      await tester.pump();
      await toccaIlBersaglio(tester, find.text('Revoca l’autorizzazione'));
      await toccaIlBersaglio(tester, find.text('Non ora'));
      expect((revoche, nonOra), (1, 1));
      final visibili = {for (final t in tester.widgetList<Text>(find.byType(Text))) t.data ?? ''};
      expect(visibili, {'Revocare l’autorizzazione?', _p1, _dentroB, _p2, 'Revoca l’autorizzazione', 'Non ora'});
    });
  });
}
