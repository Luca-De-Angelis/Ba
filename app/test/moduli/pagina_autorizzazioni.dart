import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ba/design_system/marcatore.dart';
import 'package:ba/design_system/pagina_autorizzazioni.dart';
import 'package:ba/design_system/pillola.dart';
import 'package:ba/design_system/tokens.dart';

import '../aiuti_tocco.dart';

// BaPaginaAutorizzazioni (task 039e, 037 V2 e V3): il riepilogo, le frasi e «Revoca» a filetto, ancorata in
// basso; senza autorizzazione una frase e nessun tasto. I testi sono quelli del 037 (italiano).

const _titolo = Text('Autorizzazioni', key: ValueKey('titolo'));
const _riepilogo = 'Concessa il 12 novembre 2026, con il numero +39 ••• ••• 0000.';
const _nonData = "Non l'hai data. La dai quando vuoi parlare.";
const _ascolto = 'Se ascolti soltanto, non registriamo niente.';
const _registrazione = 'La registrazione e la trascrizione esistono solo quando parli.';

Widget _app(Widget child, {double testo = 1.0, double larghezza = 360}) => Directionality(
      textDirection: TextDirection.ltr,
      child: MediaQuery(
        data: MediaQueryData(size: Size(larghezza, 800), textScaler: TextScaler.linear(testo)),
        child: Shortcuts(
          shortcuts: WidgetsApp.defaultShortcuts,
          child: Align(alignment: Alignment.topLeft, child: SizedBox(width: larghezza, height: 800, child: child)),
        ),
      ),
    );

BaPaginaAutorizzazioni _con({VoidCallback? onRevoca, String? dopoRevoca, List<Widget> inPiu = const []}) =>
    BaPaginaAutorizzazioni.con(
      titolo: _titolo,
      marcatore: 'Impostazioni · Privacy',
      rigaTitolo: 'Autorizzazione a parlare',
      riepilogo: _riepilogo,
      fraseAscolto: _ascolto,
      fraseRegistrazione: _registrazione,
      revocaTesto: 'Revoca',
      onRevoca: onRevoca,
      fraseDopoRevoca: dopoRevoca,
      azioniInPiu: inPiu,
    );

BaPaginaAutorizzazioni _senza({String? dopoRevoca, List<Widget> inPiu = const []}) => BaPaginaAutorizzazioni.senza(
      titolo: _titolo,
      marcatore: 'Impostazioni · Privacy',
      rigaTitolo: 'Autorizzazione a parlare',
      riepilogo: _nonData,
      fraseAscolto: _ascolto,
      fraseDopoRevoca: dopoRevoca,
      azioniInPiu: inPiu,
    );

Widget _indietro() => const BaPillola(testo: 'Indietro', semanticsLabel: 'Indietro', variante: BaVariantePillola.spenta);

Color? _colore(WidgetTester tester, String testo) => tester.widget<Text>(find.text(testo)).style?.color;
double? _taglia(WidgetTester tester, String testo) => tester.widget<Text>(find.text(testo)).style?.fontSize;

void main() {
  group('con l\'autorizzazione (V2)', () {
    testWidgets('titolo, marcatore, riepilogo, le due frasi e «Revoca»', (tester) async {
      await tester.pumpWidget(_app(_con()));
      expect(find.byKey(const ValueKey('titolo')), findsOneWidget);
      expect(find.byType(BaMarcatore), findsOneWidget);
      expect(find.text('Autorizzazione a parlare'), findsOneWidget);
      expect(find.text(_riepilogo), findsOneWidget);
      expect(find.text(_ascolto), findsOneWidget);
      expect(find.text(_registrazione), findsOneWidget);
      expect(find.byType(BaPillola), findsOneWidget);
      expect(find.text('Revoca'), findsOneWidget);
    });

    testWidgets('«Revoca» è a filetto (attiva), mai la pillola chiara: la revoca non si agevola', (tester) async {
      await tester.pumpWidget(_app(_con()));
      final revoca = tester.widget<BaPillola>(find.widgetWithText(BaPillola, 'Revoca'));
      expect(revoca.variante, BaVariantePillola.attiva);
      expect(revoca.variante, isNot(BaVariantePillola.chiara));
      expect(BaAutorizzazioniTokens.revocaConFiletto, isTrue);
    });

    testWidgets('il tocco su «Revoca» chiama onRevoca; senza callback è inattiva', (tester) async {
      var revoche = 0;
      await tester.pumpWidget(_app(_con(onRevoca: () => revoche++)));
      await toccaIlBersaglio(tester, find.text('Revoca'));
      expect(revoche, 1);
      await tester.pumpWidget(_app(_con()));
      expect(tester.widget<BaPillola>(find.widgetWithText(BaPillola, 'Revoca')).onTap, isNull);
    });

    testWidgets('«Revoca» sta in fondo, sotto il testo; le azioni in più (Indietro) sotto di lei', (tester) async {
      await tester.pumpWidget(_app(_con(inPiu: [_indietro()])));
      final fineTesto = tester.getBottomLeft(find.text(_registrazione)).dy;
      final revoca = tester.getRect(find.widgetWithText(BaPillola, 'Revoca'));
      final indietro = tester.getRect(find.widgetWithText(BaPillola, 'Indietro'));
      expect(revoca.top, greaterThan(fineTesto));
      expect(indietro.top, greaterThan(revoca.bottom));
      expect(revoca.height, greaterThanOrEqualTo(BaControlloTokens.areaMinima));
      expect(revoca.bottom + BaControlloTokens.gapCoppia, closeTo(indietro.top, 0.01));
    });

    testWidgets('lo screen reader legge «Revoca» come un pulsante col suo nome', (tester) async {
      final semantica = tester.ensureSemantics();
      await tester.pumpWidget(_app(_con(onRevoca: () {})));
      expect(find.bySemanticsLabel('Revoca'), findsOneWidget);
      semantica.dispose();
    });

    testWidgets('la frase di ascolto è normale; quella della registrazione è piccola', (tester) async {
      await tester.pumpWidget(_app(_con()));
      expect(_taglia(tester, _ascolto), BaTestoTokens.corpo.fontSize);
      expect(_taglia(tester, _registrazione), BaTestoTokens.minore.fontSize);
    });
  });

  group('senza l\'autorizzazione (V3): una frase e nessun tasto', () {
    testWidgets('niente pillole, niente «Revoca», niente invito a darla qui', (tester) async {
      await tester.pumpWidget(_app(_senza()));
      expect(find.byType(BaPillola), findsNothing);
      expect(find.text('Revoca'), findsNothing);
      expect(find.text(_nonData), findsOneWidget);
      expect(find.text(_ascolto), findsOneWidget);
      expect(find.text(_registrazione), findsNothing);
      for (final t in tester.widgetList<Text>(find.byType(Text))) {
        final testo = (t.data ?? '').toLowerCase();
        expect(testo, isNot(contains('dai l')), reason: 'nessun invito a dare l\'autorizzazione dalla pagina');
        expect(testo, isNot(contains('attiva')));
      }
    });

    testWidgets('la frase di ascolto è più piccola e il caso senza tasti non nasconde le azioni in più', (tester) async {
      await tester.pumpWidget(_app(_senza(inPiu: [_indietro()])));
      expect(_taglia(tester, _ascolto), BaTestoTokens.minore.fontSize);
      expect(find.byType(BaPillola), findsOneWidget);
      expect(find.widgetWithText(BaPillola, 'Indietro'), findsOneWidget);
    });
  });

  group('dopo una revoca (R2) e il testo grande', () {
    testWidgets('la frase ferma è in primo piano e non porta nessun tasto per riavere l\'autorizzazione', (tester) async {
      await tester.pumpWidget(_app(_senza(dopoRevoca: "Hai revocato l'autorizzazione.")));
      expect(find.text("Hai revocato l'autorizzazione."), findsOneWidget);
      expect(_colore(tester, "Hai revocato l'autorizzazione."), BaColorTokens.testoPrimo);
      expect(find.byType(BaPillola), findsNothing);
      await tester.pumpWidget(_app(_senza()));
      expect(find.text("Hai revocato l'autorizzazione."), findsNothing);
    });

    testWidgets('a testo 2,0 la pagina scorre e «Revoca» resta raggiungibile e alta almeno quanto l\'area minima', (tester) async {
      await tester.pumpWidget(_app(_con(), testo: 2.0));
      expect(tester.takeException(), isNull);
      expect(tester.getRect(find.widgetWithText(BaPillola, 'Revoca')).height, greaterThanOrEqualTo(BaControlloTokens.areaMinima));
      expect(tester.getRect(find.widgetWithText(BaPillola, 'Revoca')).bottom, lessThanOrEqualTo(800));
    });
  });
}
