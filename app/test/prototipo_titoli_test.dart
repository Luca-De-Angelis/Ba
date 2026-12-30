import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ba/design_system/logo.dart';
import 'package:ba/design_system/tokens.dart';
import 'package:ba/prototipo/stato.dart';
import 'package:ba/prototipo/testi.dart';

import 'prototipo_aiuti.dart';

// I titoli (task 036): 28 solo per la pagina d'arrivo fuori dall'app; 22 per i flussi; 24 (`titoloScheda`) per le impostazioni, le
// loro sottopagine e (060c) l'account chiuso.

double _taglia(WidgetTester tester, String testo) => tester.widget<Text>(find.text(testo).first).style!.fontSize!;

void main() {
  testWidgets('le pagine del 030 e le impostazioni hanno il titolo a 22; l\'account chiuso e la pagina d\'arrivo a 28', (tester) async {
    final stato = await dentro(tester);
    final stanza = BaTestoTokens.stanza.fontSize!;
    expect(stanza, 22);

    // passo: persone, rubrica, «Chi può trovarmi», richiamo: tutte a 22
    for (final (pagina, titolo) in [
      (Pagina.aggiungiPersone, T.aggiungiPersone),
      (Pagina.rubrica, T.rubricaNonCollegata),
    ]) {
      stato.vai(Rotta(pagina));
      await tester.pump();
      expect(find.text(titolo), findsWidgets, reason: 'passo: $titolo');
      expect(_taglia(tester, titolo), stanza, reason: 'passo: «$titolo» è un titolo di flusso: 22');
      stato.indietro();
      await tester.pump();
    }

    // passo: le impostazioni e le pagine a cui si arriva da lì: titoloScheda, 24 (051c, D-065)
    final scheda = BaTestoTokens.titoloScheda.fontSize!;
    expect(scheda, 24);
    for (final (pagina, titolo) in [
      (Pagina.impostazioni, T.impostazioniTitolo),
      (Pagina.bloccate, T.bloccateTitolo),
      (Pagina.chiPuoiAvvisare, T.chiPuoiAvvisare),
      (Pagina.chiPuoAvvisarti, T.chiPuoAvvisarti),
      (Pagina.autorizzazioni, T.autorizzazioniTitolo),
      (Pagina.chiPuoTrovarmi, T.chiPuoTrovarmi), // 060c: anche «Chi può trovarmi» è a 24 (Design 060)
      (Pagina.zona, T.zonaAbituale), // 060c: e «Zona abituale»
    ]) {
      stato.vai(Rotta(pagina));
      await tester.pump();
      expect(_taglia(tester, titolo), scheda, reason: 'passo: «$titolo» parte dalle impostazioni: 24');
      expect(tester.getTopLeft(find.text(titolo).first).dy, lessThan(250), reason: 'passo: «$titolo» sta in alto sotto il logo, non al centro (060c)');
      expect(tester.widget<Text>(find.text(titolo).first).style!.fontFamily, BaTestoTokens.famigliaTitoli, reason: 'passo: «$titolo» è in Bricolage');
      stato.indietro();
      await tester.pump();
    }

    // passo: l'account chiuso (sostituisce tutto) a 28
    stato.chiudiAccount(Chiusura.chiuso);
    await tester.pump();
    expect(_taglia(tester, T.chiusoTitolo), BaTestoTokens.titoloScheda.fontSize, reason: 'passo: account chiuso (060c, B11: titoloScheda, non più il 28)');
    expect(tester.getSize(find.byType(BaLogo).last).width, 64, reason: 'passo: B11 ha il logo a 64 dp, come l\'ingresso (060c)');
    expect(BaTestoTokens.titoloSchermata.fontSize, 28);
  });

  testWidgets('la pagina d\'arrivo fuori dall\'app, per chi non ha BA, ha il titolo a 28', (tester) async {
    final stato = await dentro(tester);
    stato.arrivaInvitoSenzaBa();
    await tester.pump();
    final titolo = T.invitoTitolo('Marta', 'Cena senza fretta');
    expect(_taglia(tester, titolo), 28, reason: 'passo: la mail');
    stato.vaiAllaPagina();
    await tester.pump();
    expect(_taglia(tester, titolo), 28, reason: 'passo: la pagina d\'arrivo');
  });
}
