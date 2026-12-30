import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ba/design_system/foglio.dart';
import 'package:ba/design_system/pillola.dart';
import 'package:ba/design_system/tokens.dart';
import 'package:ba/prototipo/stato.dart';
import 'package:ba/prototipo/testi.dart';

import 'prototipo_aiuti.dart';

// L'autorizzazione a parlare al volo nel prototipo navigabile (task 037c, 037 V, R, D, G, N; D-056, D-057, D-058):
// la pagina «Autorizzazioni», la revoca in un solo passo da fuori e da dentro un DEN (variante A: si resta in
// ascolto; variante B: si esce), il rientro che rifà il flusso completo, il passo facoltativo a fine registrazione e i
// testi senza «tipo di account». Due test con app, con scenari riuniti («// passo: …» e il nome del passo
// nell'expect; l'app si costruisce una volta); le regole dello stato e dei testi hanno test senza app.

/// Il flusso completo dopo l'avviso: numero, codice, consenso. [azione] è l'ultima. Parte dal foglio già aperto.
Future<void> _daiLAutorizzazione(WidgetTester tester, String azione, {bool conAvviso = true}) async {
  await sale(tester);
  if (conAvviso) await nelFoglio(tester, 'Continua');
  await tester.enterText(find.descendant(of: find.byType(BaFoglio), matching: find.byType(EditableText)).first, '320 000 0000');
  await tester.pump();
  await nelFoglio(tester, 'Ricevi il codice');
  await tester.enterText(campoCodice(), '123456');
  await tester.pump();
  await nelFoglio(tester, 'Conferma');
  await nelFoglio(tester, azione);
  await sale(tester);
}

/// Dalla stanza, come dopo «Altro → Impostazioni» (la voce c'è già: la prova `prototipo_test.dart`), alla pagina
/// «Autorizzazioni».
Future<void> _allePrivacy(WidgetTester tester, StatoProto stato) async {
  stato.vai(const Rotta(Pagina.impostazioni));
  await tester.pump();
  await tocca(tester, T.privacyRiga);
}

double _taglia(WidgetTester tester, String testo) => tester.widget<Text>(find.text(testo).first).style!.fontSize!;

void main() {
  testWidgets('la revoca da dentro un DEN: la A resta in ascolto, la B esce; il rientro rifà il flusso completo', (tester) async {
    var stato = await dentro(tester);

    // passo: la pagina «Autorizzazioni» ha il titolo a 24 e il riepilogo; «Revoca» sta in fondo, a filetto
    await passo('la pagina «Autorizzazioni» ha il titolo a 24 e il riepilogo; «Revoca» sta in fondo, a filetto', () async {
      await tocca(tester, 'Io');
      await tocca(tester, T.privacyRiga);
      expect(_taglia(tester, T.autorizzazioniTitolo), BaTestoTokens.titoloScheda.fontSize, reason: 'passo: titolo di una pagina delle impostazioni (051c, D-065)');
      expect(find.text(T.autorizzazioneRiga), findsOneWidget, reason: 'passo: cosa');
      expect(find.text(T.autorizzazioneRiepilogo), findsOneWidget, reason: 'passo: quando e con quale numero');
      expect(find.text('Concessa il 12 novembre 2026, con il numero +39 ••• ••• 0000.'), findsOneWidget, reason: 'passo: 038 punto 8, parola per parola');
      expect(find.textContaining('Data il'), findsNothing, reason: 'passo: 038 punto 8, non «Data il…»');
      expect(find.text(T.soloAscolto), findsNothing, reason: 'passo: la frase «Se ascolti soltanto…» è tolta (060c, A182)');
      expect(find.text(T.soloQuandoParli), findsNothing, reason: 'passo: la frase «La registrazione e la trascrizione…» è tolta (060c, A182)');
      expect(BaAutorizzazioniTokens.revocaConFiletto, isTrue, reason: 'passo: la regola');
      expect(find.widgetWithText(BaPillola, T.revoca), findsNothing, reason: 'passo: «Revoca» non è una pillola');
      expect(secondarioDi(tester, T.revoca).onTap, isNotNull, reason: 'passo: a filetto, mai la pillola chiara');
      expect(find.text(T.haiRevocato), findsNothing, reason: 'passo: nessuna revoca ancora');
    });

    // passo: variante A dal palco: un foglio con un solo passo; si scende dal palco, il microfono si spegne, si esce dalle code e si resta nella stanza
    await passo('variante A dal palco: un foglio con un solo passo; si scende dal palco, il microfono si spegne, si esce dalle code e si resta nella stanza', () async {
      stato = await dentro(tester);
      await tocca(tester, 'Cucina di notte');
      stato.saliSulPalco();
      stato.cambiaMic();
      stato.code = ['serra'];
      await tester.pump();
      expect(stato.micAcceso, isTrue, reason: 'passo: parlava');
      await _allePrivacy(tester, stato);
      await tocca(tester, T.revoca);
      await sale(tester);
      expect(inFoglio(T.revocaTitolo), findsOneWidget, reason: 'passo: D1');
      expect(inFoglio(T.revocaDentroA), findsOneWidget, reason: 'passo: la frase della A');
      expect(inFoglio(T.revocaDentroB), findsNothing, reason: 'passo: non quella della B');
      expect(inFoglio(T.revocaP2), findsNothing, reason: 'passo: la frase sui dati è tolta (060c, A182): nessuna promessa di cancellazione');
      expect(pillolaDi(tester, T.nonOra).variante, BaVariantePillola.chiara, reason: 'passo: D1, gerarchia invertita (047): «Non ora» è la chiara');
      expect(secondarioNelFoglio(tester, T.revocaAzione).onTap, isNotNull, reason: 'passo: D1, la revoca è il filetto, mai la chiara (047, D-056, 060c)');
      await nelFoglio(tester, T.nonOra);
      await sale(tester);
      expect(stato.haAutorizzazione, isTrue, reason: 'passo: «Non ora» non cambia niente');
      await tocca(tester, T.revoca);
      await sale(tester);
      await nelFoglio(tester, T.revocaAzione);
      await sale(tester);
      expect(stato.haAutorizzazione, isFalse, reason: 'passo: un solo tocco di conferma');
      expect(stato.ruolo, Ruolo.pubblico, reason: 'passo: sceso dal palco');
      expect(stato.micAcceso, isFalse, reason: 'passo: il microfono si spegne');
      expect(stato.palco.any((p) => p.id == 'io'), isFalse, reason: 'passo: non sei più sul palco');
      expect(stato.code, isEmpty, reason: 'passo: non si può più parlare: fuori dalle code');
      expect(stato.denCorrente?.id, 'cucina', reason: 'passo: si resta nella stanza');
      expect(stato.corrente.pagina, Pagina.stanza, reason: 'passo: la stanza, non le impostazioni');
      expect(find.text(T.haiRevocatoRestiInAscolto), findsOneWidget, reason: 'passo: D2, la frase ferma');
    });

    // passo: il rientro dopo la revoca rifà il flusso completo (avviso, numero, codice, consenso) e toglie la frase
    await passo('il rientro dopo la revoca rifà il flusso completo (avviso, numero, codice, consenso) e toglie la frase', () async {
      await tocca(tester, 'Sali sul palco');
      await sale(tester);
      expect(inFoglio(T.paAvvisoTitolo), findsOneWidget, reason: 'passo: P1 di nuovo');
      expect(inFoglio(T.paAvvisoSali), findsOneWidget, reason: 'passo: «Per parlare serve l\'autorizzazione…»');
      await _daiLAutorizzazione(tester, T.paConsensoSali);
      expect(stato.haAutorizzazione, isTrue, reason: 'passo: data di nuovo');
      expect(stato.ruolo, Ruolo.sulPalco, reason: 'passo: si sale');
      expect(stato.micAcceso, isFalse, reason: 'passo: a microfono spento (D-007)');
      expect(find.text(T.haiRevocatoRestiInAscolto), findsNothing, reason: 'passo: la frase non c\'è più');
    });

    // passo: variante B dietro lo stesso valore: dal pannello; la frase del foglio cambia e si esce all'elenco
    await passo('variante B dietro lo stesso valore: dal pannello; la frase del foglio cambia e si esce all\'elenco', () async {
      stato = await dentro(tester);
      expect(stato.revocaDaDentroRestaInAscolto, BaAutorizzazioniTokens.revocaDaDentroRestaInAscolto, reason: 'passo: parte dal token');
      await tocca(tester, T.simRevocaB);
      expect(stato.revocaDaDentroRestaInAscolto, isFalse, reason: 'passo: il tasto del pannello accende la B');
      await tocca(tester, 'Cucina di notte');
      await _allePrivacy(tester, stato);
      await tocca(tester, T.revoca);
      await sale(tester);
      expect(inFoglio(T.revocaDentroB), findsOneWidget, reason: 'passo: D3, «Uscirai da questo DEN.»');
      expect(inFoglio(T.revocaDentroA), findsNothing, reason: 'passo: non quella della A');
      await nelFoglio(tester, T.revocaAzione);
      await sale(tester);
      expect(stato.haAutorizzazione, isFalse, reason: 'passo: revocata');
      expect(stato.denCorrente, isNull, reason: 'passo: fuori dal DEN');
      expect(stato.corrente.pagina, Pagina.elenco, reason: 'passo: l\'elenco');
      expect(find.text(T.haiRevocato), findsOneWidget, reason: 'passo: D4, la frase ferma');
      expect(find.text('IN ASCOLTO'), findsOneWidget, reason: 'passo: l\'elenco dice «IN ASCOLTO»');
      await tocca(tester, 'Cucina di notte');
      expect(find.text(T.haiRevocato), findsNothing, reason: 'passo: entrando in una stanza la frase se ne va (nessun timer)');
    });
  });

  testWidgets('fine registrazione (D-057): «Vuoi poter parlare?» con «Verifica il numero ora» e «Non ora»', (tester) async {
    final hero = BaTestoTokens.titoloHero.fontSize!;

    // passo: dopo il nickname il passo facoltativo, a 34 (059c), con la chiara e «Non ora» a filetto
    await passo('dopo il nickname il passo facoltativo, a 34 (059c), con la chiara e «Non ora» a filetto', () async {
      final stato = await avvia(tester);
      await accedi(tester, passoParlare: false);
      expect(stato.corrente.pagina, Pagina.vuoiParlare, reason: 'passo: G1');
      expect(_taglia(tester, T.vuoiParlareTitolo), hero, reason: 'passo: titolo di pagina d\'ingresso (059c)');
      expect(find.text(T.vuoiParlareFrase), findsOneWidget, reason: 'passo: la frase');
      expect(find.text(T.soloAscolto), findsOneWidget, reason: 'passo: chi ascolta soltanto non è registrato');
      expect(pillolaDi(tester, T.verificaOra).variante, BaVariantePillola.chiara, reason: 'passo: 037 G1, alla pari (047): la principale è chiara');
      expect(secondarioDi(tester, T.nonOra).onTap, isNotNull, reason: 'passo: «Non ora» è un secondario a filetto (059c), attivo');
    });

    // passo: «Verifica il numero ora» riusa numero, codice e consenso (senza l'avviso e senza «Salirai a microfono spento») e porta all'elenco con «PUOI PARLARE»
    await passo('«Verifica il numero ora» riusa numero, codice e consenso (senza l\'avviso e senza «Salirai a microfono spento») e porta all\'elenco con «PUOI PARLARE»', () async {
      await tocca(tester, T.verificaOra);
      await sale(tester);
      expect(inFoglio(T.paNumeroTitolo), findsOneWidget, reason: 'passo: si parte dal numero');
      expect(inFoglio(T.paAvvisoTitolo), findsNothing, reason: 'passo: l\'avviso è la pagina di prima');
      expect(inFoglio(T.indietro), findsNothing, reason: 'passo: il primo passo non ha «Indietro»');
      await tester.enterText(find.descendant(of: find.byType(BaFoglio), matching: find.byType(EditableText)).first, '320 000 0000');
      await tester.pump();
      await nelFoglio(tester, 'Ricevi il codice');
      await tester.enterText(campoCodice(), '123456');
      await tester.pump();
      await nelFoglio(tester, 'Conferma');
      expect(inFoglio(T.paConsenso2), findsOneWidget, reason: 'passo: «Con il consenso puoi parlare. Se ascolti soltanto, non registriamo niente.»');
      expect(inFoglio(T.saliraiMicSpento), findsNothing, reason: 'passo: qui non si sale');
      await nelFoglio(tester, T.paConsensoCrea);
      await sale(tester);
      final stato = statoDi(tester);
      expect(stato.haAutorizzazione, isTrue, reason: 'passo: data');
      expect(stato.corrente.pagina, Pagina.elenco, reason: 'passo: l\'elenco');
      expect(find.text('PUOI PARLARE'), findsOneWidget, reason: 'passo: il marcatore');
    });

    // passo: «Non ora» porta all'elenco in ascolto, senza colpa, e la domanda non si ripresenta
    await passo('«Non ora» porta all\'elenco in ascolto, senza colpa, e la domanda non si ripresenta', () async {
      await avvia(tester);
      await accedi(tester, passoParlare: false);
      await tocca(tester, T.nonOra);
      final stato = statoDi(tester);
      expect(stato.haAutorizzazione, isFalse, reason: 'passo: non data');
      expect(stato.corrente.pagina, Pagina.elenco, reason: 'passo: l\'elenco');
      expect(find.text('IN ASCOLTO'), findsOneWidget, reason: 'passo: in ascolto');
      expect(find.text(T.vuoiParlareTitolo), findsNothing, reason: 'passo: la domanda non si ripresenta');
      await tocca(tester, 'Io');
      expect(find.text(T.parlareSenza), findsOneWidget, reason: 'passo: N3, senza «ascoltatore» né «partecipante»');
    });
  });

  testWidgets('la variante della revoca: la sequenza reale, la riga dello stato, «Torna all\'inizio»; l\'avviso dice che chi ascolta non è registrato', (tester) async {
    Finder riga(String variante) => find.textContaining(variante);
    // passo: la sequenza reale (accesso, «Non ora», palco con il flusso completo, tasto, Altro, Impostazioni, Privacy, Revoca): il foglio dice la B
    await passo('la sequenza reale: il foglio dice la B', () async {
      await avvia(tester);
      await accedi(tester);
      expect(riga(T.simVarianteA), findsOneWidget, reason: 'passo: la riga dello stato dice la A all\'inizio');
      await tocca(tester, 'Cucina di notte');
      await tocca(tester, 'Sali sul palco');
      await _daiLAutorizzazione(tester, T.paConsensoSali, conAvviso: true);
      final stato = statoDi(tester);
      expect(stato.ruolo, Ruolo.sulPalco, reason: 'passo: si è sul palco');
      await tocca(tester, T.simRevocaB);
      expect(stato.revocaDaDentroRestaInAscolto, isFalse, reason: 'passo: il tasto la porta alla B');
      expect(riga(T.simVarianteB), findsOneWidget, reason: 'passo: la riga dello stato dice la B');
      await altro(tester);
      await tocca(tester, 'Impostazioni');
      await tocca(tester, T.privacyRiga);
      await tocca(tester, T.revoca);
      await sale(tester);
      expect(inFoglio(T.revocaDentroB), findsOneWidget, reason: 'passo: «Uscirai da questo DEN.»');
      expect(inFoglio(T.revocaDentroA), findsNothing, reason: 'passo: non la frase della A');
    });

    // passo: la variante è dello strumento: «Torna all'inizio» non la riporta al token
    await passo('«Torna all\'inizio» non riporta la variante al token', () async {
      await nelFoglio(tester, T.nonOra);
      await sale(tester);
      await tocca(tester, "Torna all'inizio");
      expect(statoDi(tester).revocaDaDentroRestaInAscolto, isFalse, reason: 'passo: la B resta');
      expect(riga(T.simVarianteB), findsOneWidget, reason: 'passo: la riga lo dice');
      await accedi(tester);
      await tocca(tester, 'Cucina di notte');
      await tocca(tester, 'Sali sul palco');
      await _daiLAutorizzazione(tester, T.paConsensoSali);
      await altro(tester);
      await tocca(tester, 'Impostazioni');
      await tocca(tester, T.privacyRiga);
      await tocca(tester, T.revoca);
      await sale(tester);
      expect(inFoglio(T.revocaDentroB), findsOneWidget, reason: 'passo: dopo «Torna all\'inizio» il foglio dice ancora la B');
    });

    // passo: esciDaBa non la tocca; un secondo tocco sul tasto riporta la A
    await passo('esciDaBa non la tocca; un secondo tocco riporta la A', () async {
      final stato = statoDi(tester);
      stato.esciDaBa();
      expect(stato.revocaDaDentroRestaInAscolto, isFalse, reason: 'passo: esciDaBa lascia la variante');
      await tester.pump();
      await tocca(tester, T.simRevocaB);
      expect(stato.revocaDaDentroRestaInAscolto, isTrue, reason: 'passo: due tocchi, di nuovo la A');
      expect(riga(T.simVarianteA), findsOneWidget, reason: 'passo: la riga lo dice');
    });

    // passo: l'avviso di P1 (salire sul palco) e di R1 (creare un DEN) finisce con «Se ascolti soltanto…»
    await passo('l\'avviso di P1 e di R1 finisce con «Se ascolti soltanto, non registriamo niente.»', () async {
      await dentro(tester, autorizzato: false);
      await tocca(tester, 'Cucina di notte');
      await tocca(tester, 'Sali sul palco');
      await sale(tester);
      expect(inFoglio(T.paAvvisoTitolo), findsOneWidget, reason: 'passo: P1');
      expect(inFoglio(T.soloAscolto), findsOneWidget, reason: 'passo: P1 dice che chi ascolta non è registrato');
      expect(tester.getTopLeft(inFoglio(T.soloAscolto)).dy, greaterThan(tester.getTopLeft(inFoglio(T.paAvvisoSali)).dy), reason: 'passo: P1, dopo la prima frase');
      expect(inFoglio(T.paAvviso2), findsNothing, reason: 'passo: P1, «Mentre parli…» è tolta (059c, legale da informare)');
      expect(inFoglio(T.paAvviso3), findsNothing, reason: 'passo: P1, «Nessuna conversazione…» è tolta (059c)');
      await nelFoglio(tester, T.nonOra);
      await sale(tester);
      await dentro(tester, autorizzato: false);
      await tocca(tester, 'Crea un DEN');
      await sale(tester);
      expect(inFoglio(T.paAvvisoCreaTitolo), findsOneWidget, reason: 'passo: R1');
      expect(inFoglio(T.soloAscolto), findsOneWidget, reason: 'passo: R1 dice che chi ascolta non è registrato');
      expect(tester.getTopLeft(inFoglio(T.soloAscolto)).dy, greaterThan(tester.getTopLeft(inFoglio(T.paAvvisoCrea)).dy), reason: 'passo: R1, dopo la prima frase');
      expect(inFoglio(T.paAvviso2), findsNothing, reason: 'passo: R1, «Mentre parli…» è tolta (059c)');
      expect(inFoglio(T.paAvviso3), findsNothing, reason: 'passo: R1, «Nessuna conversazione…» è tolta (059c)');
    });
  });

  group('l\'autorizzazione e la revoca (senza app)', () {
    test('parte senza autorizzazione; l\'accesso la lascia com\'è, tornare al login la azzera', () {
      final s = StatoProto();
      expect(s.haAutorizzazione, isFalse);
      expect(s.puoParlare, isFalse);
      s.finisciAccesso('Sara');
      s.daiLAutorizzazione();
      expect(s.puoParlare, isTrue);
      s.finisciAccesso('Sara');
      expect(s.haAutorizzazione, isTrue, reason: 'il passo facoltativo dà l\'autorizzazione prima di finire l\'accesso');
      s.revocaLAutorizzazione();
      expect(s.revocaFatta, EsitoRevoca.fuoriDaUnDen);
      s.daiLAutorizzazione();
      expect(s.revocaFatta, isNull, reason: 'la frase ferma se ne va quando si dà di nuovo l\'autorizzazione');
      s.esciDaBa();
      expect(s.haAutorizzazione, isFalse);
      expect(s.revocaFatta, isNull);
    });

    test('la revoca da fuori: toglie l\'autorizzazione e non tocca altro; senza autorizzazione non fa nulla', () {
      final s = StatoProto()
        ..finisciAccesso('Sara')
        ..daiLAutorizzazione();
      s.code = ['serra'];
      s.revocaLAutorizzazione();
      expect(s.haAutorizzazione, isFalse);
      expect(s.revocaFatta, EsitoRevoca.fuoriDaUnDen);
      s.revocaFatta = null;
      s.revocaLAutorizzazione();
      expect(s.revocaFatta, isNull, reason: 'già senza autorizzazione: nessun effetto');
    });

    test('la revoca da dentro, variante A: giù dal palco, microfono spento, fuori dalle code, si resta nella stanza', () {
      final s = StatoProto()
        ..finisciAccesso('Sara')
        ..daiLAutorizzazione()
        ..entraInDen(StatoProto().denPerId('cucina')!)
        ..saliSulPalco()
        ..cambiaMic();
      s.code = ['serra', 'tavolo'];
      s.vai(const Rotta(Pagina.impostazioni));
      s.vai(const Rotta(Pagina.autorizzazioni));
      expect(s.revocaDaDentroRestaInAscolto, isTrue, reason: 'la A è il valore del token');
      s.revocaLAutorizzazione();
      expect((s.haAutorizzazione, s.ruolo, s.micAcceso), (false, Ruolo.pubblico, false));
      expect(s.code, isEmpty);
      expect(s.denCorrente?.id, 'cucina');
      expect(s.corrente.pagina, Pagina.stanza, reason: 'le impostazioni e la pagina della revoca sono tolte dalla pila');
      expect(s.revocaFatta, EsitoRevoca.restaInAscolto);
    });

    test('la revoca da dentro, variante B: si esce dal DEN e si torna all\'elenco', () {
      final s = StatoProto()
        ..finisciAccesso('Sara')
        ..daiLAutorizzazione()
        ..entraInDen(StatoProto().denPerId('cucina')!)
        ..revocaDaDentroRestaInAscolto = false;
      s.vai(const Rotta(Pagina.impostazioni));
      s.revocaLAutorizzazione();
      expect(s.denCorrente, isNull);
      expect(s.corrente.pagina, Pagina.elenco);
      expect(s.pila, hasLength(1), reason: 'nessuna pagina tra l\'elenco e il resto');
      expect(s.revocaFatta, EsitoRevoca.uscitoDalDen);
    });

    test('i testi: nessun tipo di account, nessun nuovo accesso, nessuna promessa di cancellazione (D-056, D-058)', () {
      final file = [for (final f in Directory('lib/prototipo').listSync()) if (f is File && f.path.endsWith('.dart')) f];
      expect(file, isNotEmpty);
      const vietate = [
        'diventare partecipante',
        'tipo di account',
        'nuovo accesso',
        'passa da ascoltatore',
        'Tornare ascoltatore',
        'Torna ascoltatore',
        'Torna all\\\'ascolto',
        'cancelliamo i tuoi dati',
        'dati si cancellano',
        'cancella i tuoi dati',
      ];
      for (final f in file) {
        // Si guarda il codice e i testi, non i commenti che spiegano perché una cosa non c'è più.
        final codice = f.readAsLinesSync().where((r) => !r.trimLeft().startsWith('//')).join('\n');
        for (final v in vietate) {
          expect(codice.contains(v), isFalse, reason: '${f.path}: «$v»');
        }
      }
      // La frase sui dati della revoca non promette nulla: dice «poi si cancella» dopo l'elaborazione (D-058).
      expect(T.revocaP2.contains('elaborato'), isTrue);
      expect(T.revocaP2.contains('poi si cancella'), isTrue);
    });
  });
}
