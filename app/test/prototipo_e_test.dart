import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ba/design_system/foglio.dart';
import 'package:ba/design_system/pillola.dart';
import 'package:ba/design_system/chip_scelta.dart';
import 'package:ba/design_system/tokens.dart';
import 'package:ba/prototipo/persone.dart';
import 'package:ba/prototipo/pagina_ingresso.dart';
import 'package:ba/prototipo/pagina_io.dart';
import 'package:ba/prototipo/stato.dart';
import 'package:ba/prototipo/testi.dart';

import 'prototipo_aiuti.dart';

// Gli avvisi sui DEN e la posizione nel prototipo navigabile (task 024e, 031 N1–N7 e Z1–Z4). Avvisi: mai per le
// persone (quelle sono il richiamo). Posizione: una zona, mai distanze da persone. Due test con app, ciascuno
// con scenari riuniti («// passo: …» e il nome del passo nel messaggio dell'expect; l'app si costruisce una volta);
// le regole dello stato hanno test senza app.

Finder _testo(String t) => find.textContaining(t);

// La posizione di un DEN sulla home (050): non è più nel marcatore ma nell'informazione con l'icona del segnaposto.
Finder _posizione(String parola) => find.text(parola);

void main() {
  testWidgets('gli avvisi sui DEN: la richiesta, il rifiuto, le notifiche spente dal telefono, il pannello, il banner e la stanza a microfono spento', (tester) async {
    final stato = await dentro(tester);
    final stanza = BaTestoTokens.stanza.fontSize!;

    // passo: «Avvisi sui DEN» sta sopra «Temi» e «Lingue dei DEN», parte spento e dice «Mai per le persone»
    await passo('«Avvisi sui DEN» sta sopra «Temi» e «Lingue dei DEN», parte spento e dice «Mai per le persone»', () async {
      await tocca(tester, 'Io');
      expect(stato.avvisiAccesi, isFalse, reason: 'passo: parte spento');
      final avvisi = tester.getTopLeft(find.text(T.avvisiTitolo)).dy;
      expect(avvisi, lessThan(tester.getTopLeft(find.text(T.temiRiga).first).dy), reason: 'passo: sopra «Temi»');
      expect(avvisi, lessThan(tester.getTopLeft(find.text(T.lingueRiga).first).dy), reason: 'passo: sopra «Lingue dei DEN»');
      expect(find.text(T.avvisiDescr), findsOneWidget, reason: 'passo: mai per le persone');
      expect(find.text(T.avvisiPersone), findsOneWidget, reason: 'passo: per le persone c\'è il richiamo');
    });

    // passo: la richiesta (N1): due frasi, «Consenti gli avvisi» e «Non ora» alla pari; «Non ora» è un rifiuto che porta a N2
    await passo('la richiesta (N1): due frasi, «Consenti gli avvisi» e «Non ora» alla pari; «Non ora» è un rifiuto che porta a N2', () async {
      await tocca(tester, T.avvisiTitolo);
      await sale(tester);
      expect(inFoglio(T.avvisiRichiestaP1), findsOneWidget, reason: 'passo: la frase sul perché');
      expect(tester.widget<Text>(inFoglio(T.avvisiRichiestaP2)).style?.fontSize, BaTestoTokens.minore.fontSize, reason: 'passo: la seconda è più piccola');
      expect(pillolaDi(tester, T.consentiAvvisi).variante, BaVariantePillola.chiara, reason: 'passo: 031 N1, alla pari (047): la principale è chiara');
      expect(secondarioNelFoglio(tester, T.nonOra).onTap, isNotNull, reason: 'passo: alla pari (060c): «Non ora» è il filetto di Sipario');
      await nelFoglio(tester, T.nonOra);
      await sale(tester);
      await sale(tester);
      expect(stato.permessoNotifiche, PermessoSistema.negato, reason: 'passo: «Non ora» è un rifiuto, senza colpa');
      expect(stato.avvisiAccesi, isFalse, reason: 'passo: restano spenti');
      expect(inFoglio(T.avvisiSpentiP1), findsOneWidget, reason: 'passo: N2');
      expect(inFoglio(T.avvisiSpentiP2), findsNothing, reason: 'passo: la frase «Se cambi idea…» è tolta (060c, A182)');
      expect(find.textContaining('ripensa'), findsNothing, reason: 'passo: nessun invito a ripensarci');
      await nelFoglio(tester, T.chiudi);
      await sale(tester);
      expect(stato.avvisiAccesi, isFalse, reason: 'passo: «Chiudi» non cambia nulla');
    });

    // passo: già rifiutato, l'interruttore apre N2; «Apri le impostazioni del telefono» simula il ritorno con il permesso dato
    await passo('già rifiutato, l\'interruttore apre N2; «Apri le impostazioni del telefono» simula il ritorno con il permesso dato', () async {
      await tocca(tester, T.avvisiTitolo);
      await sale(tester);
      expect(inFoglio(T.avvisiSpentiTitolo), findsOneWidget, reason: 'passo: N2 direttamente');
      principaleESecondario(tester, T.apriImpostazioniTelefono, T.chiudi, variante: BaVariantePillola.chiara); // 031 N2 (060c: F3)
      expect(secondarioNelFoglio(tester, T.chiudi).onTap, isNotNull, reason: '031 N2 (060c): «Chiudi» è il filetto di Sipario');
      await nelFoglio(tester, T.apriImpostazioniTelefono);
      await sale(tester);
      expect(stato.permessoNotifiche, PermessoSistema.consentito, reason: 'passo: permesso dato');
      expect(stato.avvisiAccesi, isTrue, reason: 'passo: acceso');
    });

    // passo: notifiche spente dal telefono (N5): l'interruttore resta com'è, la frase con la via d'uscita; poi torna tutto
    await passo('notifiche spente dal telefono (N5): l\'interruttore resta com\'è, la frase con la via d\'uscita; poi torna tutto', () async {
      expect(find.text(T.notificheSpente), findsNothing, reason: 'passo: con il permesso nessuna frase');
      await tocca(tester, T.simNotificheNo);
      expect(stato.avvisiAccesi, isTrue, reason: 'passo: l\'interruttore resta com\'è');
      expect(find.text(T.notificheSpente), findsOneWidget, reason: 'passo: la frase');
      expect(pillolaDi(tester, T.apriImpostazioniTelefono).onTap, isNotNull, reason: 'passo: la via d\'uscita');
      await tocca(tester, T.simNotificheSi);
      expect(find.text(T.notificheSpente), findsNothing, reason: 'passo: tornato il permesso, la frase se ne va');
    });

    // passo: il tasto del pannello è inattivo con la ragione scritta (avvisi spenti, notifiche spente, nessun tema) e poi attivo
    await passo('il tasto del pannello è inattivo con la ragione scritta (avvisi spenti, notifiche spente, nessun tema) e poi attivo', () async {
      stato.impostaAvvisi(false);
      await tester.pump();
      expect(pillolaDi(tester, T.simAvviso).onTap, isNull, reason: 'passo: avvisi spenti');
      expect(_testo('gli avvisi sui DEN sono spenti'), findsOneWidget, reason: 'passo: la ragione');
      stato.impostaAvvisi(true);
      stato.impostaPermessoNotifiche(PermessoSistema.negato);
      await tester.pump();
      expect(pillolaDi(tester, T.simAvviso).onTap, isNull, reason: 'passo: notifiche spente');
      expect(_testo('spente dal telefono'), findsWidgets, reason: 'passo: la ragione');
      stato.impostaPermessoNotifiche(PermessoSistema.consentito);
      await tester.pump();
      expect(pillolaDi(tester, T.simAvviso).onTap, isNull, reason: 'passo: nessun tema');
      expect(_testo('nessun tema né lingua scelti'), findsOneWidget, reason: 'passo: la ragione');
      stato.scegliTema('Cucina');
      await tester.pump();
      expect(pillolaDi(tester, T.simAvviso).onTap, isNotNull, reason: 'passo: ora è attivo');
    });

    // passo: l'avviso parla del tema, mai di una persona; il tocco porta nella stanza fra il pubblico, a microfono spento
    await passo('l\'avviso parla del tema, mai di una persona; il tocco porta nella stanza fra il pubblico, a microfono spento', () async {
      await tocca(tester, T.simAvviso);
      final frase = T.bannerAvviso('Cucina');
      expect(find.text(frase), findsOneWidget, reason: 'passo: il banner');
      for (final c in contatti) {
        expect(frase.contains(c.nome), isFalse, reason: 'passo: nessuna persona (${c.nome})');
      }
      await tocca(tester, frase);
      expect(stato.denCorrente?.id, 'cucina', reason: 'passo: nel DEN');
      expect(stato.ruolo, Ruolo.pubblico, reason: 'passo: fra il pubblico');
      expect(stato.micAcceso, isFalse, reason: 'passo: a microfono spento');
      expect(find.text(frase), findsNothing, reason: 'passo: il banner se ne va');
    });

    // passo: l'avviso per lingua: titolo il nome del DEN, la frase della lingua, senza azioni; se c'è anche il tema, un solo avviso con la frase del tema
    await passo('l\x27avviso per lingua: titolo il nome del DEN, la frase della lingua, senza azioni; con il tema, un solo avviso con la frase del tema', () async {
      stato.scegliTema('Cucina');
      stato.scegliTema('Musica');
      stato.scegliLingua('tedesco');
      stato.scegliTema('Cucina');
      stato.scegliTema('Musica');
      await tester.pump();
      await tocca(tester, T.simAvviso);
      expect(find.text(T.bannerAvvisoLingua('tedesco')), findsOneWidget, reason: 'passo: la frase della lingua');
      expect(find.text('Radio insonni'), findsWidgets, reason: 'passo: il titolo è il nome del DEN');
      expect(find.textContaining('sul tema'), findsNothing, reason: 'passo: un solo avviso, quello della lingua');
      stato.togliBanner();
      stato.scegliTema('Notte');
      stato.arrivaUnAvviso();
      await tester.pump();
      expect(find.text(T.bannerAvviso('Notte')), findsOneWidget, reason: 'passo: con il tema vale la frase del tema');
      expect(find.textContaining('in tedesco'), findsNothing, reason: 'passo: mai due frasi per lo stesso DEN');
      stato.togliBanner();
      stato.scegliTema('Notte');
      stato.scegliLingua('tedesco');
      stato.scegliTema('Cucina');
      await tester.pump();
    });

    // passo: da una stanza l'avviso apre «Vuoi passare di qua?», senza «pochi secondi»; «Passa» porta nel DEN avvisato
    await passo('da una stanza l\'avviso apre «Vuoi passare di qua?», senza «pochi secondi»; «Passa» porta nel DEN avvisato', () async {
      stato.scegliTema('Musica');
      await tester.pump();
      await tocca(tester, T.simAvviso);
      await tocca(tester, T.bannerAvviso('Musica'));
      await sale(tester);
      expect(inFoglio(T.avvisoTitolo('Fra due turni')), findsOneWidget, reason: 'passo: il titolo');
      expect(inFoglio(T.richiamoP1), findsOneWidget, reason: 'passo: la frase');
      final passaDi = tester.widget<BaPillola>(find.descendant(of: find.byType(BaFoglio), matching: find.widgetWithText(BaPillola, T.passa)).first);
      final restaDi = tester.widget<BaPillola>(find.descendant(of: find.byType(BaFoglio), matching: find.widgetWithText(BaPillola, T.restaQui)).first);
      expect(passaDi.variante, BaVariantePillola.chiara, reason: 'passo: K6, «Passa» è la principale, chiara (047)');
      expect(restaDi.variante, BaVariantePillola.attiva, reason: 'passo: K6, «Resta qui» alla pari di «Passa» (047: chiara e attiva)');
      expect(passaDi.onTap, isNotNull, reason: 'passo: K6, «Passa» attiva');
      expect(restaDi.onTap, isNotNull, reason: 'passo: K6, «Resta qui» attiva');
      expect(find.textContaining('pochi secondi'), findsNothing, reason: 'passo: nessuna finestra di secondi');
      await nelFoglio(tester, T.passa);
      await sale(tester);
      expect(stato.denCorrente?.id, 'fra', reason: 'passo: passato');
      expect(stato.micAcceso, isFalse, reason: 'passo: a microfono spento');
    });

    // passo: la pagina della zona ha il titolo a 24 (060c: titoloScheda)
    await passo('la pagina della zona ha il titolo a 24', () async {
      stato.esciDallaStanza();
      stato.vai(const Rotta(Pagina.zona));
      await tester.pump();
      expect(tester.widget<Text>(find.text(T.zonaAbituale).first).style!.fontSize, BaTestoTokens.titoloScheda.fontSize, reason: 'passo: titolo di una pagina di «Io» (060c)');
    });
  });

  testWidgets('la posizione: la richiesta, «vicino a te», il rifiuto con la zona abituale, la pagina della zona', (tester) async {
    final stato = await dentro(tester);

    // passo: di partenza la home non cambia: nessun «vicino a te», nessuna zona abituale, e la richiesta dal pannello
    await passo('di partenza la home non cambia: nessun «vicino a te», nessuna zona abituale, e la richiesta dal pannello', () async {
      expect(stato.permessoPosizione, PermessoSistema.nonChiesto, reason: 'passo: non chiesta');
      expect(_posizione('Vicino'), findsNothing, reason: 'passo: nessun marcatore');
      expect(_posizione('Zona abituale'), findsNothing, reason: 'passo: nessun marcatore');
      expect(find.text(T.viciniTitolo), findsNWidgets(2), reason: 'passo: nessun blocco (restano solo la pillola del filtro e il titolo della riga, 050)');
      expect(pillolaDi(tester, T.simHomeChiede).onTap, isNotNull, reason: 'passo: la richiesta si può aprire');
      await tocca(tester, T.simHomeChiede);
      await sale(tester);
      expect(inFoglio(T.posRichiestaTitolo), findsOneWidget, reason: 'passo: Z1 sopra l\'elenco');
      expect(inFoglio(T.posRichiestaP1), findsOneWidget, reason: 'passo: come si usa');
      expect(inFoglio(T.posRichiestaP2), findsNothing, reason: 'passo: la frase «Nessuno la vede…» è tolta (060c, A182)');
      expect(pillolaDi(tester, T.usaLaPosizione).variante, BaVariantePillola.chiara, reason: 'passo: 031 Z1, alla pari (047): la principale è chiara');
      expect(secondarioNelFoglio(tester, T.nonOra).onTap, isNotNull, reason: 'passo: alla pari (060c): «Non ora» è il filetto di Sipario');
      await nelFoglio(tester, T.usaLaPosizione);
      await sale(tester);
      expect(stato.permessoPosizione, PermessoSistema.consentito, reason: 'passo: consentita');
    });

    // passo: con la posizione il marcatore dei DEN vicini dice «vicino a te»; mai una distanza; il tasto ora è inattivo con la ragione
    await passo('con la posizione il marcatore dei DEN vicini dice «vicino a te»; mai una distanza; il tasto ora è inattivo con la ragione', () async {
      final vicini = stato.denVisibili.where((d) => d.vicino).length;
      expect(vicini, greaterThan(0), reason: 'passo: ci sono DEN vicini');
      expect(_posizione('Vicino'), findsNWidgets(vicini), reason: 'passo: il marcatore');
      expect(find.bySemanticsLabel('Cucina di notte. Aperto: entra chiunque. 5 sul palco. Cucina.'), findsOneWidget, reason: 'passo: la scheda intera, con il tema');
      expect(find.textContaining(RegExp(r'\d\s?(km|m)\b')), findsNothing, reason: 'passo: mai una distanza');
      expect(pillolaDi(tester, T.simHomeChiede).onTap, isNull, reason: 'passo: già data');
      expect(_testo('posizione ancora non chiesta'), findsOneWidget, reason: 'passo: la ragione');
    });

    // passo: GPS rifiutato (Z2): la zona abituale con «Cambia», senza colpa; i DEN della zona dicono «zona abituale»
    await passo('GPS rifiutato (Z2): la zona abituale con «Cambia», senza colpa; i DEN della zona dicono «zona abituale»', () async {
      await tocca(tester, T.simPosizioneNo);
      expect(find.text(T.viciniTitolo), findsNWidgets(3), reason: 'passo: il blocco, oltre alla pillola e al titolo della riga (050)');
      expect(find.text(T.zonaAbitualeMessaggio('Milano nord')), findsOneWidget, reason: 'passo: la frase');
      expect(_posizione('Vicino'), findsNothing, reason: 'passo: niente «vicino a te» senza posizione');
      final nord = stato.denVisibili.where((d) => d.zona == 'Milano nord').length;
      expect(_posizione('Zona abituale'), findsNWidgets(nord), reason: 'passo: i DEN di Milano nord');
      expect(schedeDenFinder(), findsNWidgets(stato.denVisibili.length), reason: 'passo: nessuna riga in meno');
    });

    // passo: «Cambia» porta alla zona: ricerca, scelta singola, e la home segue; «Chiudi» c'è
    await passo('«Cambia» porta alla zona: ricerca, scelta singola, e la home segue; «Indietro» c\'è', () async {
      await tocca(tester, T.cambia);
      expect(stato.corrente.pagina, Pagina.zona, reason: 'passo: la pagina della zona');
      expect(find.byType(RigaSceltaIo), findsNWidgets(3), reason: 'passo: tre zone, righe a tutta larghezza (060c)');
      expect(find.text(T.zonaFrase), findsOneWidget, reason: 'passo: una zona, mai un indirizzo');
      expect(find.textContaining('La scelta vale subito.'), findsOneWidget, reason: 'passo: la frase singolare del design');
      expect(find.text(T.indietro), findsNothing, reason: 'passo: l’azione in fondo è «Chiudi»');
      expect(find.byType(SecondarioIngresso), findsOneWidget, reason: 'passo: «Chiudi» è il filetto di Sipario (060c)');
      expect(secondarioDi(tester, T.chiudi).onTap, isNotNull, reason: 'passo: «Chiudi» è attiva');
      await tester.enterText(find.byType(EditableText).first, 'mon');
      await tester.pump();
      expect(find.byType(RigaSceltaIo), findsOneWidget, reason: 'passo: la ricerca restringe');
      await tester.enterText(find.byType(EditableText).first, '');
      await tester.pump();
      await tocca(tester, 'Milano sud');
      expect(stato.zona, 'Milano sud', reason: 'passo: scelta');
      final scelti = tester.widgetList<RigaSceltaIo>(find.byType(RigaSceltaIo)).where((c) => c.scelto).map((c) => c.testo);
      expect(scelti, ['Milano sud'], reason: 'passo: una sola zona');
      await tocca(tester, T.chiudi);
      expect(find.text(T.zonaAbitualeMessaggio('Milano sud')), findsOneWidget, reason: 'passo: la home dice la nuova zona');
      final sud = stato.denVisibili.where((d) => d.zona == 'Milano sud').length;
      expect(_posizione('Zona abituale'), findsNWidgets(sud), reason: 'passo: i DEN di Milano sud');
    });

    // passo: nelle impostazioni «Posizione attuale» e «Zona abituale»; non chiesta, la riga apre la richiesta e «Non ora» è un rifiuto
    await passo('nelle impostazioni «Posizione attuale» e «Zona abituale»; non chiesta, la riga apre la richiesta e «Non ora» è un rifiuto', () async {
      await tocca(tester, 'Io');
      expect(find.text(T.posizioneAttuale), findsOneWidget, reason: 'passo: la riga');
      expect(find.text(T.posNonAutorizzata), findsOneWidget, reason: 'passo: negata');
      expect(find.text('Milano sud'), findsOneWidget, reason: 'passo: la zona');
      stato.impostaPermessoPosizione(PermessoSistema.nonChiesto);
      await tester.pump();
      expect(find.text(T.posNonChiesta), findsOneWidget, reason: 'passo: non chiesta');
      await tocca(tester, T.posizioneAttuale);
      await sale(tester);
      expect(inFoglio(T.posRichiestaTitolo), findsOneWidget, reason: 'passo: la richiesta dalla riga');
      await nelFoglio(tester, T.nonOra);
      await sale(tester);
      expect(stato.permessoPosizione, PermessoSistema.negato, reason: 'passo: «Non ora» è un rifiuto');
    });
  });

  group('gli avvisi e la posizione (senza app)', () {
    test('i permessi partono non chiesti; «Consenti» accende, «Non ora» rifiuta senza accendere; tornare al login azzera', () {
      final s = StatoProto();
      expect(s.permessoNotifiche, PermessoSistema.nonChiesto);
      expect(s.permessoPosizione, PermessoSistema.nonChiesto);
      expect(s.avvisiAccesi, isFalse);
      s.rifiutaAvvisi();
      expect((s.permessoNotifiche, s.avvisiAccesi), (PermessoSistema.negato, false));
      s.consentiAvvisi();
      expect((s.permessoNotifiche, s.avvisiAccesi, s.avvisiAttivi), (PermessoSistema.consentito, true, true));
      s.impostaPermessoNotifiche(PermessoSistema.negato);
      expect(s.avvisiSpentiDalTelefono, isTrue, reason: 'acceso ma spente dal telefono');
      s.impostaPermessoPosizione(PermessoSistema.negato);
      s.scegliZona('Monza');
      s.esciDaBa();
      expect(s.permessoNotifiche, PermessoSistema.nonChiesto);
      expect(s.permessoPosizione, PermessoSistema.nonChiesto);
      expect(s.avvisiAccesi, isFalse);
      expect(s.zona, 'Milano nord');
    });

    test('l\'avviso è per un DEN pubblico su un tema scelto dove non sei già, mai per un privato né per una persona', () {
      final s = StatoProto()
        ..finisciAccesso('Sara')
        ..daiLAutorizzazione()
        ..consentiAvvisi();
      expect(s.denPerAvviso, isNull, reason: 'nessun tema');
      s.scegliTema('Cucina');
      expect(s.denPerAvviso?.id, 'cucina');
      s.entraInDen(s.denPerId('cucina')!);
      expect(s.denPerAvviso, isNull, reason: '«Cena senza fretta» è su invito: un avviso non rivela un privato');
      s.scegliTema('Notte');
      expect(s.denPerAvviso?.id, 'radio');
      s.arrivaUnAvviso();
      expect(s.banner?.tipo, TipoBanner.avviso);
      expect(s.banner?.chi, isNull, reason: 'mai una persona');
      s.impostaAvvisi(false);
      s.togliBanner();
      s.arrivaUnAvviso();
      expect(s.banner, isNull, reason: 'avvisi spenti');
    });

    test('l\x27avviso per lingua: un solo avviso per DEN, la frase del tema se corrisponde il tema, quella della lingua solo se corrisponde la lingua', () {
      final s = StatoProto()
        ..finisciAccesso('Sara')
        ..daiLAutorizzazione()
        ..consentiAvvisi();
      s.scegliLingua('tedesco');
      expect(s.ragioneAvvisoInattivo, isNull, reason: 'la sola lingua basta');
      expect(s.denPerAvviso?.id, 'radio');
      expect(s.avvisoPerLingua(s.denPerAvviso!), isTrue);
      expect(s.avvisoPerTema(s.denPerAvviso!), isFalse);
      s.scegliLingua('tedesco');
      s.scegliLingua('italiano');
      expect(s.denPerAvviso?.id, 'cucina');
      s.entraInDen(s.denPerId('cucina')!);
      expect(s.denPerAvviso?.id, 'fra', reason: '«Corridoio lungo» è su invito: mai per un privato');
      s.scegliTema('Musica');
      expect(s.avvisoPerTema(s.denPerAvviso!), isTrue, reason: 'tema e lingua insieme: vale il tema');
      expect(s.avvisoPerLingua(s.denPerAvviso!), isFalse, reason: 'una sola frase per DEN');
    });

    test('il marcatore della posizione: «vicino a te» solo con la posizione, «zona abituale» solo senza e solo nella zona', () {
      final s = StatoProto();
      final cucina = s.denPerId('cucina')!;
      final radio = s.denPerId('radio')!;
      expect(s.marcaPosizione(cucina), isNull, reason: 'non chiesta');
      s.impostaPermessoPosizione(PermessoSistema.consentito);
      expect(s.marcaPosizione(cucina), 'vicino a te');
      expect(s.marcaPosizione(radio), isNull, reason: 'non è vicino');
      s.impostaPermessoPosizione(PermessoSistema.negato);
      expect(s.marcaPosizione(cucina), 'zona abituale');
      expect(s.marcaPosizione(radio), isNull, reason: 'è in un\'altra zona');
      s.scegliZona('Milano sud');
      expect(s.marcaPosizione(cucina), isNull);
      expect(s.marcaPosizione(radio), 'zona abituale');
    });
  });
}
