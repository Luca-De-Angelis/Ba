import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ba/design_system/barra_azioni.dart';
import 'package:ba/design_system/foglio.dart';
import 'package:ba/design_system/marcatore.dart';
import 'package:ba/design_system/pillola.dart';
import 'package:ba/design_system/tokens.dart';
import 'package:ba/design_system/touchable.dart';
import 'aiuti_tocco.dart';
import 'package:ba/design_system/logo.dart';
import 'package:ba/design_system/presenza.dart';
import 'package:ba/prototipo/pagina_ingresso.dart';
import 'package:ba/prototipo/pagina_io.dart';
import 'package:ba/prototipo/cornice.dart';
import 'package:ba/prototipo/testi.dart';

import 'prototipo_aiuti.dart';

// Il prototipo navigabile (task 024a): dal login alla stanza, «diventa partecipante»,
// le impostazioni con le due conferme. Si prova con i widget, non con un browser.

/// «Diventa partecipante»: avviso, numero, codice, consenso. [azione] è l'ultima.
Future<void> _diventaPartecipante(WidgetTester tester, String azione) async {
  await _sale(tester);
  await _tocca(tester, 'Continua');
  await tester.enterText(
    find
        .descendant(
          of: find.byType(BaFoglio),
          matching: find.byType(EditableText),
        )
        .first,
    '320 000 0000',
  );
  await tester.pump();
  await _tocca(tester, 'Ricevi il codice');
  await tester.enterText(_campoCodice(), '123456');
  await tester.pump();
  await _tocca(tester, 'Conferma');
  await _tocca(tester, azione);
  await _sale(tester);
}

// Gli aiuti comuni stanno in `prototipo_aiuti.dart`.
final _avvia = avvia;
final _tocca = tocca;
final _toccaNelFoglio = nelFoglio;
final _sale = sale;
final _campoCodice = campoCodice;
final _accedi = accedi;
final _pillola = pillolaDi;

void main() {
  group('l\'accesso', () {
    testWidgets(
      'parte dal login: la cornice col prodotto, il pannello fuori, i codici di prova',
      (tester) async {
        await _avvia(tester);
        expect(find.text('La tua email'), findsOneWidget);
        expect(find.text('Strumento'), findsOneWidget);
        expect(
          find.text(
            'codice giusto: 123456 · scaduto: 000000 · altri: sbagliato',
          ),
          findsOneWidget,
        );
        // Il pannello sta fuori dalla cornice.
        final cornice = tester.getRect(find.text('La tua email'));
        final pannello = tester.getRect(find.text('Strumento'));
        expect(pannello.left, greaterThan(cornice.right));
      },
    );

    testWidgets('dal login all\'elenco, da ascoltatore, con tocchi e testo', (
      tester,
    ) async {
      await _avvia(tester);
      await _accedi(tester, passoParlare: false);
      // Dopo il nickname il passo facoltativo (037 G1, D-057): «Non ora» porta all'elenco, in ascolto.
      expect(find.text('Vuoi poter parlare?'), findsOneWidget, reason: 'il passo facoltativo');
      expect(_pillola(tester, 'Verifica il numero ora').variante, BaVariantePillola.chiara, reason: 'alla pari (047): la principale è chiara');
      expect(secondarioDi(tester, 'Non ora').onTap, isNotNull, reason: 'alla pari: «Non ora» è un secondario a filetto (059c), attivo');
      await _tocca(tester, 'Non ora');
      expect(find.text('Cucina di notte'), findsOneWidget);
      expect(find.text('IN ASCOLTO'), findsOneWidget);
      expect(
        find.text('Corridoio lungo'),
        findsNothing,
        reason: 'un privato su invito non si vede da ascoltatore (D-041)',
      );
    });

    testWidgets('l\'email che non sembra giusta dà un errore e non va avanti', (
      tester,
    ) async {
      await _avvia(tester);
      await tester.enterText(find.byType(EditableText).first, 'sara');
      await tester.pump();
      await _tocca(tester, 'Ricevi il codice');
      expect(
        find.text('Questa email non sembra giusta. Controllala e riprova.'),
        findsOneWidget,
      );
      expect(find.text('La tua email'), findsOneWidget);
    });

    testWidgets('il codice: sbagliato, scaduto, nuovo invio con attesa', (
      tester,
    ) async {
      await _avvia(tester);
      await tester.enterText(
        find.byType(EditableText).first,
        'sara.m@example.it',
      );
      await tester.pump();
      await _tocca(tester, 'Ricevi il codice');
      expect(find.text('Mandato a sara.m@example.it.'), findsOneWidget);

      await tester.enterText(_campoCodice(), '481902');
      await tester.pump();
      await _tocca(tester, 'Conferma');
      expect(
        find.text('Il codice non è giusto. Controlla l\'email e riprova.'),
        findsOneWidget,
      );

      await tester.enterText(_campoCodice(), '000000');
      await tester.pump();
      await _tocca(tester, 'Conferma');
      expect(
        find.text('Il codice è scaduto. Te ne mandiamo uno nuovo.'),
        findsOneWidget,
      );
      expect(
        find.text('Mandalo di nuovo'),
        findsNothing,
        reason: 'scaduto: l\'azione che serve è la primaria',
      );

      await _tocca(tester, 'Manda un nuovo codice');
      expect(find.text('Ne puoi chiedere un altro fra poco.'), findsOneWidget);
      expect(
        secondarioDi(tester, 'Mandalo di nuovo').onTap,
        isNull,
        reason: 'in attesa: inattivo, nessun conto alla rovescia',
      );
      expect(_pillola(tester, 'Conferma').onTap, isNull);

      // Scrivere di nuovo finisce l'attesa.
      await tester.enterText(_campoCodice(), '1');
      await tester.pump();
      expect(find.text('Ne puoi chiedere un altro fra poco.'), findsNothing);
    });

    testWidgets(
      'il nickname vuoto dà la frase e l\'azione è inattiva; «Indietro» c\'è in ogni pagina dopo la prima',
      (tester) async {
        await _avvia(tester);
        await tester.enterText(
          find.byType(EditableText).first,
          'sara.m@example.it',
        );
        await tester.pump();
        await _tocca(tester, 'Ricevi il codice');
        expect(find.text('Indietro'), findsOneWidget);
        await tester.enterText(_campoCodice(), '123456');
        await tester.pump();
        await _tocca(tester, 'Conferma');
        expect(find.text('Indietro'), findsOneWidget);
        await _tocca(tester, 'Ho capito');
        expect(find.text('Indietro'), findsOneWidget);
        await _tocca(tester, 'Accetto');
        expect(find.text('Scegli un nickname'), findsOneWidget);
        await tester.enterText(find.byType(EditableText).first, 'S');
        await tester.pump();
        await tester.enterText(find.byType(EditableText).first, '');
        await tester.pump();
        expect(find.text('Scegli un nickname per continuare.'), findsOneWidget);
        expect(_pillola(tester, 'Continua').onTap, isNull);
        await _tocca(tester, 'Indietro');
        expect(find.text('Termini e privacy'), findsOneWidget);
      },
    );
  });

  group('l\'elenco e la stanza', () {
    testWidgets(
      'le righe nei loro stati; il tocco porta nella stanza come pubblico',
      (tester) async {
        await _avvia(tester);
        await _accedi(tester);
        final righe = schedeDen(tester);
        expect(righe.map((r) => r.nome), [
          'Cucina di notte',
          'Fra due turni',
          'Radio insonni',
          'Tavolo lungo',
          'Serra',
          'Famiglia',
        ]);
        // Il palco vuoto è «spento» (la scheda non ha sagome): solo «Radio insonni».
        expect(righe.map((r) => r.sagome.isEmpty), [false, false, true, false, false, false]);
        await _tocca(tester, 'Cucina di notte');
        expect(find.text('Sali sul palco'), findsOneWidget);
        expect(find.text('5 SUL PALCO'), findsOneWidget);
        expect(find.text('IN CORSO'), findsOneWidget, reason: '050: il marcatore «in corso», parola e punto');
        expect(tester.widget<Text>(find.text('Cucina di notte')).style!.fontSize, BaTestoTokens.titoloStanza.fontSize, reason: '050: il titolo della stanza a 36');
        expect(find.text('SEI IN ASCOLTO'), findsOneWidget);
        expect(find.text('Salirai a microfono spento.'), findsOneWidget);
        expect(find.text('Esci'), findsOneWidget);
      },
    );

    testWidgets('«Esci» torna all\'elenco; il palco vuoto invita', (
      tester,
    ) async {
      await _avvia(tester);
      await _accedi(tester);
      await _tocca(tester, 'Radio insonni');
      expect(find.text('Il palco è libero.'), findsOneWidget);
      await _tocca(tester, 'Esci');
      expect(find.text('Cucina di notte'), findsOneWidget);
      expect(find.text('Sali sul palco'), findsNothing);
    });

    testWidgets(
      'da ascoltatore «Sali sul palco» apre i quattro passi e si sale a microfono spento',
      (tester) async {
        await _avvia(tester);
        await _accedi(tester);
        await _tocca(tester, 'Cucina di notte');
        await _tocca(tester, 'Sali sul palco');
        expect(find.text('Vuoi salire sul palco?'), findsOneWidget);
        await _diventaPartecipante(tester, 'Acconsento e salgo');
        expect(find.byType(BaFoglio), findsNothing);
        expect(
          find.text('Accendi il microfono'),
          findsOneWidget,
          reason: 'si sale a microfono spento (D-007)',
        );
        expect(find.text('6 SUL PALCO'), findsOneWidget);
        expect(find.text('TU · MICROFONO SPENTO'), findsOneWidget);
      },
    );

    testWidgets('il microfono si accende e si spegne; si scende dal palco', (
      tester,
    ) async {
      await _avvia(tester);
      await _accedi(tester);
      await _tocca(tester, 'Cucina di notte');
      await _tocca(tester, 'Sali sul palco');
      await _diventaPartecipante(tester, 'Acconsento e salgo');
      await _tocca(tester, 'Accendi il microfono');
      expect(find.text('Spegni il microfono'), findsOneWidget);
      expect(find.text('TU · MICROFONO ACCESO'), findsOneWidget);
      await _tocca(tester, 'Spegni il microfono');
      expect(find.text('Accendi il microfono'), findsOneWidget);
      await _tocca(tester, 'Scendi dal palco');
      expect(find.text('Sali sul palco'), findsOneWidget);
      expect(find.text('5 SUL PALCO'), findsOneWidget);
    });

    testWidgets('da partecipante si sale subito, sempre a microfono spento', (
      tester,
    ) async {
      await _avvia(tester);
      await _accedi(tester);
      await _tocca(tester, 'Cucina di notte');
      await _tocca(tester, 'Sali sul palco');
      await _diventaPartecipante(tester, 'Acconsento e salgo');
      await _tocca(tester, 'Esci');
      expect(find.text('PUOI PARLARE'), findsOneWidget);
      expect(
        find.text('Corridoio lungo'),
        findsOneWidget,
        reason: 'un partecipante vede il privato su invito',
      );
      await _tocca(tester, 'Fra due turni');
      await _tocca(tester, 'Sali sul palco');
      expect(
        find.byType(BaFoglio),
        findsNothing,
        reason: 'il consenso è già dato',
      );
      expect(find.text('Accendi il microfono'), findsOneWidget);
    });

    testWidgets(
      '«Altro» raccoglie le azioni oltre le tre e porta alle impostazioni',
      (tester) async {
        await _avvia(tester);
        await _accedi(tester);
        await _tocca(tester, 'Cucina di notte');
        await _tocca(tester, 'Sali sul palco');
        await _diventaPartecipante(tester, 'Acconsento e salgo');
        expect(find.byType(BaBarraAzioni), findsOneWidget);
        final semantica = tester.ensureSemantics();
        await tester.tap(find.bySemanticsLabel('Altro'));
        await tester.pump();
        await _sale(tester);
        expect(find.byType(BaFoglio), findsOneWidget);
        await _toccaNelFoglio(tester, 'Impostazioni');
        semantica.dispose();
        expect(find.text('Persone bloccate'), findsOneWidget);
        expect(find.text('Indietro'), findsNothing, reason: '060c: B1 è la radice della scheda «Io», non ha «Indietro»');
        await tornaAllaHome(tester);
        expect(find.text('Persone bloccate'), findsNothing, reason: '«Home» lascia le impostazioni');
        expect(find.text('Cucina di notte'), findsOneWidget, reason: 'e porta alla home');
      },
    );

    Finder presenza(String iniziali) => find.byWidgetPredicate(
      (w) => w is BaPresenza && w.iniziali == iniziali,
    );

    testWidgets(
      '«Blocca» dalla scheda: la scheda si chiude, la persona sul palco ha il glifo «bloccata» e sta fra le bloccate; «Sblocca» la ripristina',
      (tester) async {
        await _avvia(tester);
        await _accedi(tester);
        await _tocca(tester, 'Cucina di notte');
        expect(tester.widget<BaPresenza>(presenza('MB')).bloccata, isFalse);

        await tester.tap(presenza('MB'));
        await tester.pump();
        await _sale(tester);
        expect(
          find.byType(BaFoglio),
          findsOneWidget,
          reason: 'la scheda di Marta B.',
        );
        await _toccaNelFoglio(tester, 'Blocca');
        await _sale(tester);
        expect(
          find.byType(BaFoglio),
          findsNothing,
          reason: 'la scheda si chiude',
        );
        expect(
          tester.widget<BaPresenza>(presenza('MB')).bloccata,
          isTrue,
          reason: 'il glifo «bloccata» sul palco',
        );
        expect(
          tester.widget<BaPresenza>(presenza('SL')).bloccata,
          isFalse,
          reason: 'solo lei',
        );

        await _tocca(tester, 'Esci');
        await _tocca(tester, 'Io');
        expect(find.text('4 persone'), findsOneWidget);
        await _tocca(tester, 'Persone bloccate');
        expect(find.text('Marta B.'), findsOneWidget);

        await tester.tap(find.widgetWithText(BaPillola, 'Sblocca').last);
        await tester.pump();
        await _tocca(tester, 'Indietro');
        await tornaAllaHome(tester);
        await _tocca(tester, 'Cucina di notte');
        expect(
          tester.widget<BaPresenza>(presenza('MB')).bloccata,
          isFalse,
          reason: '«Sblocca» la ripristina',
        );
      },
    );

    testWidgets(
      '«Impostazioni» e «Persone bloccate» stanno dentro «Altro» per tutti i ruoli: ascoltatore e partecipante, in ascolto e sul palco',
      (tester) async {
        final semantica = tester.ensureSemantics();
        Finder nellaBarra(String testo) => find.descendant(
          of: find.byType(BaBarraAzioni),
          matching: find.text(testo),
        );

        Future<void> controllaAltro() async {
          // Nessuna delle due è una pillola della barra: stanno in «Altro» (`inAltro`, task 034).
          expect(nellaBarra('Impostazioni'), findsNothing);
          expect(nellaBarra('Persone bloccate'), findsNothing);
          expect(find.bySemanticsLabel('Altro'), findsOneWidget);
          await tester.tap(find.bySemanticsLabel('Altro'));
          await tester.pump();
          await _sale(tester);
          expect(
            find.descendant(
              of: find.byType(BaFoglio),
              matching: find.text('Impostazioni'),
            ),
            findsOneWidget,
          );
          expect(
            find.descendant(
              of: find.byType(BaFoglio),
              matching: find.text('Persone bloccate'),
            ),
            findsOneWidget,
          );
          await _toccaNelFoglio(tester, 'Chiudi');
          await _sale(tester);
        }

        await _avvia(tester);
        await _accedi(tester);
        await _tocca(tester, 'Cucina di notte');

        // Ascoltatore, in ascolto: «Sali sul palco», «Esci» e «Altro» (015 e 027).
        expect(nellaBarra('Sali sul palco'), findsOneWidget);
        expect(nellaBarra('Esci'), findsOneWidget);
        expect(pillolaDi(tester, 'Sali sul palco').variante, BaVariantePillola.chiara, reason: '049 (D-063): «Sali sul palco» nella barra è sempre chiara');
        expect(pillolaDi(tester, 'Esci').variante, BaVariantePillola.spenta, reason: '049: la secondaria della barra è spenta');
        expect(
          find
              .byType(BaPillola)
              .evaluate()
              .where(
                (e) => find
                    .descendant(
                      of: find.byType(BaBarraAzioni),
                      matching: find.byWidget(e.widget),
                    )
                    .evaluate()
                    .isNotEmpty,
              )
              .length,
          2,
          reason: 'due pillole e «Altro»',
        );
        await controllaAltro();

        // «Altro» porta alle impostazioni, e «Indietro» riporta alla stanza.
        await tester.tap(find.bySemanticsLabel('Altro'));
        await tester.pump();
        await _sale(tester);
        await _toccaNelFoglio(tester, 'Impostazioni');
        expect(find.text('Lingua'), findsOneWidget);
        expect(find.text('Indietro'), findsNothing, reason: '060c: B1 non ha «Indietro»');
        await tornaAllaHome(tester);
        await _tocca(tester, 'Cucina di notte');
        expect(find.text('Sali sul palco'), findsOneWidget);

        // Partecipante, sul palco: «Microfono», «Scendi dal palco», «Esci» e «Altro».
        await _tocca(tester, 'Sali sul palco');
        await _diventaPartecipante(tester, 'Acconsento e salgo');
        expect(nellaBarra('Accendi il microfono'), findsOneWidget);
        expect(nellaBarra('Scendi dal palco'), findsOneWidget);
        await controllaAltro();

        // Partecipante, in ascolto in un'altra stanza: «Altro» c'è ancora.
        await _tocca(tester, 'Esci');
        await _tocca(tester, 'Fra due turni');
        await controllaAltro();
        semantica.dispose();
      },
    );
  });

  group('le impostazioni', () {
    Future<void> alleImpostazioni(WidgetTester tester) async {
      await _avvia(tester);
      await _accedi(tester);
      await _tocca(tester, 'Io');
    }

    testWidgets('in ascolto la riga «Parlare» è una frase ferma e «Privacy e autorizzazioni» dice che non l\'hai data (037 N3, V3)', (
      tester,
    ) async {
      await alleImpostazioni(tester);
      expect(find.text('Parlare'), findsOneWidget);
      expect(
        find.text('Per parlare ti serve l\'autorizzazione: la dai quando sali sul palco.'),
        findsOneWidget,
        reason: 'senza «ascoltatore» né «partecipante»',
      );
      expect(find.text('Privacy e autorizzazioni'), findsOneWidget);
      expect(find.text("Torna all'ascolto"), findsNothing);
      expect(find.text('3 persone'), findsOneWidget);
      expect(find.text('Italiano'), findsOneWidget);
      expect(find.text('Consentito'), findsOneWidget);
      // 060c: il valore sta a destra dell'etichetta e allineato al bordo destro; il titolo resta fermo mentre la lista scorre.
      expect(tester.getRect(find.text('Italiano')).left, greaterThan(tester.getRect(find.text('Lingua')).right), reason: 'valore a destra');
      expect(tester.getRect(find.text('Italiano')).right, closeTo(tester.getRect(find.text('Consentito')).right, 0.5), reason: 'i valori sono allineati a destra');
      expect(
        tester.getRect(find.text('3 persone')).right,
        lessThan(tester.getRect(find.text('Italiano')).right),
        reason: 'la freccia «›» è in fondo a destra, dopo il valore: il valore si ferma prima',
      );
      final yTitolo = tester.getTopLeft(find.text('Impostazioni').first).dy;
      await tester.drag(find.descendant(of: find.byType(PaginaIo), matching: find.byType(SingleChildScrollView)).first, const Offset(0, -300));
      await tester.pump();
      expect(tester.getTopLeft(find.text('Impostazioni').first).dy, yTitolo, reason: 'il titolo resta fermo in alto, scorre solo la lista');
      await tester.drag(find.descendant(of: find.byType(PaginaIo), matching: find.byType(SingleChildScrollView)).first, const Offset(0, 300));
      await tester.pump();
      await _tocca(tester, 'Privacy e autorizzazioni');
      expect(find.text('Non l\'hai data. La dai quando vuoi parlare.'), findsOneWidget, reason: 'V3');
      expect(find.text('Revoca'), findsNothing, reason: 'senza autorizzazione nessun tasto');
    });

    testWidgets(
      'la revoca ha un solo passo di conferma e poi la riga torna una frase ferma (037 R1–R2, N3, N4)',
      (tester) async {
        await _avvia(tester);
        await _accedi(tester);
        await _tocca(tester, 'Cucina di notte');
        await _tocca(tester, 'Sali sul palco');
        await _diventaPartecipante(tester, 'Acconsento e salgo');
        await _tocca(tester, 'Esci');
        await _tocca(tester, 'Io');
        expect(find.text('Parlare'), findsOneWidget);
        expect(
          find.text('Puoi parlare. Se ascolti soltanto, non registriamo niente.'),
          findsOneWidget,
          reason: 'N4: la revoca non è qui, non è in evidenza',
        );
        expect(find.text('Revoca'), findsNothing, reason: 'la revoca non si agevola: sta in «Privacy e autorizzazioni»');
        expect(find.text("Torna all'ascolto"), findsNothing);

        await _tocca(tester, 'Privacy e autorizzazioni');
        expect(
          find.text('Concessa il 12 novembre 2026, con il numero +39 ••• ••• 0000.'),
          findsOneWidget,
          reason: 'V2: cosa, quando e con quale numero',
        );
        expect(
          find.widgetWithText(BaPillola, 'Revoca'),
          findsNothing,
          reason: 'a filetto (060c: Indietro è la chiara), mai la pillola chiara',
        );
        await _tocca(tester, 'Revoca');
        expect(find.text('Revocare l\'autorizzazione?'), findsOneWidget, reason: 'R1: l\'unico passo');
        expect(_pillola(tester, 'Non ora').variante, BaVariantePillola.chiara, reason: 'R1 (047): «Non ora» è la chiara');
        expect(secondarioDi(tester, 'Revoca l\'autorizzazione').onTap, isNotNull, reason: 'R1 (047, 060c): la revoca è il filetto');
        await _tocca(tester, 'Non ora');
        expect(statoDi(tester).haAutorizzazione, isTrue, reason: '«Non ora» non cambia niente');
        expect(
          find.text('Concessa il 12 novembre 2026, con il numero +39 ••• ••• 0000.'),
          findsOneWidget,
          reason: 'si torna alla pagina com\'era',
        );

        await _tocca(tester, 'Revoca');
        await _tocca(tester, 'Revoca l\'autorizzazione');
        expect(statoDi(tester).haAutorizzazione, isFalse, reason: 'un solo tocco: nessuna seconda conferma');
        expect(find.text('Confermi?'), findsNothing, reason: 'le due conferme di prima non ci sono più');
        expect(find.text('Hai revocato l\'autorizzazione.'), findsOneWidget, reason: 'R2: la frase ferma');
        expect(find.text('Non l\'hai data. La dai quando vuoi parlare.'), findsOneWidget, reason: 'R2: senza autorizzazione');
        expect(find.text('Revoca'), findsNothing, reason: 'nessun tasto per riaverla qui');

        await _tocca(tester, 'Indietro');
        expect(
          find.text('Per parlare ti serve l\'autorizzazione: la dai quando sali sul palco.'),
          findsOneWidget,
          reason: 'N3: la riga è di nuovo la frase di chi non ha l\'autorizzazione',
        );
        await tornaAllaHome(tester);
        expect(find.text('IN ASCOLTO'), findsOneWidget, reason: 'l\'elenco dice «IN ASCOLTO»');
      },
    );

    testWidgets('«Persone bloccate»: «Sblocca» dà «✓ Sblocco fatto» e la riga resta finché si lascia la pagina (041, A121)', (
      tester,
    ) async {
      await alleImpostazioni(tester);
      await _tocca(tester, 'Persone bloccate');
      expect(find.text('Dario V.'), findsOneWidget);
      expect(find.text('in aprile'), findsOneWidget, reason: 'la data approssimata, non un timestamp');
      expect(
        find.text('Chi blocchi non ti trova e non ti invita. Puoi sbloccare quando vuoi.'),
        findsOneWidget,
        reason: 'l introduzione del 041 (060c, decisione di Luca): una sola',
      );
      expect(find.textContaining('Non le senti in nessun DEN'), findsNothing, reason: '060c: la frase di Fase 2 (042, A127) non c\'è più; vedi aperte.md');
      // 043, A133: l'introduzione sta sotto il titolo e sopra il marcatore e le righe (come in Fase 2 5d), non in fondo.
      final titolo = tester.getRect(find.text('Persone bloccate'));
      final intro = tester.getRect(find.text('Chi blocchi non ti trova e non ti invita. Puoi sbloccare quando vuoi.'));
      final marcatore = tester.getRect(find.byType(BaMarcatore));
      final prima = tester.getRect(find.text('Dario V.'));
      expect(intro.top, greaterThanOrEqualTo(titolo.bottom), reason: 'sotto il titolo');
      expect(marcatore.top, greaterThanOrEqualTo(intro.bottom), reason: 'sopra il marcatore «bloccate da te»');
      expect(prima.top, greaterThanOrEqualTo(intro.bottom), reason: 'sopra la prima riga');
      expect(find.bySemanticsLabel('Sblocca Dario V.'), findsOneWidget, reason: "l'azione ha il nome della persona");
      // Un solo tocco: prima ce n'erano due, e il primo cadeva quando la pagina ignorava i tocchi (task 040c).
      await _tocca(tester, 'Sblocca');
      await tester.pump();
      expect(find.text('✓ Sblocco fatto'), findsOneWidget, reason: 'senza contorno, una parola');
      expect(find.text('Dario V.'), findsOneWidget, reason: 'la riga resta finché si lascia la pagina');
      expect(find.text('Giulio R.'), findsOneWidget);
      await tester.pump(const Duration(seconds: 60));
      expect(find.text('✓ Sblocco fatto'), findsOneWidget, reason: 'nessun timer la toglie');
      await _tocca(tester, 'Indietro');
      expect(find.text('2 persone'), findsOneWidget, reason: 'sbloccata davvero: il conto scende');
      // Alla riapertura la riga non c'è più.
      await _tocca(tester, 'Persone bloccate');
      expect(find.text('Dario V.'), findsNothing);
      expect(find.text('Giulio R.'), findsOneWidget);
      expect(find.text('✓ Sblocco fatto'), findsNothing);
    });

    testWidgets('«Persone bloccate»: sbloccate tutte, alla riapertura la pagina dice «Non hai bloccato nessuno.» (041)', (
      tester,
    ) async {
      await alleImpostazioni(tester);
      await _tocca(tester, 'Persone bloccate');
      for (var i = 0; i < 3; i++) {
        await _tocca(tester, 'Sblocca');
        await tester.pump();
      }
      expect(find.text('✓ Sblocco fatto'), findsNWidgets(3));
      expect(find.text('Non hai bloccato nessuno.'), findsNothing, reason: 'finché si resta, le righe restano');
      await _tocca(tester, 'Indietro');
      expect(find.text('0 persone'), findsOneWidget);
      await _tocca(tester, 'Persone bloccate');
      expect(find.text('Non hai bloccato nessuno.'), findsOneWidget);
      expect(find.textContaining('Restano finché non le sblocchi.'), findsNothing);
      expect(find.textContaining('Chi blocchi non ti trova'), findsNothing, reason: '043, A133: a lista vuota l’introduzione non c’è');
      expect(find.byType(BaMarcatore), findsNothing, reason: 'resta solo la frase della lista vuota');
    });

    testWidgets('«Persone bloccate» a testo 2,0: titolo e introduzione scorrono con la lista, non sono ancorati (043, A133)', (tester) async {
      await alleImpostazioni(tester);
      await _tocca(tester, 'Persone bloccate');
      await _tocca(tester, 'Testo 1,0');
      const frase = 'Chi blocchi non ti trova e non ti invita. Puoi sbloccare quando vuoi.';
      expect(find.text(frase), findsOneWidget);
      // Titolo e introduzione stanno dentro lo scorrimento della pagina (lo stesso delle righe), le azioni in basso no: una vista
      // di scorrimento in più sopra il titolo e l'introduzione che sopra «Indietro» (l'altra, comune, è quella della cornice).
      int scorrimenti(Finder f) => find.ancestor(of: f, matching: find.byType(SingleChildScrollView)).evaluate().length;
      expect(scorrimenti(find.text(frase)), scorrimenti(find.text('Indietro')) + 1, reason: 'l’introduzione scorre con la lista');
      expect(scorrimenti(find.text('Persone bloccate')), scorrimenti(find.text('Indietro')) + 1, reason: 'il titolo scorre con la lista');
      final prima = tester.getRect(find.text(frase)).top;
      await tester.drag(find.byType(SingleChildScrollView).first, const Offset(0, -150));
      await tester.pump();
      expect(tester.getRect(find.text(frase)).top, lessThan(prima), reason: 'scorre con la lista: a 2,0 non è sticky');
    });

    testWidgets('«Esci da BA» chiede conferma (060c): «Non ora» resta, «Esci da BA» riporta al login', (tester) async {
      await alleImpostazioni(tester);
      await _tocca(tester, 'Esci da BA');
      await sale(tester);
      expect(find.byType(BaFoglio), findsOneWidget, reason: 'il tocco apre il foglio, non esce subito');
      expect(inFoglio(T.esciTitolo), findsOneWidget);
      expect(
        tester.widget<Text>(inFoglio(T.esciTitolo)).style?.fontSize,
        BaTestoTokens.titoloScheda.fontSize,
        reason: 'titolo a 24 (titoloScheda)',
      );
      expect(inFoglio(T.esciFrase), findsOneWidget, reason: 'la frase approvata');
      principaleESecondario(tester, T.nonOra, T.esciDaBa, variante: BaVariantePillola.chiara);
      await nelFoglio(tester, T.nonOra);
      await sale(tester);
      expect(find.byType(BaFoglio), findsNothing, reason: '«Non ora» chiude il foglio');
      expect(find.text(T.impostazioniTitolo), findsOneWidget, reason: 'e si resta nelle Impostazioni');
      await _tocca(tester, 'Esci da BA');
      await sale(tester);
      await nelFoglio(tester, T.esciDaBa);
      expect(find.text('La tua email'), findsOneWidget, reason: '«Esci da BA» porta ad A1');
    });
  });

  group('«Crea un DEN»', () {
    testWidgets(
      'da ascoltatore apre «Per creare un DEN serve l\'autorizzazione a parlare», poi i passi della creazione',
      (tester) async {
        await _avvia(tester);
        await _accedi(tester);
        await _tocca(tester, 'Crea un DEN');
        expect(
          find.text('Per creare un DEN serve l\'autorizzazione a parlare'),
          findsOneWidget,
        );
        await _diventaPartecipante(tester, 'Acconsento e continuo');
        // L'autorizzazione è data e, dal 024b, il foglio dei passi della creazione si apre subito dopo.
        expect(find.text('PUOI PARLARE'), findsOneWidget);
        expect(find.text('Che DEN vuoi creare?'), findsOneWidget);
      },
    );

    testWidgets(
      'da partecipante «Crea un DEN» è attivo e apre i passi della creazione (024b)',
      (tester) async {
        await _avvia(tester);
        await _accedi(tester);
        await _tocca(tester, 'Crea un DEN');
        await _diventaPartecipante(tester, 'Acconsento e continuo');
        await _toccaNelFoglio(tester, 'Non ora');
        await _sale(tester);
        expect(tester.widgetList<BaTouchable>(find.byType(BaTouchable)).firstWhere((t) => t.semanticsLabel == 'Crea un DEN').onTap, isNotNull);
      },
    );
  });

  group('lo strumento', () {
    testWidgets('«Torna all\'inizio» riparte dal login', (tester) async {
      await _avvia(tester);
      await _accedi(tester);
      expect(find.text('Cucina di notte'), findsOneWidget);
      await _tocca(tester, 'Torna all\'inizio');
      expect(find.text('La tua email'), findsOneWidget);
    });

    testWidgets(
      'il testo 2,0 e la larghezza 744 si leggono dentro la cornice, non fuori',
      (tester) async {
        await _avvia(tester, altezza: 1300);
        await _tocca(tester, 'Testo 1,0');
        await _tocca(tester, 'Larghezza 360');
        expect(find.text('Testo 2,0'), findsOneWidget);
        expect(find.text('Larghezza 744'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );
  });

  group('focus e nome delle pagine', () {
    testWidgets('il prototipo vero parte dalla splash e, a fine corsa, il login prende il focus (052c)', (tester) async {
      final semantica = tester.ensureSemantics();
      tester.view.physicalSize = const Size(1500, 1000);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(const PrototipoApp());
      await tester.pump();
      expect(find.text('La tua email'), findsNothing, reason: 'all\'avvio c\'è la splash, non il login');
      expect(find.bySemanticsLabel('BA'), findsWidgets);
      await tester.pump(const Duration(milliseconds: 1181));
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.text('La tua email'), findsOneWidget, reason: 'dopo circa 1,5 s c\'è il login');
      expect(Focus.of(tester.element(find.text('La tua email'))).hasPrimaryFocus, isTrue, reason: 'il focus va al primo elemento del login');
      expect(tester.takeException(), isNull);
      semantica.dispose();
    });

    testWidgets(
      'al cambio di pagina il titolo della pagina nuova prende il focus ed è un\'intestazione',
      (tester) async {
        final semantica = tester.ensureSemantics();
        await _avvia(tester);
        expect(
          Focus.of(tester.element(find.text('La tua email'))).hasPrimaryFocus,
          isTrue,
        );
        await tester.enterText(
          find.byType(EditableText).first,
          'sara.m@example.it',
        );
        await tester.pump();
        await _tocca(tester, 'Ricevi il codice');
        await tester.pump();
        expect(
          Focus.of(tester.element(find.text('Il codice'))).hasPrimaryFocus,
          isTrue,
        );
        expect(
          tester
              .getSemantics(find.bySemanticsLabel('Il codice').first)
              .flagsCollection
              .isHeader,
          isTrue,
        );
        semantica.dispose();
      },
    );

    testWidgets('ogni pagina ha un nome per lo screen reader', (tester) async {
      final semantica = tester.ensureSemantics();
      await _avvia(tester);
      bool haNome(String nome) => find.byType(Semantics).evaluate().any((e) {
        final p = (e.widget as Semantics).properties;
        return p.namesRoute == true && p.label == nome;
      });
      expect(haNome('Accesso: email'), isTrue);
      await _accedi(tester);
      expect(haNome('Elenco dei DEN'), isTrue);
      await _tocca(tester, 'Cucina di notte');
      expect(haNome('Cucina di notte'), isTrue);
      semantica.dispose();
    });
  });

  group('a testo 2,0 e a 744 nulla si taglia', () {
    testWidgets(
      'sul palco a testo 2,0 la stanza con la barra a tre posti e «Altro» non sborda',
      (tester) async {
        await _avvia(tester);
        await _accedi(tester);
        await _tocca(tester, 'Cucina di notte');
        await _tocca(tester, 'Sali sul palco');
        await _diventaPartecipante(tester, 'Acconsento e salgo');
        await _tocca(tester, 'Testo 1,0');
        expect(find.text('Testo 2,0'), findsOneWidget);
        expect(tester.takeException(), isNull);
        expect(find.text('Scendi dal palco'), findsOneWidget);
      },
    );

    for (final (nome, larghezza, altezza) in [
      ('360 a 2,0', 1500.0, 1000.0),
      ('744', 1500.0, 1400.0),
    ]) {
      testWidgets('le pagine a $nome', (tester) async {
        await _avvia(tester, larghezza: larghezza, altezza: altezza);
        await _tocca(tester, 'Testo 1,0');
        if (nome == '744') {
          await _tocca(tester, 'Testo 2,0');
          await _tocca(tester, 'Larghezza 360');
        }
        expect(tester.takeException(), isNull);
        await _accedi(tester);
        expect(tester.takeException(), isNull);
        await _tocca(tester, 'Cucina di notte');
        expect(tester.takeException(), isNull);
        await _tocca(tester, 'Sali sul palco');
        await _sale(tester);
        expect(tester.takeException(), isNull);
        // Le azioni del foglio restano dentro la cornice.
        for (final p in tester.widgetList<BaPillola>(
          find.descendant(
            of: find.byType(BaFoglio),
            matching: find.byType(BaPillola),
          ),
        )) {
          expect(
            tester.getRect(find.byWidget(p)).bottom,
            lessThanOrEqualTo(altezza),
          );
        }
      });
    }
  });

  group('nessun timer, nessun Material, nessuna dipendenza', () {
    final file = [
      for (final f in Directory(
        'lib/prototipo',
      ).listSync(recursive: true).whereType<File>())
        if (f.path.endsWith('.dart')) f,
    ];

    test('ci sono i file del prototipo', () {
      expect(file.length, greaterThanOrEqualTo(10));
    });

    test('nessun Timer, nessun Future.delayed, nessun conto alla rovescia', () {
      for (final f in file) {
        final s = f.readAsStringSync();
        // Si guarda il codice, non i commenti che dicono che non ci sono.
        final codice = s
            .split('\n')
            .where((r) => !r.trimLeft().startsWith('//'))
            .join('\n');
        expect(codice, isNot(contains('Timer')), reason: f.path);
        expect(codice, isNot(contains('Future.delayed')), reason: f.path);
        expect(codice, isNot(contains('Stopwatch')), reason: f.path);
        expect(codice, isNot(contains('DateTime.now')), reason: f.path);
      }
    });

    // Nessuna schermata mostra o lascia dedurre che una persona è «online» o «in un DEN» senza il suo
    // consenso (task 024c, 030). Le due parole possono comparire SOLO nelle costanti di `testi.dart`
    // che contengono le frasi rassicuranti del 030 (C2 e C5, più C4 che dice «Non vede se sei online»),
    // elencate qui: ogni altra occorrenza nel sorgente di `lib/prototipo/`, commenti compresi, fa
    // fallire il test. «in un DEN pubblico» non conta: è la regola del richiamo («un avviso quando
    // entri in un DEN pubblico»), non il luogo in cui una persona si trova.
    test(
      '«online» e «in un DEN» solo nelle due frasi rassicuranti del 030',
      () {
        const eccezioni = [
          'Nessuno sa che sei online o in un DEN se non lo scegli tu.',
          'Non vedi quando queste persone sono online.',
          'Non vede se sei online. Puoi toglierlo quando vuoi.',
          // 024d: la terza frase del foglio di conferma di «Disponibile a chiacchierare» dice che cosa succede
          // quando si entra in una stanza (la regola, non il luogo in cui una persona si trova).
          'Si spegne con un tocco, e da solo quando entri in un DEN.',
        ];
        for (final f in file) {
          for (final r in f.readAsLinesSync()) {
            final minuscolo = r.toLowerCase();
            if (!minuscolo.contains('online') &&
                !RegExp(r'in un den(?! pubblico)').hasMatch(minuscolo))
            {
              continue;
            }
            final ammessa =
                f.path.endsWith('testi.dart') && eccezioni.any(r.contains);
            expect(ammessa, isTrue, reason: '${f.path}: $r');
          }
        }
      },
    );

    test(
      'nessun Material, nessun Cupertino e nessun import oltre widgets.dart',
      () {
        for (final f in file) {
          final importi = [
            for (final r in f.readAsLinesSync())
              if (r.startsWith('import ')) r,
          ];
          for (final r in importi) {
            final ammesso =
                r.contains("'package:flutter/widgets.dart'") ||
                r.contains("'../design_system/") ||
                RegExp(r"^import '[a-z_]+\.dart';$").hasMatch(r);
            expect(ammesso, isTrue, reason: '${f.path}: $r');
          }
        }
      },
    );

    test('nessuna dipendenza della galleria né dell\'l10n', () {
      for (final f in file) {
        final s = f.readAsStringSync();
        expect(s, isNot(contains('galleria/')), reason: f.path);
        expect(s, isNot(contains('AppLocalizations')), reason: f.path);
      }
    });
  });

  group('lo stile Sipario dell\'ingresso (059c)', () {
    testWidgets('A1: il logo è 64 dp, il punto d\'aggancio «Continua con…» non c\'è', (tester) async {
      await _avvia(tester);
      expect(find.text('La tua email'), findsOneWidget);
      expect(tester.getSize(find.byType(BaLogo).first), const Size(IngressoValori.logo, IngressoValori.logo));
      expect(find.textContaining('Continua con'), findsNothing, reason: 'tolto su richiesta di Luca (059)');
      expect(find.textContaining('punto di aggancio'), findsNothing);
    });

    testWidgets('A7: il foglio ha il titolo a 24, l\'avviso ridotto e, nel codice, le azioni in colonna: Conferma, Mandalo di nuovo, Indietro, Non ora', (tester) async {
      await _avvia(tester);
      await _accedi(tester);
      await _tocca(tester, 'Cucina di notte');
      await _tocca(tester, 'Sali sul palco');
      await _sale(tester);
      expect(tester.widget<Text>(find.descendant(of: find.byType(BaFoglio), matching: find.text('Vuoi salire sul palco?'))).style!.fontSize, BaTestoTokens.titoloScheda.fontSize, reason: 'il titolo del foglio è titoloScheda (24)');
      expect(find.descendant(of: find.byType(BaFoglio), matching: find.text('Se ascolti soltanto, non registriamo niente.')), findsOneWidget);
      expect(find.descendant(of: find.byType(BaFoglio), matching: find.textContaining('Mentre parli')), findsNothing);
      expect(find.descendant(of: find.byType(BaFoglio), matching: find.textContaining('Nessuna conversazione')), findsNothing);
      await _tocca(tester, 'Continua');
      await tester.enterText(find.descendant(of: find.byType(BaFoglio), matching: find.byType(EditableText)).first, '320 000 0000');
      await tester.pump();
      await _toccaNelFoglio(tester, 'Ricevi il codice');
      double alto(String t) => tester.getTopLeft(find.descendant(of: find.byType(BaFoglio), matching: find.text(t))).dy;
      expect(alto('Conferma'), lessThan(alto('Mandalo di nuovo')));
      expect(alto('Mandalo di nuovo'), lessThan(alto('Indietro')));
      expect(alto('Indietro'), lessThan(alto('Non ora')));
      expect(find.descendant(of: find.byType(BaFoglio), matching: find.widgetWithText(SecondarioIngresso, 'Mandalo di nuovo')), findsOneWidget, reason: 'è un secondario in colonna, non una riga nel corpo');
      await tester.enterText(_campoCodice(), '000000');
      await tester.pump();
      await _toccaNelFoglio(tester, 'Conferma');
      expect(find.text('Mandalo di nuovo'), findsNothing, reason: 'scaduto: l\'azione che serve è la primaria');
    });

    testWidgets('a 2,0 su 360 × 640 i secondari stanno in colonna sotto la chiara, tutti uguali, e si raggiungono scorrendo', (tester) async {
      tester.view.physicalSize = const Size(360, 640);
      tester.view.devicePixelRatio = 1;
      tester.platformDispatcher.textScaleFactorTestValue = 2.0;
      addTearDown(() {
        tester.view.reset();
        tester.platformDispatcher.clearTextScaleFactorTestValue();
      });
      final toccati = <String>[];
      await tester.pumpWidget(WidgetsApp(
        color: BaColorTokens.fondoApp,
        pageRouteBuilder: <R>(settings, builder) =>
            PageRouteBuilder<R>(settings: settings, pageBuilder: (context, _, _) => builder(context)),
        home: PaginaIngresso(
          nome: 'prova',
          titolo: 'Il codice',
          corpo: [for (var i = 0; i < 6; i++) FraseIngresso('Una frase di prova numero ${i + 1}, abbastanza lunga da andare a capo.')],
          azioni: [
            BaPillola(testo: 'Conferma', semanticsLabel: 'Conferma', variante: BaVariantePillola.chiara, onTap: () => toccati.add('Conferma')),
            SecondarioIngresso(testo: 'Mandalo di nuovo', semanticsLabel: 'Mandalo di nuovo', onTap: () => toccati.add('Mandalo di nuovo')),
            SecondarioIngresso(testo: 'Indietro', semanticsLabel: 'Indietro', onTap: () => toccati.add('Indietro')),
            const SecondarioIngresso(testo: 'Inattivo', semanticsLabel: 'Inattivo'),
          ],
        ),
      ));
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
      final conferma = tester.getRect(find.widgetWithText(BaPillola, 'Conferma'));
      final sec = [for (final t in ['Mandalo di nuovo', 'Indietro', 'Inattivo']) tester.getRect(find.widgetWithText(SecondarioIngresso, t))];
      for (final r in sec) {
        expect(r.left, closeTo(conferma.left, 0.01), reason: 'stessa colonna');
        expect(r.width, closeTo(conferma.width, 0.01), reason: 'stessa larghezza');
        expect(r.height, greaterThanOrEqualTo(BaControlloTokens.coppia), reason: 'almeno 48 dp');
      }
      expect(sec[0].top, greaterThanOrEqualTo(conferma.bottom), reason: 'in colonna, sotto la chiara');
      expect(sec[1].top, greaterThanOrEqualTo(sec[0].bottom));
      expect(sec[2].top, greaterThanOrEqualTo(sec[1].bottom));
      expect(sec.last.bottom, lessThanOrEqualTo(640), reason: 'le azioni restano ancorate in fondo, dentro lo schermo');
      expect(tester.takeException(), isNull);
      // I tocchi arrivano (senza tacere l'avviso del bersaglio): l'ultimo secondario attivo, scorrendo se serve.
      await tester.ensureVisible(find.text('Indietro'));
      await toccaIlBersaglio(tester, find.text('Indietro'));
      await tester.pump();
      await toccaIlBersaglio(tester, find.text('Inattivo'));
      await tester.pump();
      expect(toccati, ['Indietro'], reason: 'il secondario inattivo non fa niente');
    });
  });

}
