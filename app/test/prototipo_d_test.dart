import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ba/design_system/foglio.dart';
import 'package:ba/design_system/pillola.dart';
import 'package:ba/design_system/marcatore.dart';
import 'package:ba/design_system/messaggio.dart';
import 'package:ba/design_system/barra_navigazione.dart';
import 'package:ba/design_system/logo.dart';
import 'package:ba/design_system/punto_aggancio.dart';
import 'package:ba/design_system/riga_persona.dart';
import 'package:ba/design_system/scheda_den.dart';
import 'package:ba/design_system/tokens.dart';
import 'package:ba/prototipo/pagina_ingresso.dart';
import 'package:ba/prototipo/stato.dart';
import 'package:ba/prototipo/testi.dart';

import 'prototipo_aiuti.dart';

// La scoperta nel prototipo navigabile (task 024d, 031): la home con «Proposti per te» e «Aperti ora»,
// «Temi» e «Lingue dei DEN», «Disponibile a chiacchierare» e le persone disponibili con «Invita».
// Gli scenari riuniti in un solo test hanno un commento «// passo: …» e il nome del passo nel messaggio
// dell'expect; l'app si costruisce una volta per test. Le regole dello stato (che cosa è proposto, la
// disponibilità che si spegne entrando in una stanza) hanno test senza app.

double _taglia(WidgetTester tester, String testo) => tester.widget<Text>(find.text(testo).first).style!.fontSize!;

void main() {
  testWidgets('la home: «Proposti per te» e «Aperti ora», i punti di aggancio, l\'errore di rete, «Temi» e «Lingue dei DEN»', (tester) async {
    final stato = await dentro(tester);

    // passo: di partenza nessuna proposta, e «Aperti ora» ha le righe di sempre
    await passo('di partenza nessuna proposta, e «Aperti ora» ha le righe di sempre', () async {
      expect(find.text('Temi'), findsOneWidget, reason: 'passo: di partenza');
      expect(find.text('Aperti ora'), findsOneWidget, reason: 'passo: di partenza');
      expect(find.text(T.nessunaProposta), findsOneWidget, reason: 'passo: di partenza');
      expect(find.textContaining('Niente di nuovo'), findsNothing, reason: 'passo: la frase corretta');
      expect(find.text('Cucina di notte'), findsOneWidget, reason: 'passo: di partenza');
      expect(schedeDenFinder(), findsNWidgets(stato.denVisibili.length), reason: 'passo: di partenza');
      expect(find.byType(BaPuntoAggancio), findsNothing, reason: 'passo: nessun aggancio di partenza');
    });

    // passo: la home di Sipario (050): logo senza il titolo «DEN», filtri, righe, barra in basso di sole icone con Cerca non disponibile
    await passo('la home di Sipario: logo, filtri, righe di lato, «Di chi segui» con dati finti, barra in basso', () async {
      expect(find.byType(BaLogo), findsOneWidget, reason: 'passo: il logo');
      expect(find.text('DEN'), findsNothing, reason: 'passo: niente titolo «DEN» (050)');
      expect(find.text('In primo piano'), findsOneWidget, reason: 'passo: la scheda grande');
      expect(find.text('Vicino a te'), findsNWidgets(2), reason: 'passo: la pillola e il titolo della riga');
      expect(find.text('Di chi segui'), findsOneWidget, reason: 'passo: la riga con dati finti (ipotesi di Luca)');
      expect(find.text('Aperto'), findsNothing, reason: 'passo: il lucchetto non ha la parola, solo il segno (051c, D-067)');
      expect(find.textContaining(RegExp(r'\d sul palco')), findsNothing, reason: 'passo: le persone hanno icona e numero, senza «sul palco» (D-067)');
      // passo: tutte le righe che scorrono di lato hanno schede della stessa altezza (D-067)
      var righe = 0;
      for (final scroll in find.byWidgetPredicate((w) => w is SingleChildScrollView && w.scrollDirection == Axis.horizontal).evaluate()) {
        final schede = find.descendant(of: find.byWidget(scroll.widget), matching: find.byType(BaSchedaDen));
        if (schede.evaluate().length < 2) continue;
        righe++;
        final altezze = {for (var i = 0; i < schede.evaluate().length; i++) tester.getSize(schede.at(i)).height};
        expect(altezze.length, 1, reason: 'passo: schede della stessa riga di altezza uguale: $altezze');
      }
      expect(righe, greaterThan(0), reason: 'passo: almeno una riga di lato con più schede');
      expect(find.byType(BaBarraNavigazione), findsOneWidget, reason: 'passo: la barra');
      final voci = tester.widget<BaBarraNavigazione>(find.byType(BaBarraNavigazione)).voci;
      expect(voci.map((v) => v.nome), [T.navHome, T.navCerca, T.creaUnDen, T.navPersone, T.navIo], reason: 'passo: cinque voci, i nomi sono per lo screen reader');
      expect(voci.where((v) => v.onTap == null).map((v) => v.nome), [T.navCerca], reason: 'passo: solo Cerca non è disponibile');
      expect(find.text('Aggiungi persone'), findsNothing, reason: 'passo: le righe in fondo non ci sono più, c\'è l\'icona Persone');
      expect(find.text('Impostazioni'), findsNothing, reason: 'passo: idem, c\'è l\'icona Io');
      await tocca(tester, T.filtroItaliano);
      expect(schedeDenFinder(), findsNWidgets(stato.denVisibili.where((d) => d.lingua == 'italiano').length), reason: 'passo: il filtro «In italiano»');
      await tocca(tester, T.filtroTutti);
      expect(schedeDenFinder(), findsNWidgets(stato.denVisibili.length), reason: 'passo: di nuovo tutti');
      expect(tester.widget<AnimatedSize>(find.byType(AnimatedSize).first).duration, BaMovimentoTokens.ricompattamento, reason: 'passo: il filtro ricompatta le righe in 200 ms (051c)');
    });

    // passo: temi e lingua di esempio dal pannello: i DEN passano in «Proposti per te» con il motivo, e non stanno in due liste
    await passo('temi e lingua di esempio dal pannello: i DEN passano in «Proposti per te» con il motivo, e non stanno in due liste', () async {
      await tocca(tester, T.simTemiEsempio);
      expect(find.text(T.nessunaProposta), findsNothing, reason: 'passo: le proposte compaiono');
      expect(find.text('Perché: tema Cucina'), findsNothing, reason: 'passo: il tema non ha più la frase, lo dice l\'icona del tema (053c)');
      expect(find.text('Perché: in italiano'), findsWidgets, reason: 'passo: il motivo è la lingua');
      final righe = schedeDen(tester);
      expect(righe.where((r) => r.motivo != null), hasLength(stato.denProposti.length), reason: 'passo: una riga con motivo per proposta');
      expect(righe, hasLength(stato.denVisibili.length), reason: 'passo: nessun DEN in due liste');
      expect(stato.denAperti.map((d) => d.id), containsAll(['radio', 'serra']), reason: 'passo: in un\'altra lingua restano in «Aperti ora»');
    });

    // passo: i punti di aggancio solo dal pannello, e l'errore di rete con «Riprova»
    await passo('i punti di aggancio solo dal pannello, e l\'errore di rete con «Riprova»', () async {
      await tocca(tester, T.simAggancio);
      expect(find.byType(BaPuntoAggancio), findsNWidgets(3), reason: 'passo: aggancio');
      for (final codice in ['G14', 'G07', 'G13']) {
        expect(find.text(codice), findsOneWidget, reason: 'passo: $codice');
      }
      await tocca(tester, T.simAggancio);
      expect(find.byType(BaPuntoAggancio), findsNothing, reason: 'passo: aggancio spento');
      await tocca(tester, T.simReteHome);
      expect(find.byType(BaMessaggio), findsOneWidget, reason: 'passo: errore di rete');
      expect(find.text(T.reteHomeErrore), findsOneWidget, reason: 'passo: errore di rete');
      await tocca(tester, 'Riprova');
      expect(find.byType(BaMessaggio), findsNothing, reason: 'passo: «Riprova» lo toglie');
      expect(stato.reteHomeFallisce, isFalse, reason: 'passo: «Riprova»');
    });

    // passo: «Temi» e «Lingue dei DEN»: titolo a 24, la scelta cambia le proposte, «Indietro» riporta
    await passo('«Temi» e «Lingue dei DEN»: titolo a 24, la scelta cambia le proposte, «Indietro» riporta', () async {
      await tocca(tester, 'Io');
      expect(find.text('Lingue'), findsNothing, reason: 'passo: la riga non si chiama «Lingue»: c\'è già «Lingua»');
      expect(find.text('Lingue dei DEN'), findsOneWidget, reason: 'passo: 038 punto 5, la riga delle impostazioni si chiama «Lingue dei DEN»');
      await tocca(tester, T.temiRiga);
      expect(_taglia(tester, T.temiTitolo), BaTestoTokens.titoloScheda.fontSize, reason: 'passo: titolo di una pagina delle impostazioni (051c, D-065)');
      await tocca(tester, 'Musica');
      expect(stato.temi, {'Cucina', 'Musica'}, reason: 'passo: Musica scelto');
      await tocca(tester, 'Musica');
      expect(stato.temi, {'Cucina'}, reason: 'passo: Musica tolto');
      expect(find.text(T.scelteValgonoSubito), findsOneWidget, reason: 'passo: Temi dice che le scelte valgono subito (038)');
      expect(find.text(T.indietro), findsNothing, reason: 'passo: l’azione in fondo è «Chiudi», non «Indietro»');
      final chiudi = secondarioDi(tester, T.chiudi);
      expect(find.byType(SecondarioIngresso), findsOneWidget, reason: 'passo: «Chiudi» è il filetto di Sipario (060c)');
      expect(chiudi.onTap, isNotNull, reason: 'passo: «Chiudi» è attiva, non disabilitata');
      await tocca(tester, T.chiudi);
      expect(find.text('1 scelto'), findsNWidgets(2), reason: 'passo: le righe «Temi» e «Lingue dei DEN» mostrano il valore al ritorno (un tema, una lingua)');
      await tocca(tester, T.lingueRiga);
      expect(find.text('Lingue dei DEN'), findsWidgets, reason: 'passo: 038 punto 5, anche il titolo della pagina');
      expect(find.text('Lingue'), findsNothing, reason: 'passo: 038 punto 5, mai «Lingue» da sole');
      expect(_taglia(tester, T.lingueTitolo), BaTestoTokens.titoloScheda.fontSize, reason: 'passo: titolo di una pagina delle impostazioni (051c, D-065)');
      await tocca(tester, 'Italiano');
      expect(stato.lingue, isEmpty, reason: 'passo: «Italiano» tolto');
      await tocca(tester, 'Tedesco');
      expect(stato.lingue, {'tedesco'}, reason: 'passo: «Tedesco» scelto');
      expect(find.text(T.scelteValgonoSubito), findsOneWidget, reason: 'passo: anche Lingue dei DEN');
      await tocca(tester, T.chiudi);
      await tornaAllaHome(tester);
      expect(find.text('Perché: in tedesco'), findsOneWidget, reason: 'passo: Radio insonni è proposta per la lingua');
    });
  });

  testWidgets('«Disponibile a chiacchierare»: parte spento, la conferma, la riga di stato, si spegne entrando in una stanza, l\'errore con «Nessuno»', (tester) async {
    final stato = await dentro(tester);

    // passo: la voce parte spenta; il foglio ha le tre frasi corrette; «Non ora» non accende
    await passo('la voce parte spenta; il foglio ha le tre frasi corrette; «Non ora» non accende', () async {
      expect(stato.disponibile, isFalse, reason: 'passo: parte spento');
      expect(find.text(T.statoDisponibileTitolo), findsNothing, reason: 'passo: nessuna riga di stato');
      await tocca(tester, 'Io');
      await tocca(tester, T.disponibileTitolo);
      await sale(tester);
      expect(find.byType(BaFoglio), findsOneWidget, reason: 'passo: il foglio');
      for (final frase in [T.disponibileP1, T.disponibileP2]) {
        expect(inFoglio(frase), findsOneWidget, reason: 'passo: le due frasi (060c: la terza è tolta)');
      }
      expect(inFoglio(T.disponibileP3), findsNothing, reason: 'passo: «Si spegne con un tocco…» è tolta (060c, A182)');
      expect(find.textContaining('chi puoi essere trovato'), findsNothing, reason: 'passo: la frase corretta');
      expect(tester.widget<Text>(inFoglio(T.disponibileP2)).style?.fontSize, BaTestoTokens.corpo.fontSize, reason: 'passo: le due frasi sono di corpo');
      principaleESecondario(tester, T.accendi, T.nonOra, variante: BaVariantePillola.chiara); // 031 D2 (060c: F1)
      expect(secondarioNelFoglio(tester, T.nonOra).onTap, isNotNull, reason: 'passo: «Non ora» è il filetto di Sipario');
      await nelFoglio(tester, T.nonOra);
      await sale(tester);
      expect(stato.disponibile, isFalse, reason: 'passo: «Non ora» non accende');
    });

    // passo: «Accendi» accende; la riga di stato in home con «Spegni»; «Spegni» spegne
    await passo('«Accendi» accende; la riga di stato in home con «Spegni»; «Spegni» spegne', () async {
      await tocca(tester, T.disponibileTitolo);
      await sale(tester);
      await nelFoglio(tester, T.accendi);
      await sale(tester);
      expect(stato.disponibile, isTrue, reason: 'passo: «Accendi»');
      expect(find.text(T.indietro), findsNothing, reason: 'passo: B1 non ha «Indietro» (060c)');
      await tornaAllaHome(tester);
      expect(find.text(T.statoDisponibileTitolo), findsOneWidget, reason: 'passo: la riga di stato');
      expect(find.text(T.statoDisponibileFrase), findsOneWidget, reason: 'passo: la riga di stato');
      await tocca(tester, T.spegni);
      expect(stato.disponibile, isFalse, reason: 'passo: «Spegni»');
      expect(find.text(T.statoDisponibileTitolo), findsNothing, reason: 'passo: la riga sparisce');
    });

    // passo: entrando in una stanza si spegne da sola, senza timer; uscendo resta spenta
    await passo('entrando in una stanza si spegne da sola, senza timer; uscendo resta spenta', () async {
      stato.impostaDisponibile(true);
      await tester.pump();
      expect(find.text(T.statoDisponibileTitolo), findsOneWidget, reason: 'passo: accesa');
      await tocca(tester, 'Cucina di notte');
      expect(stato.denCorrente?.id, 'cucina', reason: 'passo: dentro');
      expect(stato.disponibile, isFalse, reason: 'passo: si spegne entrando');
      await tocca(tester, 'Esci');
      expect(find.text(T.statoDisponibileTitolo), findsNothing, reason: 'passo: resta spenta');
    });

    // passo: con «Nessuno» in «Chi può trovarmi» l'errore con il suo rimedio; il rimedio porta alla pagina del 030
    await passo('con «Nessuno» in «Chi può trovarmi» l\'errore con il suo rimedio; il rimedio porta alla pagina del 030', () async {
      stato.impostaDisponibile(true);
      stato.impostaVisibilita(Visibilita.nessuno);
      await tester.pump();
      expect(find.text(T.disponibileIntrovabile), findsOneWidget, reason: 'passo: l\'errore');
      expect(find.text(T.statoDisponibileTitolo), findsNothing, reason: 'passo: niente riga di stato rassicurante');
      await tocca(tester, T.cambiaChiPuoTrovarmi);
      expect(stato.corrente.pagina, Pagina.chiPuoTrovarmi, reason: 'passo: la pagina del 030');
      await tocca(tester, T.nonOra);
    });

    // passo: l'invito perché sono disponibile: inattivo con la ragione, poi attivo; il banner e il foglio del 024c
    await passo('l\'invito perché sono disponibile: inattivo con la ragione, poi attivo; il banner e il foglio del 024c', () async {
      expect(pillolaDi(tester, T.simInvitoDisponibile).onTap, isNull, reason: 'passo: con «Nessuno» è inattivo');
      expect(find.textContaining('«Chi può trovarmi» non sia «Nessuno»'), findsOneWidget, reason: 'passo: la ragione scritta');
      stato.impostaVisibilita(Visibilita.conosco);
      await tester.pump();
      expect(pillolaDi(tester, T.simInvitoDisponibile).onTap, isNotNull, reason: 'passo: ora è attivo');
      await tocca(tester, T.simInvitoDisponibile);
      expect(stato.banner?.tipo, TipoBanner.invito, reason: 'passo: il banner');
      await tocca(tester, T.bannerInvito('Cena senza fretta', 'Marta'));
      await sale(tester);
      expect(find.byType(BaFoglio), findsOneWidget, reason: 'passo: «Hai un invito»');
      await nelFoglio(tester, T.nonOra);
      await sale(tester);
      stato.impostaDisponibile(false);
      await tester.pump();
      expect(pillolaDi(tester, T.simInvitoDisponibile).onTap, isNull, reason: 'passo: spento è di nuovo inattivo');
    });
  });

  testWidgets('le persone disponibili: la sezione in ordine alfabetico, «Invita» con una stanza aperta e senza («Crea un DEN»)', (tester) async {
    final stato = await dentro(tester);

    // passo: la sezione parte vuota con la sua frase; il pannello le rende disponibili, in ordine alfabetico, senza conteggio
    await passo('la sezione parte vuota con la sua frase; il pannello le rende disponibili, in ordine alfabetico, senza conteggio', () async {
      await tocca(tester, 'Persone');
      expect(find.text('DISPONIBILI A CHIACCHIERARE'), findsOneWidget, reason: 'passo: la sezione');
      expect(find.text(T.disponibiliVuoto), findsOneWidget, reason: 'passo: vuota');
      expect(find.text('CHI HAI FREQUENTATO DI PIÙ'), findsOneWidget, reason: 'passo: i suggeriti restano');
      expect(pillolaDi(tester, T.simUnaSmette).onTap, isNull, reason: 'passo: nessuna persona che smetta');
      for (var i = 0; i < 3; i++) {
        await tocca(tester, T.simUnaDisponibile);
      }
      final persone = tester.widgetList<BaRigaPersona>(find.byType(BaRigaPersona)).where((p) => p.disponibile != null).toList();
      expect(persone.map((p) => p.nome), ['Davide', 'Marta', 'Sara'], reason: 'passo: alfabetico');
      expect(persone.every((p) => p.disponibile == 'Disponibile'), isTrue, reason: 'passo: sempre la parola');
      expect(find.text('Disponibile'), findsNWidgets(3), reason: 'passo: punto e parola');
      expect(pillolaDi(tester, T.simUnaDisponibile).onTap, isNull, reason: 'passo: sono già tutte');
      expect(find.textContaining('persone disponibili'), findsNothing, reason: 'passo: nessun conteggio');
      await tocca(tester, T.simUnaSmette);
      expect(find.text('Disponibile'), findsNWidgets(2), reason: 'passo: una smette');
    });

    // passo: senza una stanza aperta «Invita» propone «Crea un DEN», con la persona già scelta; «Non ora» non cambia nulla
    await passo('senza una stanza aperta «Invita» propone «Crea un DEN», con la persona già scelta; «Non ora» non cambia nulla', () async {
      await tocca(tester, 'Invita');
      await sale(tester);
      expect(inFoglio('Invita Davide'), findsOneWidget, reason: 'passo: il foglio');
      expect(inFoglio(T.creaDenPerInvitareFrase('Davide')), findsOneWidget, reason: 'passo: la proposta');
      expect(inFoglio("Per invitare Davide serve un DEN. Creane uno e Davide sarà nell'invito."), findsOneWidget, reason: 'passo: 038 punto 6, parola per parola');
      expect(find.descendant(of: find.byType(BaFoglio), matching: find.text('Invita Davide')), findsWidgets, reason: 'passo: titolo del foglio');
      expect(tester.widget<BaPillola>(find.descendant(of: find.byType(BaFoglio), matching: find.widgetWithText(BaPillola, T.creaUnDen)).first).variante, BaVariantePillola.chiara, reason: 'passo: 038 punto 6, 047: «Crea un DEN» è la principale, chiara');
      principaleEServizio(tester, T.creaUnDen, T.nonOra, variante: BaVariantePillola.chiara); // 031 L2 bis (041d, A128, 047): «Non ora» spenta
      expect(pillolaNelFoglio(tester, T.nonOra).variante, BaVariantePillola.spenta, reason: 'passo: «Non ora» è un servizio');
      expect(find.textContaining('Cena senza fretta'), findsNothing, reason: 'passo: nessun DEN che non c\'è');
      await nelFoglio(tester, T.nonOra);
      await sale(tester);
      expect(find.byType(BaFoglio), findsNothing, reason: 'passo: «Non ora» chiude');
      expect(stato.den.any((d) => d.creatoDaMe), isFalse, reason: 'passo: nessun DEN creato');
      await tocca(tester, 'Invita');
      await sale(tester);
      await nelFoglio(tester, T.creaUnDen);
      await sale(tester);
      expect(find.text('Che DEN vuoi creare?'), findsOneWidget, reason: 'passo: i passi della creazione');
      await nelFoglio(tester, 'Continua');
      await tester.enterText(find.descendant(of: find.byType(BaFoglio), matching: find.byType(EditableText)).first, 'Cena in due');
      await nelFoglio(tester, 'Continua');
      await nelFoglio(tester, 'Continua');
      expect(find.text('Chi inviti?'), findsOneWidget, reason: 'passo: gli invitati');
      expect(find.text('1 persona nell\'invito.'), findsOneWidget, reason: 'passo: Davide è già nell\'invito');
      await nelFoglio(tester, 'Continua');
      await nelFoglio(tester, 'Crea il DEN');
      await sale(tester);
      expect(stato.denCorrente!.suInvito, isTrue, reason: 'passo: il DEN parte privato');
      expect(stato.denCorrente!.palco.map((p) => p.id), contains('davide'), reason: 'passo: Davide è fra gli invitati');
      expect(stato.disponibile, isFalse, reason: 'passo: entrare in una stanza spegne la disponibilità');
    });

    // passo: con una stanza aperta «Invita» apre «Invita Marta a …»; dopo «Invita» la riga dice «Nell'invito»
    await passo('con una stanza aperta «Invita» apre «Invita Marta a …»; dopo «Invita» la riga dice «Nell\'invito»', () async {
      final s = await dentro(tester);
      s.siRendeDisponibileUnaPersona();
      await tocca(tester, 'Cucina di notte');
      s.vai(const Rotta(Pagina.aggiungiPersone));
      await tester.pump();
      await tocca(tester, 'Invita');
      await sale(tester);
      expect(inFoglio('Invita Marta a Cucina di notte'), findsOneWidget, reason: 'passo: il foglio');
      expect(inFoglio(T.invitaFrase), findsOneWidget, reason: 'passo: la frase');
      principaleEServizio(tester, T.invita, T.nonOra, variante: BaVariantePillola.chiara); // 031 L2 (041d, A128, 047)
      expect(pillolaNelFoglio(tester, T.nonOra).variante, BaVariantePillola.spenta, reason: 'passo: «Non ora» è un servizio');
      await nelFoglio(tester, T.invita);
      await sale(tester);
      expect(s.invitataQui('marta'), isTrue, reason: 'passo: nell\'invito');
      expect(find.text('Nell\'invito'), findsOneWidget, reason: 'passo: la riga dice «Nell\'invito»');
    });

    // passo: chi è disponibile esce dai suggeriti; quando smette, vi torna
    await passo('chi è disponibile esce dai suggeriti; quando smette, vi torna', () async {
      final s = await dentro(tester);
      s.vai(const Rotta(Pagina.aggiungiPersone));
      await tester.pump();
      expect(find.text('Aggiungi'), findsNWidgets(3), reason: 'passo: senza disponibili i suggeriti sono tre');
      s.siRendeDisponibileUnaPersona();
      s.siRendeDisponibileUnaPersona();
      await tester.pump();
      expect(find.text('Aggiungi'), findsOneWidget, reason: 'passo: con Marta e Davide disponibili restano solo i suggeriti non disponibili (Luca)');
      expect(find.text('Invita'), findsNWidgets(2), reason: 'passo: Marta e Davide stanno fra i disponibili');
      expect(find.byWidgetPredicate((w) => w is BaMarcatore && w.testo == T.suggeriti), findsOneWidget, reason: 'passo: la sezione c\'è, con Luca');
      s.smetteUnaPersona();
      await tester.pump();
      expect(find.text('Aggiungi'), findsNWidgets(2), reason: 'passo: Davide smette e torna fra i suggeriti');
      expect(find.text('Invita'), findsOneWidget, reason: 'passo: resta solo Marta fra i disponibili');
    });
  });

  testWidgets('«Vuoi passare di qua?»: «Hai pochi secondi per decidere.» solo per il posto liberato, mai per un invito né per il richiamo', (tester) async {
    final stato = await dentro(tester);
    stato.entraInDen(stato.denPerId('tavolo')!);
    stato.mettitiInCoda();
    stato.esciDallaStanza();
    await tester.pump();
    await tocca(tester, 'Cucina di notte');

    // passo: l'invito a chi è già in un DEN: «Invito di Marta a …», «Entri ad ascoltare.», nessuna finestra di secondi
    await passo('l\x27invito a chi è già in un DEN: «Invito di Marta a …», «Entri ad ascoltare.», nessuna finestra di secondi', () async {
      await tocca(tester, T.simInvitoBa);
      await tocca(tester, T.bannerInvito('Cena senza fretta', 'Marta'));
      await sale(tester);
      expect(inFoglio(T.invitoTitolo('Marta', 'Cena senza fretta')), findsOneWidget, reason: 'passo: il titolo');
      expect(inFoglio(T.invitoPassaP1), findsOneWidget, reason: 'passo: la frase');
      expect(find.textContaining('pochi secondi'), findsNothing, reason: 'passo: un invito non ha una finestra di secondi');
      expect(inFoglio(T.passa), findsWidgets, reason: 'passo: «Passa»');
      await nelFoglio(tester, T.restaQui);
      await sale(tester);
    });

    // passo: il richiamo (K7) a chi è già in un DEN: «Vuoi passare di qua?», nessuna finestra di secondi
    await passo('il richiamo (K7) a chi è già in un DEN: «Vuoi passare di qua?», nessuna finestra di secondi', () async {
      stato.impostaRichiamo(true);
      stato.impostaAvvisoDa('marta', false);
      stato.impostaAvvisoDa('davide', true);
      await tester.pump();
      await tocca(tester, T.simRichiamo);
      await tocca(tester, T.bannerRichiamo('Davide', 'Famiglia'));
      await sale(tester);
      expect(inFoglio(T.richiamoTitolo('Davide', 'Famiglia')), findsOneWidget, reason: 'passo: il titolo del richiamo');
      expect(inFoglio(T.richiamoP1), findsOneWidget, reason: 'passo: la frase');
      expect(find.textContaining('pochi secondi'), findsNothing, reason: 'passo: il richiamo non ha una finestra di secondi');
      await nelFoglio(tester, T.restaQui);
      await sale(tester);
    });

    // passo: il posto liberato in coda: la stessa domanda con «Hai pochi secondi per decidere.»
    await passo('il posto liberato in coda: la stessa domanda con «Hai pochi secondi per decidere.»', () async {
      stato.siLiberaUnPosto();
      await tester.pump();
      await tocca(tester, T.bannerPosto('Tavolo lungo'));
      await sale(tester);
      expect(inFoglio(T.passaP1), findsOneWidget, reason: 'passo: la frase del posto');
      expect(inFoglio(T.passaP2), findsOneWidget, reason: 'passo: i pochi secondi valgono per il posto liberato');
    });
  });

  group('lo stato della scoperta (senza app)', () {
    test('è proposto chi ha un tema o una lingua scelti; il tema vince sulla lingua; nessun DEN in due liste', () {
      final s = StatoProto();
      expect(s.denProposti, isEmpty, reason: 'di partenza nessuna proposta');
      expect(s.denAperti.length, s.denVisibili.length, reason: 'di partenza tutto è «Aperti ora»');
      s.scegliTema('Cucina');
      s.scegliLingua('italiano');
      expect(s.proposto(s.denPerId('cucina')!), isTrue, reason: 'il tema Cucina propone il DEN');
      expect(s.motivoDi(s.denPerId('cucina')!), isNot(contains('tema')), reason: 'il tema non ha più la frase «Perché: tema …» (053c): lo dice l\'icona');
      expect(s.motivoDi(s.denPerId('fra')!), 'Perché: in italiano');
      expect(s.motivoDi(s.denPerId('radio')!), isNull, reason: 'in tedesco, altro tema');
      expect({...s.denProposti.map((d) => d.id)}.intersection({...s.denAperti.map((d) => d.id)}), isEmpty);
      s.scegliTema('Cucina');
      s.scegliLingua('italiano');
      expect(s.haTemiOLingue, isFalse, reason: 'togliendo, tornano nessuna proposta');
    });

    test('la disponibilità parte spenta e si spegne entrando in una stanza (qualunque via), non uscendo', () {
      final s = StatoProto();
      expect(s.disponibile, isFalse);
      s.finisciAccesso('Sara');
      s.daiLAutorizzazione();
      final vie = <void Function(StatoProto)>[
        (x) => x.entraInDen(x.denPerId('cucina')!),
        (x) => x.passaA(x.denPerId('fra')!),
        (x) => x.creaDen(nome: 'Nuovo', privato: false, descrizione: '', invitati: const []),
      ];
      for (final entra in vie) {
        s.impostaDisponibile(true);
        entra(s);
        expect(s.disponibile, isFalse, reason: 'entrando si spegne');
        s.esciDallaStanza();
      }
      s.impostaDisponibile(true);
      s.esciDallaStanza();
      expect(s.disponibile, isTrue, reason: 'senza entrare resta com\'è');
      s.impostaVisibilita(Visibilita.nessuno);
      expect(s.disponibileMaIntrovabile, isTrue, reason: 'con «Nessuno» nessuno ti trova');
    });

    test('tornare al login azzera la scoperta', () {
      final s = StatoProto()
        ..scegliTemiEsempio()
        ..impostaDisponibile(true)
        ..siRendeDisponibileUnaPersona();
      s.esciDaBa();
      expect(s.haTemiOLingue, isFalse);
      expect(s.disponibile, isFalse);
      expect(s.disponibiliAltri, isEmpty);
    });
  });

  testWidgets('nessuna riga dell\x27elenco, di «Aperti ora» e di «Proposti per te» nomina chi parla; il richiamo e l\x27invito sì (D-059)', (tester) async {
    final stato = await dentro(tester);
    final semantica = tester.ensureSemantics();
    final nomi = {
      for (final d in denDiProva) for (final p in d.palco) ...[p.nome, p.nome.split(' ').first],
    }..remove('Sara');
    expect(nomi, isNotEmpty);

    void nessunNome(String quando) {
      final righe = schedeDenFinder();
      expect(righe, findsNWidgets(stato.denVisibili.length), reason: quando);
      for (final nome in nomi) {
        expect(find.descendant(of: righe, matching: find.textContaining(nome)), findsNothing, reason: '$quando: il testo di una riga nomina $nome');
        expect(find.bySemanticsLabel(RegExp('$nome[^.]*(sta parlando|parla)')), findsNothing, reason: '$quando: la semantica di una riga nomina $nome');
      }
      expect(find.textContaining('sta parlando'), findsNothing, reason: quando);
    }

    nessunNome('elenco di partenza');
    await tocca(tester, T.simTemiEsempio);
    expect(find.bySemanticsLabel(RegExp(r'Cucina\.$')), findsWidgets, reason: 'le proposte ci sono, e il tema è nel nome della scheda');
    nessunNome('con «Proposti per te»');

    stato.impostaRichiamo(true);
    await tester.pump();
    await tocca(tester, T.simRichiamo);
    expect(find.textContaining("In Famiglia c'è "), findsOneWidget, reason: 'il richiamo nomina la persona');
    await tocca(tester, T.simInvitoBa);
    expect(find.text(T.bannerInvito('Cena senza fretta', 'Marta')), findsOneWidget, reason: 'l\x27invito nomina chi invita');
    semantica.dispose();
  });
}
