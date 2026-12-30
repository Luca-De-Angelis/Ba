import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ba/design_system/barra_azioni.dart';
import 'package:ba/design_system/campo_testo.dart';
import 'package:ba/design_system/conferma_revoca.dart';
import 'package:ba/design_system/pagina_autorizzazioni.dart';
import 'package:ba/design_system/interruttore_riga.dart';
import 'package:ba/design_system/pillola.dart';
import 'package:ba/design_system/riga_bloccata.dart';
import 'package:ba/design_system/riga_coda.dart';
import 'package:ba/design_system/riga_persona.dart';
import 'package:ba/design_system/riga_impostazione.dart';
import 'package:ba/design_system/riga_valore.dart';
import 'package:ba/design_system/tokens.dart';
import 'package:ba/design_system/touchable.dart';
import 'package:ba/design_system/intestazione.dart';
import 'package:ba/design_system/palco.dart';
import 'package:ba/design_system/presenza.dart';
import 'package:ba/design_system/palco/disposizione.dart';
import 'package:ba/design_system/pubblico.dart';
import 'package:ba/design_system/riga_stato.dart';
import 'package:ba/design_system/scheda_den.dart';
import 'package:ba/design_system/fascia_attesa.dart';
import 'package:ba/design_system/foglio.dart';
import 'package:ba/prototipo/fogli_partecipante.dart';
import 'package:ba/galleria/main_galleria.dart';
import 'package:ba/prototipo/pagina_stanza.dart';
import 'package:ba/prototipo/pagine_impostazioni.dart';
import 'package:ba/prototipo/stato.dart';
import 'package:ba/prototipo/testi.dart';

// Misure con il **font vero** (task 032c). I widget test, da soli, disegnano con Ahem, in cui ogni
// lettera è larga quanto la taglia: «Scendi dal palco» a 14 vale 224 dp invece di 104, e «una riga»
// non si può dimostrare. Qui si registra Instrument Sans con `FontLoader`, leggendo gli asset del
// pubspec, e si misura la barra e la riga di una persona come le vedrebbe chi usa l'app.
//
// **Import oltre widgets.dart (solo in questo test, non in `lib/`):** `package:flutter/services.dart`,
// perché `FontLoader` e `rootBundle` stanno lì e `widgets.dart` non li esporta; e `rendering.dart`,
// per `RenderParagraph` (le righe di un testo, come negli altri test della barra). Nessun import nuovo
// in `lib/design_system/` (CLAUDE.md).
//
// I numeri misurati compaiono nell'uscita del test (e nel report 032c).

const _famiglia = 'Instrument Sans';

/// Registra i tre pesi della famiglia (400, 500, 600), come fa l'app dal pubspec.
Future<void> _caricaFont() async {
  final nomi = {'Regular': FontWeight.w400, 'Medium': FontWeight.w500, 'SemiBold': FontWeight.w600};
  for (final MapEntry(key: nome, value: peso) in nomi.entries) {
    final f = FontLoader(_famiglia)..addFont(rootBundle.load('assets/fonts/instrument-sans/InstrumentSans-$nome.ttf'));
    await f.load();
    expect(peso, isNotNull);
  }
  // Bricolage Grotesque (050): file variabile, un solo FontLoader.
  final b = FontLoader('Bricolage Grotesque')..addFont(rootBundle.load('assets/fonts/bricolage-grotesque/BricolageGrotesque.ttf'));
  await b.load();
}

double _larghezzaTesto(String testo, TextStyle stile, {double scala = 1.0}) {
  final p = TextPainter(
    text: TextSpan(text: testo, style: stile),
    textDirection: TextDirection.ltr,
    textScaler: TextScaler.linear(scala),
  )..layout();
  final w = p.width;
  p.dispose();
  return w;
}

double _altezzaUnaRiga(TextStyle stile, {double scala = 1.0}) {
  final p = TextPainter(
    text: TextSpan(text: 'x', style: stile),
    textDirection: TextDirection.ltr,
    textScaler: TextScaler.linear(scala),
  )..layout();
  final h = p.height;
  p.dispose();
  return h;
}

/// La barra in una colonna larga [larghezza] (320 a 360 dp: margini di 20), con il testo di sistema.
Widget _app(Widget barra, {double testo = 1.0, double schermo = 360}) => Directionality(
      textDirection: TextDirection.ltr,
      child: MediaQuery(
        data: MediaQueryData(size: Size(schermo, 800), textScaler: TextScaler.linear(testo)),
        child: Align(
          alignment: Alignment.topLeft,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: BaLayoutTokens.margine(schermo)),
            child: SizedBox(width: BaLayoutTokens.larghezzaColonna(schermo), child: barra),
          ),
        ),
      ),
    );

BaBarraAzioni _barra(List<String> testi) => BaBarraAzioni(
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

int _righe(WidgetTester tester, String testo) {
  final p = tester.renderObject<RenderParagraph>(find.text(testo));
  return (p.size.height / _altezzaUnaRiga(p.text.style!, scala: p.textScaler.scale(1))).round();
}

/// I testi del 037 (V2, V3, R1, D1, D3) in una lingua.
class _TestiAut {
  const _TestiAut({
    required this.marcatore,
    required this.titolo,
    required this.rigaTitolo,
    required this.riepilogo,
    required this.nonData,
    required this.ascolto,
    required this.registrazione,
    required this.revoca,
    required this.revocaL,
    required this.nonOra,
    required this.titoloRevoca,
    required this.rv1,
    required this.rv2,
    required this.rv3,
    required this.dentroA,
    required this.dentroB,
  });

  final String marcatore, titolo, rigaTitolo, riepilogo, nonData, ascolto, registrazione, revoca, revocaL, nonOra;
  final String titoloRevoca, rv1, rv2, rv3, dentroA, dentroB;
}

void main() {
  setUpAll(_caricaFont);

  group('il font vero si carica', () {
    test('«Scendi dal palco» a 14 non è più 224 dp (Ahem) ma circa 104', () {
      final w = _larghezzaTesto('Scendi dal palco', BaTestoTokens.azione);
      expect(w, isNot(224), reason: 'se vale 224 il font non si è caricato: la misura NON è verificata');
      expect(w, closeTo(104, 2), reason: 'i 104 dp del changelog del 032');
    });
  });

  group('«Scendi dal palco» nella barra, a 360 dp e testo 1,0', () {
    testWidgets('una riga: la pillola è alta 48 e il testo ha una sola riga', (tester) async {
      await tester.pumpWidget(_app(_barra(['Accendi il microfono', 'Scendi dal palco', 'Esci'])));
      expect(tester.takeException(), isNull);
      expect(_righe(tester, 'Scendi dal palco'), 1);
      expect(_righe(tester, 'Esci'), 1);
      final scendi = tester.getRect(find.byType(BaPillola).at(1));
      final esci = tester.getRect(find.byType(BaPillola).at(2));
      expect(scendi.height, BaControlloTokens.coppia);
      expect(esci.height, BaControlloTokens.coppia);
      expect(scendi.top, esci.top, reason: 'affiancate, sulla stessa riga');
      final testo = _larghezzaTesto('Scendi dal palco', BaTestoTokens.azione);
      final minima = BaPillola.larghezzaNecessaria(tester.element(find.byType(BaBarraAzioni)), testo: 'Scendi dal palco', stile: BaTestoTokens.azione, riempimento: BaSpazioTokens.m);
      expect(scendi.width, greaterThanOrEqualTo(minima));
      // ignore: avoid_print
      print('MISURA 360 dp, testo 1,0, 3 azioni: testo «Scendi dal palco» ${testo.toStringAsFixed(1)} dp; '
          'pillola minima ${minima.toStringAsFixed(1)} dp (riempimento 12+12 delle secondarie e filetto 1+1); '
          'pillola disegnata ${scendi.width.toStringAsFixed(1)} dp; «Esci» ${esci.width.toStringAsFixed(1)} dp; '
          'riga di ${BaLayoutTokens.larghezzaColonna(360).toStringAsFixed(0)} dp');
    });

    testWidgets('con «Altro»: ancora una riga, e le due secondarie, «Altro» e gli spazi stanno nella riga', (tester) async {
      await tester.pumpWidget(_app(_barra(['Accendi il microfono', 'Scendi dal palco', 'Esci', 'Impostazioni'])));
      expect(tester.takeException(), isNull);
      expect(_righe(tester, 'Scendi dal palco'), 1);
      final scendi = tester.getRect(find.byType(BaPillola).at(1));
      final esci = tester.getRect(find.byType(BaPillola).at(2));
      final altro = tester.getRect(find.byKey(BaBarraAzioni.chiaveAltro));
      expect(scendi.height, BaControlloTokens.coppia);
      expect(scendi.top, esci.top);
      expect(altro.size, const Size(48, 48));
      final occupato = esci.right - scendi.left + BaControlloTokens.gapCoppia + altro.width;
      expect(occupato, lessThanOrEqualTo(BaLayoutTokens.larghezzaColonna(360) + 0.01));
      final contesto = tester.element(find.byType(BaBarraAzioni));
      final minime = BaPillola.larghezzaNecessaria(contesto, testo: 'Scendi dal palco', stile: BaTestoTokens.azione, riempimento: BaSpazioTokens.m) +
          BaPillola.larghezzaNecessaria(contesto, testo: 'Esci', stile: BaTestoTokens.azione, riempimento: BaSpazioTokens.m) +
          2 * BaControlloTokens.gapCoppia +
          BaBarraAzioniTokens.altroLato;
      // ignore: avoid_print
      print('MISURA 360 dp, testo 1,0, con «Altro»: le due secondarie al minimo, «Altro» e gli spazi occupano '
          '${minime.toStringAsFixed(1)} dp su ${BaLayoutTokens.larghezzaColonna(360).toStringAsFixed(0)} '
          '(il design dice 246: qui 250, più i due filetti di ogni pillola)');
      expect(minime, lessThanOrEqualTo(BaLayoutTokens.larghezzaColonna(360)));
    });

    testWidgets('a testo 1,3 e 1,5 la barra è ancora in riga (italiano), senza parole spezzate né sbordi', (tester) async {
      for (final scala in [1.3, 1.5]) {
        await tester.pumpWidget(_app(_barra(['Accendi il microfono', 'Scendi dal palco', 'Esci', 'Impostazioni']), testo: scala));
        expect(tester.takeException(), isNull, reason: 'testo $scala');
        final barra = tester.getRect(find.byType(BaBarraAzioni));
        for (final r in tester.widgetList<Text>(find.descendant(of: find.byType(BaBarraAzioni), matching: find.byType(Text)))) {
          expect(tester.getRect(find.byWidget(r)).right, lessThanOrEqualTo(barra.right + 0.01), reason: '${r.data} a $scala');
        }
        // Una parola non si spezza mai: la più larga entra, intera, nella larghezza utile della pillola.
        final scendi = tester.getRect(find.byType(BaPillola).at(1));
        final utile = scendi.width - 2 * BaSpazioTokens.m - 2; // riempimento 12 delle secondarie (task 036)
        for (final parola in 'Scendi dal palco'.split(' ')) {
          expect(_larghezzaTesto(parola, BaTestoTokens.azione, scala: scala), lessThanOrEqualTo(utile), reason: '$parola a $scala');
        }
        // ignore: avoid_print
        print('MISURA 360 dp, testo $scala: «Scendi dal palco» su ${_righe(tester, 'Scendi dal palco')} riga/righe, pillola ${scendi.width.toStringAsFixed(0)} dp');
      }
    });

    testWidgets('a testo 2,0 il ripiego a colonna non spezza parole e non taglia', (tester) async {
      await tester.pumpWidget(_app(_barra(['Accendi il microfono', 'Scendi dal palco', 'Esci', 'Impostazioni']), testo: 2.0));
      expect(tester.takeException(), isNull);
      final scendi = tester.getRect(find.byType(BaPillola).at(1));
      final esci = tester.getRect(find.byType(BaPillola).at(2));
      expect(esci.top, greaterThanOrEqualTo(scendi.bottom), reason: 'in colonna');
      expect(scendi.width, BaLayoutTokens.larghezzaColonna(360));
      final barra = tester.getRect(find.byType(BaBarraAzioni));
      for (final r in tester.widgetList<Text>(find.descendant(of: find.byType(BaBarraAzioni), matching: find.byType(Text)))) {
        final rect = tester.getRect(find.byWidget(r));
        expect(rect.right, lessThanOrEqualTo(barra.right + 0.01), reason: r.data);
        expect(rect.left, greaterThanOrEqualTo(barra.left - 0.01), reason: r.data);
      }
      // Nessuna parola spezzata: la parola più larga entra, intera, nella larghezza utile della pillola.
      final utile = scendi.width - 2 * BaSpazioTokens.m - 2; // riempimento 12 delle secondarie (task 036)
      for (final parola in 'Scendi dal palco'.split(' ')) {
        expect(_larghezzaTesto(parola, BaTestoTokens.azione, scala: 2.0), lessThanOrEqualTo(utile), reason: parola);
      }
      // ignore: avoid_print
      print('MISURA 360 dp, testo 2,0: «Scendi dal palco» su ${_righe(tester, 'Scendi dal palco')} riga/righe, in colonna a ${scendi.width.toStringAsFixed(0)} dp');
    });
  });

  group('«In lista» nella riga di una persona, con il font vero', () {
    Widget app(Widget riga, {double testo = 1.0, double schermo = 360}) => Directionality(
          textDirection: TextDirection.ltr,
          child: MediaQuery(
            data: MediaQueryData(size: Size(schermo, 800), textScaler: TextScaler.linear(testo)),
            child: Align(
              alignment: Alignment.topLeft,
              child: SizedBox(width: BaLayoutTokens.larghezzaColonna(schermo), child: SingleChildScrollView(child: riga)),
            ),
          ),
        );

    BaRigaPersona riga(String nome, String? alias) => BaRigaPersona(
          nome: nome,
          alias: alias,
          tinta: 1,
          sagoma: 1,
          voce: BaVoceRigaPersona.aggiunta,
          azione: 'In lista',
        );

    for (final (nome, alias) in [('Davide', '@davide.k'), ('Sara', '@sara.rossi'), ('Maria Antonietta', '@maria.antonietta')]) {
      testWidgets('$nome $alias a 360 dp, testo 1,0: «In lista» è su una riga e sta sulla riga del nome', (tester) async {
        await tester.pumpWidget(app(riga(nome, alias)));
        expect(tester.takeException(), isNull);
        final stile = BaTestoTokens.minore;
        final testo = tester.getRect(find.text('In lista'));
        expect(testo.height, closeTo(_altezzaUnaRiga(stile), 0.5), reason: 'una sola riga');
        expect(_righe(tester, 'In lista'), 1);
        final n = tester.getRect(find.text(nome));
        expect(testo.left, greaterThan(n.right), reason: 'a destra del nome, non a capo sotto');
        expect(testo.center.dy, lessThan(n.bottom + _altezzaUnaRiga(BaTestoTokens.minore) + 8), reason: 'sulla stessa riga della sagoma');
        // ignore: avoid_print
        print('MISURA riga «$nome $alias» 360 dp: «In lista» ${testo.width.toStringAsFixed(1)} × ${testo.height.toStringAsFixed(1)} dp, una riga, a destra del nome');
      });
    }

    for (final scala in [1.5, 2.0]) {
      testWidgets('a testo $scala «In lista» resta su una riga (va a capo la parte destra intera, mai la parola)', (tester) async {
        await tester.pumpWidget(app(riga('Maria Antonietta', '@maria.antonietta'), testo: scala));
        expect(tester.takeException(), isNull);
        expect(_righe(tester, 'In lista'), 1);
        final r = tester.getRect(find.byType(BaRigaPersona));
        expect(tester.getRect(find.text('In lista')).right, lessThanOrEqualTo(r.right + 0.01));
      });
    }
  });

  group('lista di persone a testo 2,0, con il font vero (task 032c)', () {
    // Come negli screenshot del 030 con il testo grande: Marta «In lista», Davide e Luca «Aggiungi».
    final righe = <BaRigaPersona>[
      BaRigaPersona(nome: 'Marta', tinta: 1, sagoma: 1, voce: BaVoceRigaPersona.aggiunta, azione: 'In lista'),
      BaRigaPersona(nome: 'Davide', tinta: 2, sagoma: 2, voce: BaVoceRigaPersona.daAggiungere, azione: 'Aggiungi', onAzione: () {}),
      BaRigaPersona(nome: 'Luca', tinta: 3, sagoma: 3, voce: BaVoceRigaPersona.daAggiungere, azione: 'Aggiungi', onAzione: () {}),
      BaRigaPersona(nome: 'Maria Antonietta Bianchi-Rossi', tinta: 4, sagoma: 4, voce: BaVoceRigaPersona.daAggiungere, azione: 'Aggiungi', onAzione: () {}),
    ];
    const nomi = ['Marta', 'Davide', 'Luca', 'Maria Antonietta Bianchi-Rossi'];

    Widget app(double testo) => Directionality(
          textDirection: TextDirection.ltr,
          child: MediaQuery(
            data: MediaQueryData(size: const Size(360, 800), textScaler: TextScaler.linear(testo)),
            child: Align(
              alignment: Alignment.topLeft,
              child: SizedBox(width: 320, child: SingleChildScrollView(child: Column(children: righe))),
            ),
          ),
        );

    Rect azione(WidgetTester tester, int i) {
      final r = find.byWidget(righe[i]);
      if (i == 0) return tester.getRect(find.descendant(of: r, matching: find.byType(CustomPaint)).first).expandToInclude(tester.getRect(find.descendant(of: r, matching: find.text('In lista'))));
      return tester.getRect(find.descendant(of: r, matching: find.byType(BaTouchable)));
    }

    testWidgets('a 2,0 tutte le azioni hanno lo stesso bordo sinistro e stanno sotto il nome', (tester) async {
      await tester.pumpWidget(app(2.0));
      expect(tester.takeException(), isNull);
      final bordi = <double>{};
      for (var i = 0; i < righe.length; i++) {
        final nome = tester.getRect(find.descendant(of: find.byWidget(righe[i]), matching: find.text(nomi[i])));
        final a = azione(tester, i);
        expect(a.top, greaterThanOrEqualTo(nome.bottom), reason: '${nomi[i]}: sotto il nome');
        bordi.add(a.left);
      }
      expect(bordi, hasLength(1), reason: 'stesso bordo sinistro: $bordi');
    });

    testWidgets('a 1,0 le azioni di Marta, Davide e Luca stanno accanto al nome', (tester) async {
      await tester.pumpWidget(app(1.0));
      for (var i = 0; i < 3; i++) {
        final nome = tester.getRect(find.descendant(of: find.byWidget(righe[i]), matching: find.text(nomi[i])));
        expect(azione(tester, i).left, greaterThan(nome.right), reason: nomi[i]);
        expect(azione(tester, i).center.dy, lessThan(nome.bottom + 20), reason: '${nomi[i]}: sulla riga del nome');
      }
    });
  });

  group('valori e campi a testo 2,0, con il font vero (task 032c)', () {
    Widget app(Widget figlio, double testo) => Directionality(
          textDirection: TextDirection.ltr,
          child: MediaQuery(
            data: MediaQueryData(size: const Size(360, 800), textScaler: TextScaler.linear(testo)),
            child: Align(alignment: Alignment.topLeft, child: SizedBox(width: 320, child: SingleChildScrollView(child: figlio))),
          ),
        );

    testWidgets('in una lista di righe con valore, a 2,0 tutti i valori stanno sotto l\'etichetta, a sinistra', (tester) async {
      const coppie = [('Lingua', 'Italiano'), ('Microfono', 'Consentito'), ('Chi può trovarmi', 'Chi conosco'), ('Persone bloccate', '3 persone')];
      await tester.pumpWidget(app(Column(children: [for (final (e, v) in coppie) BaRigaValore(etichetta: e, valore: v)]), 2.0));
      expect(tester.takeException(), isNull);
      final bordi = <double>{};
      for (final (e, v) in coppie) {
        expect(tester.getRect(find.text(v)).top, greaterThanOrEqualTo(tester.getRect(find.text(e)).bottom), reason: e);
        bordi.add(tester.getRect(find.text(v)).left);
      }
      expect(bordi, hasLength(1), reason: '$bordi');
    });

    testWidgets('a 1,0 «Lingua Italiano» sta ancora su una riga', (tester) async {
      await tester.pumpWidget(app(const BaRigaValore(etichetta: 'Lingua', valore: 'Italiano'), 1.0));
      expect(tester.getRect(find.text('Italiano')).left, greaterThan(tester.getRect(find.text('Lingua')).right));
    });

    BaCampoTesto campo(String segnaposto, {bool piuRighe = false}) => BaCampoTesto(
          controller: TextEditingController(),
          etichetta: 'Campo',
          segnaposto: segnaposto,
          segnapostoSuPiuRighe: piuRighe,
        );

    testWidgets('a 2,0 «nome@esempio.it» e «320 000 0000» stanno su una riga (con i puntini), mai spezzati', (tester) async {
      for (final segnaposto in ['nome@esempio.it', '320 000 0000']) {
        await tester.pumpWidget(app(campo(segnaposto), 2.0));
        expect(tester.takeException(), isNull);
        expect(_righe(tester, segnaposto), 1, reason: segnaposto);
        // ignore: avoid_print
        print('MISURA campo a 2,0 e 360 dp: «$segnaposto» su ${_righe(tester, segnaposto)} riga');
      }
    });

    testWidgets('il segnaposto della ricerca va a capo fra le parole, mai a metà: ogni parola entra intera', (tester) async {
      const testo = 'Nickname, alias, email o numero';
      await tester.pumpWidget(app(campo(testo, piuRighe: true), 2.0));
      expect(tester.takeException(), isNull);
      final larghezza = tester.getSize(find.text(testo)).width;
      for (final parola in testo.split(' ')) {
        expect(_larghezzaTesto(parola, BaTestoTokens.campo, scala: 2.0), lessThanOrEqualTo(larghezza), reason: parola);
      }
      expect(_righe(tester, testo), greaterThan(1), reason: 'a capo fra le parole');
    });
  });

  group('nessuna parola spezzata a testo 2,0 e 360 dp, con il font vero (task 032c)', () {
    // La regola generale: in ogni testo delle righe, la parola più lunga sta nella larghezza che il
    // testo ha davvero. Un paragrafo con una parola spezzata ha per riga più larga tutta la sua
    // larghezza disponibile, minore della parola: il test fallisce e dice quale.
    const lunga = 'Quando si libera un posto, la notifica ti porta alla stanza, automaticamente.';
    final casi = <String, Widget>{
      'BaInterruttoreRiga': BaInterruttoreRiga(
        titolo: 'Fammi entrare automaticamente',
        descrizione: lunga,
        acceso: false,
        parolaAcceso: 'Acceso',
        parolaSpento: 'Spento',
        onCambia: (_) {},
      ),
      'BaRigaValore': const BaRigaValore(etichetta: 'Chi può trovarmi', valore: 'Chi conosco', sottotitolo: 'Impostazioni dell\'account, automaticamente.'),
      'BaRigaPersona (azione)': BaRigaPersona(nome: 'Maria Antonietta Bianchi-Rossi', alias: '@maria.antonietta', voce: BaVoceRigaPersona.daAggiungere, azione: 'Aggiungi', onAzione: () {}),
      'BaRigaPersona (interruttore)': BaRigaPersona(nome: 'Maria Antonietta', alias: '@maria.antonietta', acceso: true, parolaAcceso: 'Acceso', parolaSpento: 'Spento', onCambia: (_) {}),
      'BaRigaImpostazione.interruttore': BaRigaImpostazione.interruttore(
        titolo: 'Richiamo',
        descrizione: lunga,
        acceso: true,
        parolaAcceso: 'Acceso',
        parolaSpento: 'Spento',
        onCambia: (_) {},
      ),
      'BaRigaImpostazione.valore': BaRigaImpostazione.valore(titolo: 'Persone bloccate', valore: '3 persone', sottotitolo: 'Restano finché non le sblocchi.'),
    };

    testWidgets('la parola più lunga di ogni testo sta nella larghezza disponibile', (tester) async {
      for (final MapEntry(key: nome, value: riga) in casi.entries) {
        await tester.pumpWidget(Directionality(
          textDirection: TextDirection.ltr,
          child: MediaQuery(
            data: const MediaQueryData(size: Size(360, 800), textScaler: TextScaler.linear(2.0)),
            child: Align(alignment: Alignment.topLeft, child: SizedBox(width: 320, child: SingleChildScrollView(child: riga))),
          ),
        ));
        expect(tester.takeException(), isNull, reason: nome);
        for (final r in tester.renderObjectList<RenderParagraph>(find.descendant(of: find.byWidget(riga), matching: find.byType(RichText)))) {
          final testo = r.text.toPlainText();
          for (final parola in testo.split(RegExp(r'\s+')).where((p) => p.isNotEmpty)) {
            final misura = TextPainter(text: TextSpan(text: parola, style: r.text.style), textDirection: TextDirection.ltr, textScaler: r.textScaler)..layout();
            expect(misura.width, lessThanOrEqualTo(r.size.width + 0.5), reason: '$nome: «$parola» (in «$testo») si spezza: ${misura.width.toStringAsFixed(1)} dp in ${r.size.width.toStringAsFixed(1)}');
            misura.dispose();
          }
        }
      }
    });
  });

  group('il ripiego della barra si misura (task 036)', () {
    // Nessun numero per lingua nel codice: la barra resta in riga finché ogni secondaria sta intera su
    // una riga. Qui si misura con il font vero, a 360 dp (riga di 320), e le soglie si stampano.
    const palcoIt = ['Accendi il microfono', 'Scendi dal palco', 'Esci', 'Impostazioni'];
    const palcoDe = ['Mikrofon einschalten', 'Bühne verlassen', 'Verlassen', 'Einstellungen'];

    Widget barraDe(List<String> testi, {bool ascoltatore = false}) => BaBarraAzioni(
          azioni: [
            for (var i = 0; i < testi.length; i++)
              BaAzioneBarra(
                ruolo: i == 0 ? BaRuoloAzione.primaria : BaRuoloAzione.secondaria,
                testo: testi[i],
                semanticsLabel: testi[i],
                fissa: i < 3 && !(ascoltatore && i == 2),
                inAltro: ascoltatore && i == 2,
                onTap: () {},
              ),
          ],
          onAltro: () {},
          semanticsLabelAltro: 'Altro',
        );

    /// Le secondarie sono una sotto l'altra?
    bool ripiegata(WidgetTester tester) {
      final a = tester.getRect(find.byType(BaPillola).at(1));
      final b = tester.getRect(find.byType(BaPillola).at(2));
      return b.top >= a.bottom;
    }

    /// La prima scala (a passi di 0,05) a cui la barra si ripiega, o null se non succede fino a 2,0.
    Future<double?> sogliaDi(WidgetTester tester, Widget barra) async {
      for (var passo = 20; passo <= 40; passo++) {
        final scala = passo / 20;
        await tester.pumpWidget(_app(barra, testo: scala));
        expect(tester.takeException(), isNull, reason: 'testo $scala');
        if (ripiegata(tester)) return scala;
      }
      return null;
    }

    testWidgets('italiano: «Scendi dal palco» su una riga a 1,4 e a 1,5; si ripiega da 1,55 (misurato) e non peggiora a 2,0', (tester) async {
      for (final scala in [1.4, 1.5]) {
        await tester.pumpWidget(_app(_barra(palcoIt), testo: scala));
        expect(_righe(tester, 'Scendi dal palco'), 1, reason: 'a $scala una riga');
        expect(ripiegata(tester), isFalse, reason: 'a $scala in riga');
        expect(tester.getRect(find.byType(BaPillola).at(1)).height, BaControlloTokens.coppia, reason: 'a $scala alta 48');
      }
      final soglia = await sogliaDi(tester, _barra(palcoIt));
      // ignore: avoid_print
      print('MISURA barra del palco, italiano, 360 dp: in riga fino a ${soglia == null ? 'oltre 2,0' : (soglia - 0.05).toStringAsFixed(2)}, ripiegata da $soglia');
      expect(soglia, isNotNull);
      expect(soglia, greaterThan(1.5), reason: 'il design: in riga fino a 1,5');
      expect(soglia, lessThanOrEqualTo(1.7), reason: 'il design: ripiegata da 1,6');
      // Misurato (task 040c): la stima del 040 ('in riga fino a circa 1,3, ripiegata da circa 1,4', 7,35 dp per carattere) è smentita:
      // «Scendi dal palco» sta in riga fino a 1,50 e la barra si ripiega da 1,55.
      expect(soglia, closeTo(1.55, 0.001), reason: 'la soglia italiana misurata');
      // A 2,0 non peggiora: in colonna, a tutta larghezza, nessuna parola spezzata, niente che sborda.
      await tester.pumpWidget(_app(_barra(palcoIt), testo: 2.0));
      expect(ripiegata(tester), isTrue);
      expect(tester.getRect(find.byType(BaPillola).at(1)).width, BaLayoutTokens.larghezzaColonna(360));
    });

    testWidgets('tedesco: a 1,4 la barra è già a colonna, senza parole spezzate; la soglia è più bassa dell\'italiano', (tester) async {
      await tester.pumpWidget(_app(barraDe(palcoDe), testo: 1.4));
      expect(tester.takeException(), isNull);
      expect(ripiegata(tester), isTrue, reason: 'a 1,4 in tedesco la barra è a colonna');
      final scendi = tester.getRect(find.byType(BaPillola).at(1));
      final utile = scendi.width - 2 * BaSpazioTokens.m - 2;
      for (final parola in 'Bühne verlassen'.split(' ')) {
        expect(_larghezzaTesto(parola, BaTestoTokens.azione, scala: 1.4), lessThanOrEqualTo(utile), reason: parola);
      }
      final barra = tester.getRect(find.byType(BaBarraAzioni));
      for (final r in tester.widgetList<Text>(find.descendant(of: find.byType(BaBarraAzioni), matching: find.byType(Text)))) {
        expect(tester.getRect(find.byWidget(r)).right, lessThanOrEqualTo(barra.right + 0.01), reason: r.data);
      }
      final de = await sogliaDi(tester, barraDe(palcoDe));
      final it = await sogliaDi(tester, _barra(palcoIt));
      // ignore: avoid_print
      print('MISURA barra del palco, tedesco, 360 dp: ripiegata da $de (italiano: da $it)');
      expect(de, isNotNull);
      expect(de, lessThan(it!), reason: 'la soglia dipende dalla lingua: nessun numero fisso');
      expect(de, lessThanOrEqualTo(1.3), reason: 'il design: da 1,2 circa');
      // Misurato (task 040c) con «Bühne verlassen»: ripiegata da 1,2 (in riga fino a 1,15), come stima il 040. A 1,0 sta in
      // riga (con la vecchia stringa, più lunga, era già ripiegata: A89).
      expect(de, closeTo(1.2, 0.001), reason: 'la soglia tedesca misurata');
      await tester.pumpWidget(_app(barraDe(palcoDe), testo: 1.0));
      expect(ripiegata(tester), isFalse, reason: 'a 1,0 il tedesco sta in riga (A89)');
      await tester.pumpWidget(_app(barraDe(palcoDe), testo: 1.15));
      expect(ripiegata(tester), isFalse, reason: 'a 1,15 il tedesco sta ancora in riga');
    });

    testWidgets('l\'ascoltatore (una sola secondaria, «Esci», e «Altro») non si ripiega mai, nemmeno a 2,0', (tester) async {
      final ascoltatore = barraDe(['Sali sul palco', 'Esci', 'Impostazioni'], ascoltatore: true);
      for (var passo = 20; passo <= 40; passo += 4) {
        await tester.pumpWidget(_app(ascoltatore, testo: passo / 20));
        expect(tester.takeException(), isNull, reason: 'testo ${passo / 20}');
        final esci = tester.getRect(find.byType(BaPillola).at(1));
        final altro = tester.getRect(find.byKey(BaBarraAzioni.chiaveAltro));
        expect(altro.left, greaterThanOrEqualTo(esci.right), reason: '«Altro» a destra di «Esci», sulla stessa riga (testo ${passo / 20})');
        expect(altro.center.dy, closeTo(esci.center.dy, 0.01));
      }
    });

    testWidgets('con «Altro» in colonna: a destra sulla riga dell\'ultima, 48 × 48, e le pillole della stessa riga hanno la stessa altezza', (tester) async {
      await tester.pumpWidget(_app(barraDe(palcoDe), testo: 1.4));
      final a = tester.getRect(find.byType(BaPillola).at(1));
      final b = tester.getRect(find.byType(BaPillola).at(2));
      final altro = tester.getRect(find.byKey(BaBarraAzioni.chiaveAltro));
      expect(altro.size, const Size(48, 48));
      expect(altro.center.dy, closeTo(b.center.dy, 0.01));
      expect(altro.left, greaterThanOrEqualTo(b.right));
      expect(a.width, BaLayoutTokens.larghezzaColonna(360));
    });
  });

  group('le regole del testo grande: i campi (task 036)', () {
    Widget app(Widget figlio, double testo) => Directionality(
          textDirection: TextDirection.ltr,
          child: MediaQuery(
            data: MediaQueryData(size: const Size(360, 800), textScaler: TextScaler.linear(testo)),
            child: Align(alignment: Alignment.topLeft, child: SizedBox(width: 320, child: SingleChildScrollView(child: figlio))),
          ),
        );

    testWidgets('il segnaposto di più parole (la ricerca) va a capo fra le parole a 1,4 e a 2,0, mai a metà', (tester) async {
      const testo = 'Nickname, alias, email o numero';
      for (final scala in [1.4, 2.0]) {
        await tester.pumpWidget(app(
          BaCampoTesto(controller: TextEditingController(), etichetta: 'Cerca', segnaposto: testo, segnapostoSuPiuRighe: true),
          scala,
        ));
        expect(tester.takeException(), isNull, reason: 'testo $scala');
        final larghezza = tester.getSize(find.text(testo)).width;
        for (final parola in testo.split(' ')) {
          expect(_larghezzaTesto(parola, BaTestoTokens.campo, scala: scala), lessThanOrEqualTo(larghezza), reason: '«$parola» a $scala');
        }
        // A 2,0 il segnaposto di più parole va a capo; a 1,4 può starci in una riga o in due, mai spezzato.
        if (scala == 2.0) expect(_righe(tester, testo), greaterThan(1), reason: 'a capo fra le parole');
      }
    });

    testWidgets('il testo scritto non va a capo: una riga che scorre in orizzontale, e si vede la fine', (tester) async {
      const lungo = 'nome.cognome.molto.lungo@esempio-di-dominio-lungo.it';
      final controller = TextEditingController();
      addTearDown(controller.dispose);
      await tester.pumpWidget(app(BaCampoTesto(controller: controller, etichetta: 'Email'), 2.0));
      await tester.enterText(find.byType(EditableText), lungo);
      await tester.pump();
      expect(tester.takeException(), isNull);
      final scorrimento = tester.state<ScrollableState>(find.descendant(of: find.byType(EditableText), matching: find.byType(Scrollable)).first);
      expect(scorrimento.position.axis, Axis.horizontal, reason: 'scorre in orizzontale');
      expect(scorrimento.position.maxScrollExtent, greaterThan(0), reason: 'il testo è più largo del campo');
      expect(tester.getSize(find.byType(EditableText)).height, closeTo(_altezzaUnaRiga(BaTestoTokens.campo, scala: 2.0), 1.5), reason: 'una sola riga');
    });

    testWidgets('la descrizione (multilinea) va a capo, anche il suo segnaposto', (tester) async {
      await tester.pumpWidget(app(
        BaCampoTesto(controller: TextEditingController(), etichetta: 'Descrizione', segnaposto: 'Due chiacchiere dopo cena, senza un argomento fisso.', minRighe: 3, maxRighe: 6),
        2.0,
      ));
      expect(tester.takeException(), isNull);
      expect(_righe(tester, 'Due chiacchiere dopo cena, senza un argomento fisso.'), greaterThan(1));
    });
  });

  group('BaRigaCoda a 360 dp con il font vero: «In coda» e «In attesa», it e de, testo 1,0 / 1,3 / 1,4 / 2,0 (task 039d, 041)', () {
    // I testi sono quelli di design/handoff/039/testi.md (code.riga.coda, code.riga.attesa, coda.esci,
    // attesa.esci), nelle due lingue del design. Il nome è quello di una riga di prova.
    // Il layout atteso (l'uscita accanto al nome o a capo sotto, le righe di ogni testo) è il valore
    // MISURATO con il font vero: nessun `if` salta il controllo.
    const nome = 'Cucina di notte';
    const casi = <(String, String, String, String)>[
      ('it · coda', 'In coda · entri a microfono spento', 'Esci dalla coda', 'it'),
      ('it · attesa', 'In attesa · ti avvisiamo quando arriva qualcuno', 'Esci dall’attesa', 'it'),
      // Tedesco dal 040 (design/handoff/040/testi.md): lo stato corto (la frase sul microfono sta nell'introduzione) e
      // l'uscita corta della riga (coda.esci.riga «Verlassen»; attesa.esci «Warten beenden»).
      ('de · coda', 'In der Warteschlange', 'Verlassen', 'de'),
      ('de · attesa', 'Wartend', 'Warten beenden', 'de'),
    ];
    // Righe misurate (righe dello stato, righe dell'uscita) per caso e scala; il nome sta sempre su una riga. **L'uscita sta
    // sempre sotto** nome e stato, a ogni scala e in ogni lingua (041, A123: una lista non cambia forma da una riga all'altra; era
    // un Wrap e in tedesco a 1,0 stava accanto). In tedesco stato e uscita corti stanno su una riga ciascuno a ogni taglia; la
    // pillola più alta è 61 dp (a 2,0).
    const righe = <String, (int, int)>{
      'it · coda|1.0': (1, 1), 'it · coda|1.3': (1, 1), 'it · coda|1.4': (1, 1), 'it · coda|2.0': (2, 1),
      'it · attesa|1.0': (1, 1), 'it · attesa|1.3': (2, 1), 'it · attesa|1.4': (2, 1), 'it · attesa|2.0': (2, 1),
      'de · coda|1.0': (1, 1), 'de · coda|1.3': (1, 1), 'de · coda|1.4': (1, 1), 'de · coda|2.0': (1, 1),
      'de · attesa|1.0': (1, 1), 'de · attesa|1.3': (1, 1), 'de · attesa|1.4': (1, 1), 'de · attesa|2.0': (1, 1),
    };

    /// La parola più lunga di [testo] sta nella larghezza che il testo ha davvero (altrimenti è spezzata).
    void nessunaParolaSpezzata(WidgetTester tester, String testo) {
      final p = tester.renderObject<RenderParagraph>(find.text(testo));
      final lunga = testo.split(RegExp(r'[ ·]+')).reduce((a, b) => a.length >= b.length ? a : b);
      expect(tester.getRect(find.text(testo)).width, greaterThanOrEqualTo(_larghezzaTesto(lunga, p.text.style!, scala: p.textScaler.scale(1)) - 0.5), reason: '«$lunga» non va spezzata');
    }

    Widget app(Widget riga, {required double testo}) => Directionality(
          textDirection: TextDirection.ltr,
          child: MediaQuery(
            data: MediaQueryData(size: const Size(360, 800), textScaler: TextScaler.linear(testo)),
            child: Align(
              alignment: Alignment.topLeft,
              child: SizedBox(width: BaLayoutTokens.larghezzaColonna(360), child: SingleChildScrollView(child: riga)),
            ),
          ),
        );

    for (final (etichetta, stato, uscita, _) in casi) {
      for (final scala in [1.0, 1.3, 1.4, 2.0]) {
        testWidgets('$etichetta a testo $scala', (tester) async {
          await tester.pumpWidget(app(BaRigaCoda(nome: nome, stato: stato, uscitaTesto: uscita, onEsci: () {}), testo: scala));
          expect(tester.takeException(), isNull);
          final riga = tester.getRect(find.byType(BaRigaCoda));
          final n = tester.getRect(find.text(nome));
          final s = tester.getRect(find.text(stato));
          final u = tester.getRect(find.text(uscita));
          final pillola = tester.getRect(find.widgetWithText(BaPillola, uscita));
          final attesoRighe = righe['$etichetta|$scala']!;
          expect(pillola.top, greaterThanOrEqualTo(s.bottom - 0.5), reason: "l'uscita sotto il nome e lo stato, '$etichetta' a testo $scala");
          expect(pillola.left, closeTo(riga.left, 0.5), reason: "l'uscita a sinistra, '$etichetta' a testo $scala");
          expect(_righe(tester, nome), 1);
          expect(_righe(tester, stato), attesoRighe.$1);
          expect(_righe(tester, uscita), attesoRighe.$2);
          nessunaParolaSpezzata(tester, stato);
          nessunaParolaSpezzata(tester, uscita);
          expect(n.right, lessThanOrEqualTo(riga.right + 0.01));
          expect(s.right, lessThanOrEqualTo(riga.right + 0.01));
          expect(u.right, lessThanOrEqualTo(riga.right + 0.01));
          expect(pillola.right, lessThanOrEqualTo(riga.right + 0.01));
          expect(pillola.height, greaterThanOrEqualTo(BaControlloTokens.areaMinima));
        });
      }
    }
    // L'introduzione del foglio «Le tue code e attese» (code.intro, 040): la frase sul microfono sta qui, non nella riga.
    for (final (lingua, intro) in const [
      ('it', 'Ti avvisiamo quando tocca a te. Entri a microfono spento.'),
      ('de', 'Wir sagen dir Bescheid, wenn du dran bist. Du trittst mit ausgeschaltetem Mikrofon ein.'),
    ]) {
      for (final scala in [1.0, 1.3, 2.0]) {
        test('l\x27introduzione, $lingua a testo $scala: nessuna parola supera la colonna', () {
          const colonna = 360 - 2 * BaSpazioTokens.margineSchermo;
          for (final parola in intro.split(' ')) {
            expect(_larghezzaTesto(parola, BaTestoTokens.corpo, scala: scala), lessThanOrEqualTo(colonna), reason: parola);
          }
        });
      }
    }
  });

  group('«Rimuovi» e «Togli» (voci attive) a 360 dp con il font vero: it e de, testo 1,0 / 1,3 / 2,0 (task 044, A136)', () {
    // Le parole sono quelle di 014 (G3 «Persone nel DEN», G2 bis «Co-amministratori»): it «Rimuovi» e «Togli»; de, nel prototipo
    // 014, `t("Rimuovi", "Entfernen")` e `t("Togli", "Entfernen")`, quindi la stessa parola. Stati: «sul palco» / «auf der Bühne»,
    // «co-amministratore» / «Co-Administrator:in»; più un nome lungo. Il layout misurato: da che testo l'azione va sotto il nome, e
    // che nessuna parola (azione, nome, stato) si spezzi; nessun `if` salta il controllo.
    const casi = <(String, String, String, String)>[
      ('it · Rimuovi', 'Rimuovi', 'Marta', 'sul palco'),
      ('it · Togli', 'Togli', 'Davide', 'co-amministratore'),
      ('it · Rimuovi, nome lungo', 'Rimuovi', 'Maria Antonietta Bianchi-Rossi', 'nel pubblico'),
      ('de · Entfernen (Rimuovi)', 'Entfernen', 'Marta', 'auf der Bühne'),
      ('de · Entfernen (Togli)', 'Entfernen', 'Davide', 'Co-Administrator:in'),
      ('de · Entfernen, nome lungo', 'Entfernen', 'Maria Antonietta Bianchi-Rossi', 'im Publikum'),
    ];
    // (l'azione sta sotto il nome?) per caso e scala: valori MISURATI con il font vero. Da 1,3 (`azioneSottoDa`) sotto, in ogni riga; a 1,0 accanto, tranne con il nome lungo, dove va a capo sotto (come «Aggiungi»: è la regola delle voci, non nuova).
    const sotto = <String, bool>{
      'it · Rimuovi|1.0': false, 'it · Rimuovi|1.3': true, 'it · Rimuovi|2.0': true,
      'it · Togli|1.0': false, 'it · Togli|1.3': true, 'it · Togli|2.0': true,
      'it · Rimuovi, nome lungo|1.0': true, 'it · Rimuovi, nome lungo|1.3': true, 'it · Rimuovi, nome lungo|2.0': true,
      'de · Entfernen (Rimuovi)|1.0': false, 'de · Entfernen (Rimuovi)|1.3': true, 'de · Entfernen (Rimuovi)|2.0': true,
      'de · Entfernen (Togli)|1.0': false, 'de · Entfernen (Togli)|1.3': true, 'de · Entfernen (Togli)|2.0': true,
      'de · Entfernen, nome lungo|1.0': true, 'de · Entfernen, nome lungo|1.3': true, 'de · Entfernen, nome lungo|2.0': true,
    };

    Widget app(Widget riga, {required double testo}) => Directionality(
          textDirection: TextDirection.ltr,
          child: MediaQuery(
            data: MediaQueryData(size: const Size(360, 800), textScaler: TextScaler.linear(testo)),
            child: Align(
              alignment: Alignment.topLeft,
              child: SizedBox(width: BaLayoutTokens.larghezzaColonna(360), child: SingleChildScrollView(child: riga)),
            ),
          ),
        );

    bool spezzata(WidgetTester tester, String testo) {
      final r = tester.getRect(find.text(testo));
      final p = tester.renderObject<RenderParagraph>(find.text(testo));
      return testo
          .split(RegExp('[ -]'))
          .any((w) => _larghezzaTesto(w, p.text.style!, scala: p.textScaler.scale(1)) > r.width + 0.5);
    }

    for (final (etichetta, azione, nome, stato) in casi) {
      for (final scala in [1.0, 1.3, 2.0]) {
        testWidgets('$etichetta a testo $scala', (tester) async {
          await tester.pumpWidget(app(BaRigaPersona(nome: nome, stato: stato, azione: azione, onAzione: () {}), testo: scala));
          expect(tester.takeException(), isNull);
          final riga = tester.getRect(find.byType(BaRigaPersona));
          final a = tester.getRect(find.text(azione));
          final n = tester.getRect(find.text(nome));
          final st = tester.getRect(find.text(stato));
          expect(a.right, lessThanOrEqualTo(riga.right + 0.01), reason: 'l’azione non esce dalla riga');
          expect(n.right, lessThanOrEqualTo(riga.right + 0.01));
          expect(_righe(tester, azione), 1, reason: 'l’azione su una riga, $etichetta a testo $scala');
          expect(spezzata(tester, azione), isFalse, reason: 'nessuna parola dell’azione spezzata');
          expect(spezzata(tester, nome), isFalse, reason: 'nessuna parola del nome spezzata');
          expect(spezzata(tester, stato), isFalse, reason: 'nessuna parola dello stato spezzata');
          expect(a.left, greaterThanOrEqualTo(riga.left), reason: 'l’azione non esce a sinistra');
          final t = tester.getSize(find.descendant(of: find.byType(BaRigaPersona), matching: find.byType(BaTouchable)));
          expect(t.height, greaterThanOrEqualTo(BaControlloTokens.areaMinima));
          expect(t.width, greaterThanOrEqualTo(BaControlloTokens.areaMinima));
          final staSotto = a.top >= st.bottom - 0.5;
          // ignore: avoid_print
          print('MISURA $etichetta a testo $scala: azione ${a.width.toStringAsFixed(1)} × ${a.height.toStringAsFixed(1)} dp, sotto $staSotto');
          expect(staSotto, sotto['$etichetta|$scala'], reason: 'sotto il nome, $etichetta a testo $scala');
        });
      }
    }
  });

  group('BaRigaBloccata a 360 dp con il font vero: i quattro stati, it e de, testo 1,0 / 1,2 / 1,3 / 2,0 (task 040c, 041, 042)', () {
    // I testi sono quelli del 040 (changelog punto 7, GLOSSARY «Sblocco in corso» e «Sblocco fatto»): in italiano «Sblocco in
    // corso» e «✓ Sblocco fatto», in tedesco «Wird entsperrt» e «✓ Entsperrt». Il layout misurato: da che testo la voce
    // va sotto il nome e quante righe fa; nessun `if` salta il controllo.
    const casi = <(String, BaStatoRigaBloccata, String, String, String)>[
      ('it · bloccata', BaStatoRigaBloccata.bloccata, 'Sblocca', 'Dario V.', 'in aprile'),
      ('it · in corso', BaStatoRigaBloccata.sbloccoInCorso, 'Sblocco in corso', 'Dario V.', 'in aprile'),
      ('it · fatto', BaStatoRigaBloccata.sbloccata, '✓ Sblocco fatto', 'Dario V.', 'in aprile'),
      ('de · bloccata', BaStatoRigaBloccata.bloccata, 'Entsperren', 'Dario V.', 'im April'),
      ('de · in corso', BaStatoRigaBloccata.sbloccoInCorso, 'Wird entsperrt', 'Dario V.', 'im April'),
      ('de · fatto', BaStatoRigaBloccata.sbloccata, '✓ Entsperrt', 'Dario V.', 'im April'),
      // 042, A127: l'errore sta al posto della data; la voce è «Riprova» / «Wiederholen». L'ultimo campo è il testo dell'errore.
      ('it · errore', BaStatoRigaBloccata.sbloccoNonRiuscito, 'Riprova', 'Dario V.', '! Sblocco non riuscito'),
      ('de · errore', BaStatoRigaBloccata.sbloccoNonRiuscito, 'Wiederholen', 'Dario V.', '! Nicht entsperrt'),
    ];
    // (la voce sta sotto il nome e la data?, righe della voce) per caso e scala: valori MISURATI con il font vero (041, A124).
    // La data è in sans 14 smorzato: **a 1,0 e a 1,2 la voce sta accanto** (a destra) in italiano e in tedesco, con nome, data e
    // voce su una riga ciascuno (la voce più larga è «Sblocco in corso», 125,5 dp a 1,2, con il nome a 67,7: ci stanno in 320 dp);
    // **da 1,3 sta sotto**, a ogni taglia. Nessuna parola spezzata. Prima, con la data in mono, la voce stava già sotto a 1,0.
    const attese = <String, (bool, int)>{
      'it · bloccata|1.0': (false, 1), 'it · bloccata|1.2': (false, 1), 'it · bloccata|1.3': (true, 1), 'it · bloccata|2.0': (true, 1),
      'it · in corso|1.0': (false, 1), 'it · in corso|1.2': (false, 1), 'it · in corso|1.3': (true, 1), 'it · in corso|2.0': (true, 1),
      'it · fatto|1.0': (false, 1), 'it · fatto|1.2': (false, 1), 'it · fatto|1.3': (true, 1), 'it · fatto|2.0': (true, 1),
      'de · bloccata|1.0': (false, 1), 'de · bloccata|1.2': (false, 1), 'de · bloccata|1.3': (true, 1), 'de · bloccata|2.0': (true, 1),
      'de · in corso|1.0': (false, 1), 'de · in corso|1.2': (false, 1), 'de · in corso|1.3': (true, 1), 'de · in corso|2.0': (true, 1),
      'de · fatto|1.0': (false, 1), 'de · fatto|1.2': (false, 1), 'de · fatto|1.3': (true, 1), 'de · fatto|2.0': (true, 1),
      'it · errore|1.0': (false, 1), 'it · errore|1.2': (false, 1), 'it · errore|1.3': (true, 1), 'it · errore|2.0': (true, 1),
      'de · errore|1.0': (false, 1), 'de · errore|1.2': (false, 1), 'de · errore|1.3': (true, 1), 'de · errore|2.0': (true, 1),
    };

    // La riga in ERRORE (042, A127; testo tedesco 044, A138), valori MISURATI a 360 dp con il font vero: (righe dell'errore, una
    // parola dell'errore spezzata?). Italiano «! Sblocco non riuscito»: una riga a 1,0 e a 1,3, due a 1,2 e a 2,0, nessuna parola
    // spezzata. Tedesco «! Nicht entsperrt» (044: sostituisce «! Entsperren misslungen», che a 1,2 andava su tre righe con il «!»
    // da solo): una riga a 1,0 (104,3 dp: la colonna è 112,9); **a 1,2 due righe**: la colonna dell'errore è 93,4 dp, il testo ne
    // vuole 125,1, «Nicht entsperrt» da solo 117,2 (non ci sta), quindi il «!» resta con «Nicht» («! Nicht» 49,4 dp / «entsperrt»
    // 72,3: con tre righe il «!» sarebbe solo); da 1,3 la voce va sotto e l'errore sta su una riga (135,6 dp), a 2,0 pure (208,5 dp).
    // Nessuna parola spezzata. **La soglia non si sposta** (`BaPersoneTokens.azioneSottoDa`, 1,3, è un valore di `tokens.dart`).
    // Nessun `if`: ogni caso ha il suo valore.
    const erroreMisure = <String, (int, bool)>{
      'it · errore|1.0': (1, false), 'it · errore|1.2': (2, false), 'it · errore|1.3': (1, false), 'it · errore|2.0': (2, false),
      'de · errore|1.0': (1, false), 'de · errore|1.2': (2, false), 'de · errore|1.3': (1, false), 'de · errore|2.0': (1, false),
    };

    Widget app(Widget riga, {required double testo}) => Directionality(
          textDirection: TextDirection.ltr,
          child: MediaQuery(
            data: MediaQueryData(size: const Size(360, 800), textScaler: TextScaler.linear(testo)),
            child: Align(
              alignment: Alignment.topLeft,
              child: SizedBox(width: BaLayoutTokens.larghezzaColonna(360), child: SingleChildScrollView(child: riga)),
            ),
          ),
        );

    for (final (etichetta, stato, voce, nome, data) in casi) {
      for (final scala in [1.0, 1.2, 1.3, 2.0]) {
        testWidgets('$etichetta a testo $scala', (tester) async {
          await tester.pumpWidget(app(
            BaRigaBloccata(
              nome: nome,
              iniziali: 'DV',
              data: data,
              stato: stato,
              sbloccoNonRiuscitoTesto: data,
              riprovaTesto: voce,
              sbloccaTesto: casi.firstWhere((c) => c.$1.startsWith(etichetta.substring(0, 2)) && c.$2 == BaStatoRigaBloccata.bloccata).$3,
              sbloccoInCorsoTesto: casi.firstWhere((c) => c.$1.startsWith(etichetta.substring(0, 2)) && c.$2 == BaStatoRigaBloccata.sbloccoInCorso).$3,
              sbloccoFattoTesto: casi.firstWhere((c) => c.$1.startsWith(etichetta.substring(0, 2)) && c.$2 == BaStatoRigaBloccata.sbloccata).$3,
              onSblocca: () {},
            ),
            testo: scala,
          ));
          expect(tester.takeException(), isNull);
          final riga = tester.getRect(find.byType(BaRigaBloccata));
          final n = tester.getRect(find.text(nome));
          final v = tester.getRect(find.text(voce));
          final d = tester.getRect(find.text(data));
          final sotto = v.top >= d.bottom - 0.5;
          expect(v.right, lessThanOrEqualTo(riga.right + 0.01), reason: 'la voce non esce dalla riga');
          expect(n.right, lessThanOrEqualTo(riga.right + 0.01));
          final p = tester.renderObject<RenderParagraph>(find.text(voce));
          final lunga = voce.split(' ').reduce((a, b) => a.length >= b.length ? a : b);
          expect(tester.getRect(find.text(voce)).width, greaterThanOrEqualTo(_larghezzaTesto(lunga, p.text.style!, scala: p.textScaler.scale(1)) - 0.5), reason: '«$lunga» non va spezzata');
          final atteso = attese['$etichetta|$scala']!;
          expect(sotto, atteso.$1, reason: 'sotto il nome, $etichetta a testo $scala');
          expect(_righe(tester, voce), atteso.$2, reason: 'righe della voce, $etichetta a testo $scala');
          expect(_righe(tester, nome), 1, reason: 'il nome su una riga, $etichetta a testo $scala');
          if (stato == BaStatoRigaBloccata.sbloccoNonRiuscito) {
            final misura = erroreMisure['$etichetta|$scala']!;
            expect(_righe(tester, data), misura.$1, reason: 'righe dell’errore, $etichetta a testo $scala');
            final pe = tester.renderObject<RenderParagraph>(find.text(data));
            final spezzata = data.split(' ').any((w) => _larghezzaTesto(w, pe.text.style!, scala: pe.textScaler.scale(1)) > d.width + 0.5);
            expect(spezzata, misura.$2, reason: 'una parola dell’errore spezzata, $etichetta a testo $scala');
            expect(find.text('in aprile'), findsNothing, reason: 'l’errore sostituisce la data');
          } else {
            expect(_righe(tester, data), 1, reason: 'la data su una riga, $etichetta a testo $scala');
          }
        });
      }
    }
  });

  group('BaPaginaAutorizzazioni e BaConfermaRevoca a 360 dp con il font vero: it e de, testo 1,0 / 1,3 / 2,0 (task 039e)', () {
    // Le stringhe sono quelle di design/handoff/037/Autorizzazioni 037.dc.html (italiano e tedesco). Le righe di
    // ogni testo, lo scorrimento e la posizione di «Revoca» sono i valori MISURATI con il font vero: nessun `if`
    // salta il controllo.
    const it = _TestiAut(
      marcatore: 'Impostazioni · Privacy',
      titolo: 'Autorizzazioni',
      rigaTitolo: 'Autorizzazione a parlare',
      riepilogo: 'Concessa il 12 novembre 2026, con il numero +39 ••• ••• 0000.',
      nonData: 'Non l’hai data. La dai quando vuoi parlare.',
      ascolto: 'Se ascolti soltanto, non registriamo niente.',
      registrazione: 'La registrazione e la trascrizione esistono solo quando parli.',
      revoca: 'Revoca',
      revocaL: 'Revoca l’autorizzazione',
      nonOra: 'Non ora',
      titoloRevoca: 'Revocare l’autorizzazione?',
      rv1: 'Non potrai più parlare finché non dai di nuovo l’autorizzazione.',
      rv2: 'Quello che hai già detto resta fino a quando è stato elaborato per la moderazione, poi si cancella.',
      rv3: 'Per riaverla rifai il passaggio completo: numero, codice e consenso.',
      dentroA: 'Se stai parlando, scendi dal palco: la voce si ferma. Resti in ascolto.',
      dentroB: 'Uscirai da questo DEN.',
    );
    const de = _TestiAut(
      marcatore: 'Einstellungen · Datenschutz',
      titolo: 'Berechtigungen',
      rigaTitolo: 'Erlaubnis zu sprechen',
      riepilogo: 'Erteilt am 12. November 2026, mit der Nummer +39 ••• ••• 0000.',
      nonData: 'Du hast sie nicht erteilt. Du erteilst sie, wenn du sprechen willst.',
      ascolto: 'Wenn du nur zuhörst, nehmen wir nichts auf.',
      registrazione: 'Aufnahme und Transkription gibt es nur, wenn du sprichst.',
      revoca: 'Widerrufen',
      revocaL: 'Erlaubnis widerrufen',
      nonOra: 'Nicht jetzt',
      titoloRevoca: 'Erlaubnis widerrufen?',
      rv1: 'Du kannst nicht mehr sprechen, bis du die Erlaubnis erneut erteilst.',
      rv2: 'Was du bereits gesagt hast, bleibt, bis es für die Moderation verarbeitet wurde; danach wird es gelöscht.',
      rv3: 'Um sie wieder zu erhalten, durchläufst du den ganzen Ablauf noch einmal: Nummer, Code und Einwilligung.',
      dentroA: 'Wenn du gerade sprichst, gehst du von der Bühne: die Stimme stoppt. Du hörst weiter zu.',
      dentroB: 'Du verlässt diesen DEN.',
    );

    // caso|scala → (righe dei testi nell'ordine dichiarato, la pagina scorre). Valori misurati con il font vero.
    // Pagina con: riga titolo, riepilogo, ascolto, registrazione, «Revoca». Pagina senza: riga titolo, riepilogo, ascolto.
    // Conferma: titolo (solo la pagina), paragrafi, «Revoca l'autorizzazione», «Non ora».
    const attese = <String, (List<int>, bool)>{
      'pagina con it|1.0': ([1, 2, 1, 2, 1], false),
      'pagina senza it|1.0': ([1, 1, 1], false),
      'conferma pagina it|1.0': ([1, 2, 3, 2, 1, 1], false),
      'conferma foglio A it|1.0': ([1, 2, 2, 2, 1, 1], false),
      'conferma foglio B it|1.0': ([1, 2, 1, 2, 1, 1], false),
      'pagina con it|1.3': ([1, 2, 2, 2, 1], false),
      'pagina senza it|1.3': ([1, 2, 2], false),
      'conferma pagina it|1.3': ([2, 2, 3, 2, 1, 1], false),
      'conferma foglio A it|1.3': ([1, 2, 2, 3, 1, 1], false),
      'conferma foglio B it|1.3': ([1, 2, 1, 3, 1, 1], false),
      'pagina con it|2.0': ([2, 3, 3, 3, 1], false),
      'pagina senza it|2.0': ([2, 2, 2], false),
      'conferma pagina it|2.0': ([2, 4, 6, 4, 2, 1], true),
      'conferma foglio A it|2.0': ([2, 4, 4, 5, 2, 1], true),
      'conferma foglio B it|2.0': ([2, 4, 2, 5, 2, 1], true),
      'pagina con de|1.0': ([1, 2, 2, 2, 1], false),
      'pagina senza de|1.0': ([1, 2, 1], false),
      'conferma pagina de|1.0': ([1, 2, 3, 3, 1, 1], false),
      'conferma foglio A de|1.0': ([1, 2, 3, 3, 1, 1], false),
      'conferma foglio B de|1.0': ([1, 2, 1, 3, 1, 1], false),
      'pagina con de|1.3': ([1, 2, 2, 2, 1], false),
      'pagina senza de|1.3': ([1, 2, 2], false),
      'conferma pagina de|1.3': ([1, 3, 4, 3, 1, 1], false),
      'conferma foglio A de|1.3': ([1, 3, 3, 3, 1, 1], false),
      'conferma foglio B de|1.3': ([1, 3, 1, 3, 1, 1], false),
      'pagina con de|2.0': ([2, 3, 3, 3, 1], false),
      'pagina senza de|2.0': ([2, 3, 2], false),
      'conferma pagina de|2.0': ([2, 4, 7, 5, 2, 1], true),
      'conferma foglio A de|2.0': ([2, 4, 5, 5, 2, 1], true),
      'conferma foglio B de|2.0': ([2, 4, 2, 5, 2, 1], true),
    };

    // I casi in cui il titolo del chiamante (come lo disegna `TitoloPagina`: stile stanza, taglia `BaScalaTokens.titolo`)
    // ha una parola più larga della colonna e va a capo a metà parola. Con il tetto a 1,6 (task 040c) **nessuno**: prima
    // del tetto, a 2,0, «l'autorizzazione?» (336,9 dp) in italiano e «Berechtigungen» (331,5 dp) in tedesco, contro 320.
    const titoloSpezzato = <String>{};

    // Come sopra, per il titolo «Autorizzazioni» / «Berechtigungen» della pagina (con e senza).
    const titoloPaginaSpezzato = <String>{};

    /// Il titolo del chiamante, come lo disegna il prototipo: lo stile stanza e la taglia dei titoli, ferma a 1,6.
    Widget titoloDelChiamante(String testo) => Builder(
          builder: (c) => Text(testo, textScaler: TextScaler.linear(BaScalaTokens.titolo(c)), style: BaTestoTokens.stanza),
        );

    /// Il titolo va a capo a metà parola: la sua larghezza è minore di quella della parola più lunga.
    bool titoloASpezzato(WidgetTester tester, String titolo) {
      final p = tester.renderObject<RenderParagraph>(find.text(titolo));
      final lunga = titolo.split(' ').reduce((a, b) => a.length >= b.length ? a : b);
      return tester.getRect(find.text(titolo)).width < _larghezzaTesto(lunga, p.text.style!, scala: p.textScaler.scale(1)) - 0.5;
    }

    void vista(WidgetTester tester, double scala) {
      tester.view.physicalSize = const Size(360, 800);
      tester.view.devicePixelRatio = 1;
      tester.platformDispatcher.textScaleFactorTestValue = scala;
      addTearDown(() {
        tester.view.reset();
        tester.platformDispatcher.clearTextScaleFactorTestValue();
      });
    }

    Widget app(Widget figlio) => WidgetsApp(
          color: BaColorTokens.fondoApp,
          pageRouteBuilder: <X>(settings, builder) => PageRouteBuilder<X>(
            settings: settings,
            pageBuilder: (context, _, _) => builder(context),
          ),
          home: figlio,
        );

    /// La parola più lunga di [testo] sta nella larghezza che il testo ha davvero (altrimenti è spezzata).
    void senzaParoleSpezzate(WidgetTester tester, String testo) {
      final p = tester.renderObject<RenderParagraph>(find.text(testo));
      final lunga = testo.split(RegExp(r'[ ·]+')).reduce((a, b) => a.length >= b.length ? a : b);
      expect(tester.getRect(find.text(testo)).width, greaterThanOrEqualTo(_larghezzaTesto(lunga, p.text.style!, scala: p.textScaler.scale(1)) - 0.5), reason: '«$lunga» non va spezzata');
    }

    /// Controlli comuni: ogni testo dentro lo schermo (360), nessuna parola spezzata, pillole alte almeno quanto l'area minima.
    void controlli(WidgetTester tester, List<String> testi) {
      for (final t in testi) {
        expect(tester.getRect(find.text(t)).right, lessThanOrEqualTo(360.01), reason: '«$t» non esce dallo schermo');
        senzaParoleSpezzate(tester, t);
      }
      for (final p in tester.widgetList<BaPillola>(find.byType(BaPillola))) {
        expect(tester.getRect(find.byWidget(p)).height, greaterThanOrEqualTo(BaControlloTokens.areaMinima));
        expect(tester.getRect(find.byWidget(p)).right, lessThanOrEqualTo(360.01));
        expect(tester.getRect(find.byWidget(p)).bottom, lessThanOrEqualTo(800.01), reason: 'le azioni non escono dallo schermo');
      }
    }

    bool scorre(WidgetTester tester) => tester.state<ScrollableState>(find.byType(Scrollable).first).position.maxScrollExtent > 0;

    void registra(String chiave, List<int> righe, bool scorreLaPagina) {
      final atteso = attese[chiave]!;
      expect(righe, atteso.$1, reason: chiave);
      expect(scorreLaPagina, atteso.$2, reason: chiave);
    }

    for (final (lingua, t) in [('it', it), ('de', de)]) {
      for (final scala in [1.0, 1.3, 2.0]) {
        testWidgets('$lingua, testo $scala: la pagina con l\'autorizzazione', (tester) async {
          vista(tester, scala);
          await tester.pumpWidget(app(BaPaginaAutorizzazioni.con(
            titolo: titoloDelChiamante(t.titolo),
            marcatore: t.marcatore,
            rigaTitolo: t.rigaTitolo,
            riepilogo: t.riepilogo,
            fraseAscolto: t.ascolto,
            fraseRegistrazione: t.registrazione,
            revocaTesto: t.revoca,
            onRevoca: () {},
          )));
          expect(tester.takeException(), isNull);
          final testi = [t.rigaTitolo, t.riepilogo, t.ascolto, t.registrazione, t.revoca];
          controlli(tester, testi);
          expect(titoloASpezzato(tester, t.titolo), titoloPaginaSpezzato.contains('$lingua|$scala'), reason: 'il titolo con, $lingua a testo $scala');
          registra('pagina con $lingua|$scala', [for (final x in testi) _righe(tester, x)], scorre(tester));
        });

        testWidgets('$lingua, testo $scala: la pagina senza autorizzazione (nessun tasto)', (tester) async {
          vista(tester, scala);
          await tester.pumpWidget(app(BaPaginaAutorizzazioni.senza(
            titolo: titoloDelChiamante(t.titolo),
            marcatore: t.marcatore,
            rigaTitolo: t.rigaTitolo,
            riepilogo: t.nonData,
            fraseAscolto: t.ascolto,
          )));
          expect(tester.takeException(), isNull);
          expect(find.byType(BaPillola), findsNothing);
          final testi = [t.rigaTitolo, t.nonData, t.ascolto];
          controlli(tester, testi);
          expect(titoloASpezzato(tester, t.titolo), titoloPaginaSpezzato.contains('$lingua|$scala'), reason: 'il titolo senza, $lingua a testo $scala');
          registra('pagina senza $lingua|$scala', [for (final x in testi) _righe(tester, x)], scorre(tester));
        });

        testWidgets('$lingua, testo $scala: la conferma come pagina', (tester) async {
          vista(tester, scala);
          await tester.pumpWidget(app(BaConfermaRevoca.pagina(
            titolo: titoloDelChiamante(t.titoloRevoca),
            paragrafi: [t.rv1, t.rv2],
            paragrafiMinori: [t.rv3],
            revocaTesto: t.revocaL,
            nonOraTesto: t.nonOra,
            onRevoca: () {},
            onNonOra: () {},
          )));
          expect(tester.takeException(), isNull);
          // Il titolo è del chiamante (qui lo stile di `TitoloPagina`): se ne misura se una parola va spezzata.
          final testi = [t.rv1, t.rv2, t.rv3, t.revocaL, t.nonOra];
          controlli(tester, testi);
          final titolo = tester.renderObject<RenderParagraph>(find.text(t.titoloRevoca));
          final lunga = t.titoloRevoca.split(' ').reduce((a, b) => a.length >= b.length ? a : b);
          final spezzato = tester.getRect(find.text(t.titoloRevoca)).width < _larghezzaTesto(lunga, titolo.text.style!, scala: titolo.textScaler.scale(1)) - 0.5;
          expect(spezzato, titoloSpezzato.contains('$lingua|$scala'), reason: 'il titolo, $lingua a testo $scala');
          registra('conferma pagina $lingua|$scala', [_righe(tester, t.titoloRevoca), for (final x in testi) _righe(tester, x)], scorre(tester));
        });

        for (final (nome, dentro) in [('A', t.dentroA), ('B', t.dentroB)]) {
          testWidgets('$lingua, testo $scala: la conferma come foglio, frase $nome', (tester) async {
            vista(tester, scala);
            await tester.pumpWidget(app(Align(
              alignment: Alignment.bottomCenter,
              child: BaConfermaRevoca.foglio(
                titoloFoglio: t.titoloRevoca,
                paragrafi: [t.rv1],
                fraseDaDentro: dentro,
                paragrafiMinori: [t.rv2],
                revocaTesto: t.revocaL,
                nonOraTesto: t.nonOra,
                onRevoca: () {},
                onNonOra: () {},
              ),
            )));
            await tester.pump();
            expect(tester.takeException(), isNull);
            final testi = [t.titoloRevoca, t.rv1, dentro, t.rv2, t.revocaL, t.nonOra];
            controlli(tester, testi);
            registra('conferma foglio $nome $lingua|$scala', [for (final x in testi) _righe(tester, x)], scorre(tester));
          });
        }
      }
    }
  });
  group('tutti i titoli a 360 dp con il font vero, testo 1,0 / 1,3 / 2,0, con il tetto 1,6 (task 040c)', () {
    // I titoli del prototipo (italiano, `T`) e i tedeschi delle tabelle dei testi (037, 039, 040), misurati negli
    // stili dei tre titoli (foglio 20, stanza 22, titoloSchermata 28). Ogni parola deve stare nei 320 dp della colonna
    // alla taglia che il titolo ha davvero: `BaScalaTokens.titolo` = la taglia del testo, ferma a 1,6.
    const den = 'Radio insonni', chi = 'Marta B.', nome = 'Marta B.';
    final titoli = <String>[
      T.emailTitolo,
      T.codiceTitolo,
      T.onboardingTitolo,
      T.terminiTitolo,
      T.nicknameTitolo,
      T.elencoTitolo,
      T.paAvvisoTitolo,
      T.paAvvisoCreaTitolo,
      T.paNumeroTitolo,
      T.paCodiceTitolo,
      T.paConsensoTitolo,
      T.impostazioniTitolo,
      T.autorizzazioniTitolo,
      T.revocaTitolo,
      T.vuoiParlareTitolo,
      T.bloccateTitolo,
      T.ingressoTitolo,
      T.aspettaTitolo,
      T.codeTitolo,
      T.tettoTitolo,
      T.codaPienaTitolo,
      T.creaTipoTitolo,
      T.creaNomeTitolo,
      T.creaQuandoTitolo,
      T.creaDettagliTitolo,
      T.creaInvitatiTitolo,
      T.creaRiepilogoTitolo,
      T.nonCreatoTitolo,
      T.gestisciTitolo,
      T.terminaTitolo,
      T.micFaseTitolo,
      T.chiusoTitolo,
      T.sospesoTitolo,
      T.linkTitolo,
      T.rubricaTitolo,
      T.invitoScadutoTitolo,
      T.invitoAnnullatoTitolo,
      T.simulazioniTitolo,
      T.temiTitolo,
      T.lingueTitolo,
      T.disponibileTitolo,
      T.disponibileConfermaTitolo,
      T.avvisiTitolo,
      T.avvisiSpentiTitolo,
      T.posRichiestaTitolo,
      T.viciniTitolo,
      T.turnoScadutoTitolo(den),
      T.passaTitolo(den),
      T.richiamoTitolo(chi, den),
      T.rimuoviTitolo(nome),
      T.avvisareTitolo(nome),
      T.invitoTitolo(chi, den),
      T.invitaATitolo(nome, den),
      T.creaDenPerInvitareTitolo(nome),
      T.avvisoTitolo(den),
      'Berechtigungen',
      'Erlaubnis widerrufen?',
      'Deine Warteschlangen und Wartelisten',
      'Du hast viele Warteschlangen offen',
      'Dein Zug in Radio insonni ist abgelaufen',
      'In die Warteliste',
      'Schulter an Schulter (Vorschlag)',
    ];
    // Il titolo di una pagina o di un foglio può essere qualunque (stanza 22, titoloSchedaPiccola 22, titoloScheda 24); i titoli a 28 sono solo quelli
    // della copertura dell'account (`BaSchermataCopertura`) e della pagina d'arrivo di un invito (`fuori_app`).
    final titoliA28 = <String>[T.chiusoTitolo, T.sospesoTitolo, T.revisioneTitolo, T.invitoTitolo(chi, den), T.invitoScadutoTitolo, T.invitoAnnullatoTitolo];
    final stili = {
      // 051c (D-065): i titoli dei fogli sono `titoloSchedaPiccola` (Bricolage 22) e quelli delle impostazioni `titoloScheda` (24).
      'titoloSchedaPiccola': (BaTestoTokens.titoloSchedaPiccola, titoli),
      'titoloScheda': (BaTestoTokens.titoloScheda, titoli),
      'stanza': (BaTestoTokens.stanza, titoli),
      'titoloSchermata': (BaTestoTokens.titoloSchermata, titoliA28),
    };
    const colonna = 360 - 2 * BaSpazioTokens.margineSchermo;
    // I titoli con una parola più larga della colonna: valore misurato, nessun `if`.
    const spezzati = <String>{};

    for (final scala in [1.0, 1.3, 2.0]) {
      test('a testo $scala nessuna parola di nessun titolo supera la colonna', () {
        final taglia = BaScalaTokens.maxTitolo < scala ? BaScalaTokens.maxTitolo : scala;
        final fuori = <String>{};
        for (final MapEntry(key: nomeStile, value: (stile, elenco)) in stili.entries) {
          for (final t in elenco) {
            for (final parola in t.split(' ')) {
              final w = _larghezzaTesto(parola, stile, scala: taglia);
              if (w > colonna) fuori.add('$nomeStile|$parola');
            }
          }
        }
        expect(fuori, spezzati, reason: 'a testo $scala');
      });
    }

    test('a 2,0 il titolo si ferma a 1,6: la taglia dei titoli', () {
      expect(BaScalaTokens.maxTitolo, 1.6);
      expect(_larghezzaTesto('Berechtigungen', BaTestoTokens.stanza, scala: 1.6), lessThanOrEqualTo(colonna));
      expect(_larghezzaTesto('Berechtigungen', BaTestoTokens.stanza, scala: 2.0), greaterThan(colonna), reason: 'senza il tetto si spezzerebbe');
      expect(_larghezzaTesto('l’autorizzazione?', BaTestoTokens.stanza, scala: 1.6), lessThanOrEqualTo(colonna));
      expect(_larghezzaTesto('l’autorizzazione?', BaTestoTokens.stanza, scala: 2.0), greaterThan(colonna), reason: 'senza il tetto si spezzerebbe');
    });
  });

  group('i titoli di Sipario con il font vero (050)', () {
    const colonna = 360.0 - 2 * 24; // il telefono più stretto, margini di 24
    test('le parole più lunghe dei titoli stanno nella colonna a 40 e a 36, a testo 1,0', () {
      for (final parola in ['Berechtigungen', 'Entdeckungen', 'Einstellungen', 'autorizzazione', 'conversations']) {
        for (final (nome, stile) in [('home 40', BaTestoTokens.titoloHome), ('stanza 36', BaTestoTokens.titoloStanza), ('hero 34', BaTestoTokens.titoloHero)]) {
          final w = _larghezzaTesto(parola, stile);
          // ignore: avoid_print
          print('MISURA titolo Sipario $nome · $parola: ${w.toStringAsFixed(1)} dp');
          expect(w, lessThanOrEqualTo(colonna), reason: '$nome · $parola');
        }
      }
    });
    test('Bricolage è caricato davvero: un titolo a 36 è più alto del corpo e diverso da Instrument Sans', () {
      final bricolage = _larghezzaTesto('Cucina di notte', BaTestoTokens.titoloStanza);
      final instrument = _larghezzaTesto('Cucina di notte', BaTestoTokens.stanza.copyWith(fontSize: 36));
      expect(bricolage, isNot(closeTo(instrument, 0.5)));
    });
  });

  // ---------------------------------------------------------------------------------------------------------------
  // La stanza a testo grande (054c, D-068): il palco non scorre mai, tutte le sagome stanno a schermo. La stanza è
  // quella vera del prototipo (`PaginaStanza`), con 8 persone, io sul palco, il font vero. I diametri sono **misurati**
  // (±2), non quelli del modello di Design: dove sono più grandi è un vantaggio (report 054c).
  group('la stanza a testo grande, con il font vero (054c)', () {
    // (larghezza, altezza, scala, con la fascia «chi mi sente») → diametro misurato.
    const misure = <(double, double, double, bool, double)>[
      (360, 640, 1.3, false, 88.0), (360, 640, 1.5, false, 88.0), (360, 640, 1.6, false, 88.0), (360, 640, 1.8, false, 88.0), (360, 640, 2.0, false, 76.0),
      (360, 640, 1.3, true, 88.0), (360, 640, 1.5, true, 66.1), (360, 640, 1.6, true, 70.1), (360, 640, 1.8, true, 65.7), (360, 640, 2.0, true, 46.7),
      (375, 667, 2.0, false, 85.9), (375, 667, 2.0, true, 56.6),
      (744, 1133, 2.0, false, 132.0), (744, 1133, 2.0, true, 132.0),
    ];

    Future<({StatoProto stato, BaDisposizionePalco palco, Rect rettPalco})> apri(WidgetTester tester, double w, double h, double scala, {required bool fascia, int persone = 8, String nome = 'Cucina di notte', bool suInvito = false}) async {
      tester.view.physicalSize = Size(w, h);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final stato = StatoProto();
      stato.den.add(Den(id: 'x', nome: nome, palco: const [], inAscolto: 14, suInvito: suInvito));
      stato.entraInDen(stato.denPerId('x')!);
      stato.daiLAutorizzazione();
      final altri = stato.denPerId('tavolo')!.palco;
      stato.palco = [...altri.sublist(0, persone - 1), stato.io];
      stato.ruolo = Ruolo.sulPalco;
      stato.inGruppo = fascia;
      await tester.pumpWidget(Directionality(
        textDirection: TextDirection.ltr,
        child: MediaQuery(
          data: MediaQueryData(size: Size(w, h), textScaler: TextScaler.linear(scala)),
          child: ColoredBox(color: BaColorTokens.fondoApp, child: ProtoScope(stato: stato, child: const PaginaStanza(den: 'x'))),
        ),
      ));
      await tester.pump();
      final r = tester.getRect(find.byType(BaPalco));
      return (stato: stato, palco: disponiPalco(persone: persone, scatola: r.size, larghezzaSchermo: w), rettPalco: r);
    }


    for (final (w, h, scala, fascia, atteso) in misure) {
      testWidgets('${w.toInt()} × ${h.toInt()}, testo $scala, 8 persone${fascia ? ', con la fascia' : ''}: sagome da ${atteso.toStringAsFixed(1)} dp, niente scorre né sfora', (tester) async {
        final r = await apri(tester, w, h, scala, fascia: fascia);
        // ignore: avoid_print
        print('MISURA 054c ${w.toInt()}x${h.toInt()} testo $scala fascia=$fascia: diametro ${r.palco.diametro.toStringAsFixed(1)}');
        expect(r.palco.diametro, closeTo(atteso, 2), reason: 'la misura con il font vero');
        expect(r.palco.diametro, greaterThanOrEqualTo(BaPresenzaTokens.minimo), reason: 'mai sotto 32');
        expect(r.palco.sfora, isFalse, reason: 'tutte le sagome stanno nella scatola del palco');
        expect(find.byType(Scrollable), findsNothing, reason: 'il palco non scorre mai (regola 8)');
        expect(tester.takeException(), isNull, reason: 'nessun overflow');
        expect(find.byType(BaPresenza), findsNWidgets(8), reason: 'otto sagome, mai un «+N»');
        // Titolo, riga delle informazioni, azioni e (se c'è) la fascia stanno dentro lo schermo.
        for (final t in [BaIntestazione, BaRigaInformazioni, BaBarraAzioni, if (fascia) BaFasciaAttesa]) {
          final rect = tester.getRect(find.byType(t));
          expect(rect.top, greaterThanOrEqualTo(0), reason: '$t dentro, in alto');
          expect(rect.bottom, lessThanOrEqualTo(h), reason: '$t dentro, in basso');
        }
        // L'ordine, dall'alto: intestazione, informazioni, palco, (fascia,) azioni; niente si sovrappone.
        expect(tester.getRect(find.byType(BaRigaInformazioni)).bottom, lessThanOrEqualTo(r.rettPalco.top + 0.5));
        expect(r.rettPalco.bottom, lessThanOrEqualTo(tester.getRect(find.byType(BaBarraAzioni)).top + 0.5));
        // La fascia compatta è di parole e quanto basta; la frase intera resta il nome per lo screen reader.
        if (fascia) {
          expect(find.text(T.fasciaAttesaBreve), findsOneWidget);
          expect(find.text(T.fasciaAttesa), findsNothing, reason: 'la seconda riga cede al nome');
        }
        // La riga di stato e «N in ascolto» si sono fuse nella riga delle informazioni.
        expect(find.byType(BaRigaStato), findsNothing);
        expect(find.byType(BaPubblico), findsNothing);
        expect(find.byType(BaRigaInformazioni), findsOneWidget);
        expect(find.text('IN CORSO'), findsOneWidget, reason: '«In corso» resta da 1,3 in su');
      });
    }

    for (final scala in [1.0, 1.29]) {
      testWidgets('a testo $scala la stanza è com\'è: riga di stato e pubblico al loro posto, il marcatore visibile', (tester) async {
        await apri(tester, 360, 896, scala, fascia: false);
        expect(find.byType(BaRigaStato), findsOneWidget);
        expect(find.byType(BaPubblico), findsOneWidget);
        expect(find.byType(BaRigaInformazioni), findsNothing);
        expect(find.text('ENTRA CHIUNQUE'), findsOneWidget);
        expect(tester.takeException(), isNull);
      });
    }

    // 058c, punto 8: la stanza con la fascia a una riga («Ti sente il gruppo»), titolo lungo, 8 persone: diametro, y e altezza del
    // palco (il rettangolo che contiene le sagome, non la scatola) e altezza della fascia. Servono a verificare la tabella
    // di A177 di Design (a 2,0: 123–295 a 640 e 261–691 a 744, che sono del modello: qui le misure del codice).
    // (larghezza, altezza, scala, diametro, alto delle sagome, basso delle sagome, altezza della fascia)
    const palcoConFascia = <(double, double, double, double, double, double, double)>[
      (360, 640, 1.0, 47.8, 197, 357, 84), (360, 640, 1.3, 74.1, 181, 413, 72), (360, 640, 2.0, 46.7, 140, 297, 72),
      (375, 667, 1.0, 71.6, 159, 384, 84), (375, 667, 1.3, 84.0, 181, 440, 72), (375, 667, 2.0, 56.6, 140, 324, 72),
      (744, 1133, 1.0, 132.0, 309, 700, 84), (744, 1133, 1.3, 132.0, 324, 714, 72), (744, 1133, 2.0, 132.0, 322, 713, 72),
    ];
    for (final (w, h, scala, d, alto, basso, fascia) in palcoConFascia) {
      testWidgets('058c: ${w.toInt()} × ${h.toInt()}, testo $scala, con la fascia: sagome da ${d.toStringAsFixed(1)} dp, palco da $alto a $basso, fascia ${fascia.toInt()}', (tester) async {
        final r = await apri(tester, w, h, scala, fascia: true, nome: 'Libri a voce alta e vinili');
        final centri = r.palco.centri;
        final y0 = r.rettPalco.top + centri.map((o) => o.dy).reduce((x, y) => x < y ? x : y) - r.palco.diametro / 2;
        final y1 = r.rettPalco.top + centri.map((o) => o.dy).reduce((x, y) => x > y ? x : y) + r.palco.diametro / 2;
        expect(r.palco.sfora, isFalse);
        expect(r.palco.diametro, closeTo(d, 2), reason: 'diametro misurato');
        expect(y0, closeTo(alto, 2), reason: 'alto delle sagome');
        expect(y1, closeTo(basso, 2), reason: 'basso delle sagome');
        expect(tester.getSize(find.byType(BaFasciaAttesa)).height, closeTo(fascia, 0.5), reason: 'compatta: una riga, 72 dp (BaAscoltoTokens.altezzaMinima)');
        expect(find.byType(Scrollable), findsNothing);
        expect(tester.takeException(), isNull);
      });
    }

    testWidgets('con 2 e 5 persone a 2,0 su 360 × 640 tutto sta a schermo e le sagome sono almeno 32', (tester) async {
      for (final n in [2, 5]) {
        final r = await apri(tester, 360, 640, 2.0, fascia: false, persone: n);
        expect(r.palco.diametro, greaterThanOrEqualTo(BaPresenzaTokens.minimo), reason: '$n persone');
        expect(r.palco.sfora, isFalse);
        expect(find.byType(Scrollable), findsNothing);
        expect(tester.takeException(), isNull);
        await tester.pumpWidget(const SizedBox());
      }
    });

    testWidgets('i nomi per lo screen reader delle righe tolte alla vista restano (D-067, 054c)', (tester) async {
      final semantica = tester.ensureSemantics();
      await apri(tester, 360, 640, 2.0, fascia: true);
      expect(find.bySemanticsLabel('Aperto: entra chiunque'), findsOneWidget);
      expect(find.bySemanticsLabel('8 sul palco'), findsOneWidget);
      expect(find.bySemanticsLabel('14 in ascolto'), findsOneWidget, reason: 'le cuffie con il numero');
      expect(find.bySemanticsLabel(T.tuMicSpento), findsOneWidget, reason: 'lo stato del microfono non si vede, si legge');
      expect(find.bySemanticsLabel(T.fasciaAttesaEtichetta), findsOneWidget, reason: 'la frase intera (tutte e due), anche se si vede la prima riga');
      expect(find.bySemanticsLabel(RegExp('Cucina di notte')), findsWidgets);
      expect(find.bySemanticsLabel('Aperto: entra chiunque'), findsOneWidget, reason: 'il lucchetto dice quello che il marcatore non mostra');
      // A171 (058): il DEN privato — il nome del lucchetto dice «Chiuso: su invito».
      await apri(tester, 360, 640, 2.0, fascia: true, suInvito: true);
      expect(find.bySemanticsLabel('Chiuso: su invito'), findsOneWidget);
      semantica.dispose();
    });

    // A169, decisione 057 (D-072): con la fascia, area sotto 700 dp e testo da 1,8 il titolo va su una riga con i
    // puntini e il margine sopra le azioni è xxs. Misure con il font vero, titolo lungo, 8 persone, 2,0: Design
    // attendeva 33 dp a 360 × 640 e 42 a 375 × 667 (modello); misurati 46,7 e 56,6 con la frase della fascia a una riga (058c): il titolo lungo ha la stessa altezza del corto.
    testWidgets('A169: fascia e titolo lungo a 360 × 640 (era `sfora`): ora una riga con i puntini, sagome da 32 in su, senza scorrere', (tester) async {
      final r = await apri(tester, 360, 640, 2.0, fascia: true, nome: 'Libri a voce alta e vinili');
      expect(r.palco.sfora, isFalse, reason: 'A169 (a): con la regola il titolo sta su una riga e le sagome non sforano');
      expect(r.palco.diametro, greaterThanOrEqualTo(BaPresenzaTokens.minimo), reason: 'a 640 il margine sul minimo 32 è di 1 dp');
      expect(r.palco.diametro, closeTo(46.7, 2), reason: 'misura 058c: 46,7 dp con la frase a una riga (Design 058 stimava circa 46)');
      final titolo = tester.widget<Text>(find.descendant(of: find.byType(BaIntestazione), matching: find.text('Libri a voce alta e vinili')));
      expect(titolo.maxLines, 1, reason: 'il titolo su una riga');
      expect(titolo.overflow, TextOverflow.ellipsis, reason: 'con i puntini');
      expect(find.byType(Scrollable), findsNothing);
      expect(tester.takeException(), isNull);
    });

    testWidgets('A169: a 375 × 667 con fascia e titolo lungo la regola dà 56,6 dp; senza fascia, sopra 700 dp o sotto 1,8 il titolo non cambia', (tester) async {
      final r = await apri(tester, 375, 667, 2.0, fascia: true, nome: 'Libri a voce alta e vinili');
      expect(r.palco.sfora, isFalse);
      expect(r.palco.diametro, closeTo(56.6, 2), reason: 'misura 058c: 56,6 dp con la frase a una riga (Design 058 stimava circa 55)');
      for (final (w, h, scala, fascia) in <(double, double, double, bool)>[(360, 640, 2.0, false), (360, 720, 2.0, true), (360, 640, 1.6, true)]) {
        await apri(tester, w, h, scala, fascia: fascia, nome: 'Libri a voce alta e vinili');
        final t = tester.widget<Text>(find.descendant(of: find.byType(BaIntestazione), matching: find.text('Libri a voce alta e vinili')));
        expect(t.maxLines, isNull, reason: 'fuori dalla regola il titolo è com\'era (${w.toInt()} × ${h.toInt()}, $scala, fascia $fascia)');
      }
      expect(tester.takeException(), isNull);
    });

    // La galleria (055c): la stanza finta compatta a 375 × 667 e 360 × 640, 8 persone,
    // con e senza la fascia. Con il font vero: con Ahem le righe sono più larghe e
    // la stanza finta non entra. La galleria ha in più la riga dell'indicatore (36 dp).
    // (altezza, fascia, diametro misurato, sfora): la galleria ha in più la riga dell'indicatore (36 dp). A 640 con la
    // fascia la stanza finta sforava (A169, 32,0); con la frase a una riga (058: «Ti sente il gruppo», fascia a 72 dp
    // invece di 92) sta a 44,1 dp senza sforare, anche con il margine di 8.
    for (final (altezza, fascia, atteso, sfora) in [(667.0, false, 83.3, false), (667.0, true, 54.0, false), (640.0, false, 73.4, false), (640.0, true, 44.1, false)]) {
      testWidgets('la galleria, stanza compatta a ${altezza.toInt()} dp${fascia ? ', con la fascia' : ''}: 8 persone, niente scorre, la barra è intera', (tester) async {
        tester.view.physicalSize = const Size(900, 1800);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        await tester.pumpWidget(const GalleriaApp());
        await tester.pump();
        Future<void> tocca(String testo) async {
          final f = find.text(testo).first;
          await tester.ensureVisible(f);
          await tester.tap(f);
          await tester.pump();
        }

        await tocca('BaPalco');
        for (var i = 0; i < 7; i++) {
          await tocca('Persone +');
        }
        await tocca('Testo 1,0'); // 2,0
        for (var i = 0; i < 6 && tester.getSize(find.byType(BaBarraAzioni)).height > 0; i++) {
          final stanza = tester.getRect(find.ancestor(of: find.byType(BaBarraAzioni), matching: find.byType(Container)).first);
          if (stanza.height == altezza) break;
          await tocca('Altezza: ${stanza.height.toInt()}');
        }
        if (fascia) await tocca('Fascia');
        await tester.pump();
        final palco = tester.getRect(find.byType(BaPalco));
        final barra = tester.getRect(find.byType(BaBarraAzioni));
        final disp = disponiPalco(persone: 8, scatola: palco.size, larghezzaSchermo: 360);
        debugPrint('MISURA 055c galleria ${altezza.toInt()} fascia=$fascia: scatola ${palco.size} diametro ${disp.diametro.toStringAsFixed(1)} sfora ${disp.sfora}');
        expect(find.byType(BaPresenza), findsNWidgets(8));
        expect(find.byType(BaRigaInformazioni), findsOneWidget);
        expect(find.byType(BaPubblico), findsNothing);
        expect(find.descendant(of: find.byType(BaPalco), matching: find.byType(Scrollable)), findsNothing, reason: 'il palco non scorre mai');
        expect(disp.diametro, closeTo(atteso, 2), reason: 'misura con il font vero');
        expect(disp.sfora, sfora);
        if (!sfora) expect(disp.diametro, greaterThanOrEqualTo(BaPresenzaTokens.minimo), reason: 'ogni sagoma almeno 32');
        expect(barra.height, greaterThan(0));
        expect(tester.takeException(), isNull);
      });
    }
  });

  // 059c, punto 10: il foglio A7 (avviso, numero, codice, consenso) a 360 × 640, con i tre secondari in colonna: quanti dp
  // di corpo si vedono sopra le azioni (la finestra dello scorrimento), a 1,0 e a 2,0. Solo misure: nessuna correzione.
  // Un caso solo che cicla su scale e passi (la suite resta sotto il tetto).
  group('il foglio A7 a 360 × 640: la finestra del corpo sopra le azioni (059c)', () {
    testWidgets('avviso, numero, codice e consenso, a 1,0 e a 2,0: il corpo si vede, le azioni stanno dentro lo schermo', (tester) async {
      tester.view.physicalSize = const Size(360, 640);
      tester.view.devicePixelRatio = 1;
      addTearDown(() {
        tester.view.reset();
        tester.platformDispatcher.clearTextScaleFactorTestValue();
      });
      final finestre = <String, double>{};
      for (final scala in [1.0, 2.0]) {
        tester.platformDispatcher.textScaleFactorTestValue = scala;
        await tester.pumpWidget(WidgetsApp(
          color: BaColorTokens.fondoApp,
          pageRouteBuilder: <R>(settings, builder) =>
              PageRouteBuilder<R>(settings: settings, pageBuilder: (context, _, _) => builder(context)),
          home: Builder(builder: (context) => Center(
                child: BaTouchable(
                  semanticsLabel: 'apri',
                  onTap: () => apriFoglioPartecipante(context, perCreare: false, alTermine: () {}),
                  child: const SizedBox(width: 80, height: 80),
                ),
              )),
        ));
        await tester.tap(find.byType(BaTouchable));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 400));

        double finestra() {
          final corpo = tester.getSize(find.descendant(of: find.byType(BaFoglio), matching: find.byType(SingleChildScrollView)).first).height;
          expect(tester.getRect(find.descendant(of: find.byType(BaFoglio), matching: find.text(T.nonOra))).bottom, lessThanOrEqualTo(640), reason: 'l\'ultima azione sta dentro lo schermo');
          return corpo;
        }

        Future<void> tocca(String testo) async {
          await tester.tap(find.descendant(of: find.byType(BaFoglio), matching: find.text(testo)));
          await tester.pump();
          await tester.pump(const Duration(milliseconds: 50));
        }

        Future<void> scrivi(String testo, {int quale = 0}) async {
          await tester.enterText(find.descendant(of: find.byType(BaFoglio), matching: find.byType(EditableText)).at(quale), testo);
          await tester.pump();
        }

        finestre['avviso $scala'] = finestra();
        await tocca(T.continua);
        finestre['numero $scala'] = finestra();
        await scrivi('320 000 0000');
        await tocca(T.paNumeroAzione);
        finestre['codice $scala'] = finestra();
        await scrivi(T.codiceGiusto);
        await tocca(T.conferma);
        finestre['consenso $scala'] = finestra();
        expect(find.text(T.paConsensoSali), findsOneWidget);
        expect(tester.takeException(), isNull);
        await tocca(T.nonOra);
        await tester.pump(const Duration(milliseconds: 400));
      }
      expect(finestre.length, 8);
      for (final e in finestre.entries) {
        expect(e.value, greaterThan(0), reason: e.key);
      }
    });
  });

  // 060c, punto 9: nel disegno di Design (B1) il valore a destra («Consentito», «Chi conosco») si taglia sul bordo a 2,0. Qui si
  // misura la pagina vera, col font vero, a 360 × 640: a 1,0 il valore sta a destra dell'etichetta, a 2,0 scende **sotto**, e a
  // nessuna scala esce dal bordo destro della colonna. Solo misure: nessuna correzione. Un caso solo che cicla sulle scale.
  group('Impostazioni a 360 × 640: le righe con valore (060c)', () {
    testWidgets('a 1,0 e a 2,0 il valore non esce dal bordo; a 2,0 sta sotto l\'etichetta', (tester) async {
      tester.view.physicalSize = const Size(360, 640);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      const righe = [(T.lingua, T.italiano), (T.microfono, T.consentito), (T.chiPuoTrovarmi, T.visConosco)];
      final margine = BaLayoutTokens.margine(360);
      for (final scala in [1.0, 2.0]) {
        await tester.pumpWidget(Directionality(
          textDirection: TextDirection.ltr,
          child: MediaQuery(
            data: MediaQueryData(size: const Size(360, 640), textScaler: TextScaler.linear(scala)),
            child: ProtoScope(stato: StatoProto(), child: const PaginaImpostazioni()),
          ),
        ));
        await tester.pump();
        expect(tester.takeException(), isNull, reason: 'testo $scala');
        expect(find.text(T.indietro), findsNothing, reason: 'B1 è la radice della scheda «Io»: niente «Indietro» (060c)');
        // Senza il secondario la lista guadagna spazio (misura col font vero a 360 × 640: a 2,0 da 330 a 427 dp, +97; a 1,0 da 358 a 442, +84).
        if (scala >= 2.0) expect(tester.getSize(find.byType(SingleChildScrollView).first).height, greaterThan(420), reason: 'la lista di B1 a 2,0 ha più spazio');
        for (final (etichetta, valore) in righe) {
          final e = tester.getRect(find.text(etichetta).first);
          final v = tester.getRect(find.text(valore).first);
          expect(v.right, lessThanOrEqualTo(360 - margine + 0.5), reason: '«$valore» a testo $scala non esce dal bordo destro');
          expect(v.left, greaterThanOrEqualTo(margine - 0.5), reason: '«$valore» a testo $scala non esce dal bordo sinistro');
          if (scala >= 2.0) {
            expect(v.top, greaterThanOrEqualTo(e.bottom - 0.5), reason: '«$valore» a 2,0 sta sotto «$etichetta»');
          } else {
            expect(v.left, greaterThanOrEqualTo(e.right), reason: '«$valore» a 1,0 sta a destra di «$etichetta» (060c: valore a destra)');
          }
        }
      }
    });
  });

}
