// Gli strati sopra le pagine (task 024b): il banner delle notifiche (015 K3 e K7) e la
// copertura dell'account chiuso (027 B1, B1 bis, B2). Stanno nella cornice, sopra il
// Navigator. Il banner è **una riga senza azioni** (D-025) che al tocco porta dove deve; non
// scompare da solo (niente timer): lo toglie il tocco o il prossimo evento.
import 'package:flutter/widgets.dart';

import '../design_system/movimento_sipario.dart';
import '../design_system/pillola.dart';
import '../design_system/tokens.dart';
import '../design_system/touchable.dart';
import 'fogli_coda.dart';
import 'fogli_invito.dart';
import 'pagina_ingresso.dart';
import 'pagina_io.dart';
import 'persone.dart';
import 'stato.dart';
import 'testi.dart';
import 'util.dart';

/// Il banner in cima alla cornice.
class BannerNotifica extends StatelessWidget {
  const BannerNotifica({super.key, required this.banner});

  final BannerProto banner;

  static String testo(StatoProto stato, BannerProto b) {
    final nome = stato.denPerId(b.den)?.nome ?? '';
    final chi = contattoPerId(b.chi ?? '')?.nome ?? T.ciccio;
    return switch (b.tipo) {
      TipoBanner.postoLibero => T.bannerPosto(nome),
      TipoBanner.attesaVuoto => T.bannerAttesa(nome),
      TipoBanner.richiamo => T.bannerRichiamo(chi, nome),
      TipoBanner.invito => T.bannerInvito(nome, chi),
      TipoBanner.avviso => _fraseAvviso(stato, stato.denPerId(b.den)),
    };
  }

  /// La frase di un avviso: del tema se il tema corrisponde, altrimenti della lingua (un solo avviso per DEN).
  static String _fraseAvviso(StatoProto stato, Den? d) {
    if (d == null) return '';
    return stato.avvisoPerTema(d) ? T.bannerAvviso(d.tema ?? '') : T.bannerAvvisoLingua(d.lingua ?? '');
  }

  @override
  Widget build(BuildContext context) {
    final stato = ProtoScope.of(context);
    final margine = BaLayoutTokens.margine(MediaQuery.of(context).size.width);
    final frase = testo(stato, banner);
    // Un avviso ha il nome del DEN come titolo (031 N6 e N6 bis): il banner non ha azioni e non nomina mai una persona.
    final tit = banner.tipo == TipoBanner.avviso ? stato.denPerId(banner.den)?.nome : null;
    final testi = tit == null
        ? Text(frase, style: BaTestoTokens.corpo.copyWith(color: BaColorTokens.testoPrimo))
        : Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(tit, style: BaTestoTokens.corpo.copyWith(color: BaColorTokens.testoPrimo)),
              const SizedBox(height: BaSpazioTokens.xxs),
              Text(frase, style: BaTestoTokens.minore.copyWith(color: BaColorTokens.testoSecondo)),
            ],
          );
    final turno = banner.tipo == TipoBanner.postoLibero || banner.tipo == TipoBanner.attesaVuoto;
    // Sipario (050): l'avviso del turno ha il giallo dell'azione sul bordo; gli altri banner restano com'erano.
    Widget riquadro(Widget figlio) => Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: BaSpazioTokens.md, vertical: BaSpazioTokens.m),
          decoration: BoxDecoration(
            color: BaColorTokens.fondoApp,
            borderRadius: BorderRadius.circular(BaRaggioTokens.foglio),
            border: Border.all(color: turno ? BaColorTokens.azioneChiara : BaColorTokens.filettoMarcato),
          ),
          child: figlio,
        );
    Widget tocco(Widget figlio) => BaTouchable(
          semanticsLabel: tit == null ? frase : '$tit. $frase',
          onTap: () => usaBanner(stato),
          raggio: BaRaggioTokens.foglio,
          child: figlio,
        );
    // 039 N1–N5: l'avviso del turno ha due pulsanti, «Entra» (`chiara`, 046; un tap, a microfono spento) e l'uscita (`spenta`). Nessun
    // nome, nessuna posizione, nessun conteggio. È il segnaposto della notifica di sistema, che il prototipo non
    // crea: il componente è `BaAvvisoTurno`, in galleria. Un tocco non sta dentro un altro (BaTouchable inoltra ogni
    // tocco al proprio centro): il corpo è un tocco, i due pulsanti sono accanto, non sopra.
    final uscita = banner.tipo == TipoBanner.postoLibero ? T.esciDallaCoda : T.esciDallAttesa;
    return BaArrivoAvviso(
      child: Padding(
      padding: EdgeInsets.fromLTRB(margine, BaSpazioTokens.m, margine, 0),
      child: Semantics(
        liveRegion: true,
        child: turno
            ? riquadro(
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Align(alignment: Alignment.centerLeft, child: tocco(testi)),
                    const SizedBox(height: BaSpazioTokens.m),
                    Wrap(spacing: BaSpazioTokens.s, runSpacing: BaSpazioTokens.s, children: [
                      BaPillola(
                        testo: T.entra,
                        semanticsLabel: T.entra,
                        variante: BaVariantePillola.chiara,
                        onTap: stato.entraDaAvviso,
                        allarga: false,
                        altezzaMinima: BaCodaTokens.uscitaAltezza,
                      ),
                      BaPillola(
                        testo: uscita,
                        semanticsLabel: uscita,
                        variante: BaVariantePillola.spenta,
                        onTap: () => banner.tipo == TipoBanner.postoLibero
                            ? stato.esciDallaCoda(banner.den)
                            : stato.esciDallAttesa(banner.den),
                        allarga: false,
                        altezzaMinima: BaCodaTokens.uscitaAltezza,
                      ),
                    ]),
                  ],
                ),
              )
            : tocco(riquadro(testi)),
      ),
    ),
    );
  }
}

/// Il tocco sul banner: porta nel DEN se si è nell'elenco; se si è già in una stanza, «Vuoi passare di qua?»
/// (K6: si partecipa a un solo DEN alla volta, D-042); se si è già lì, toglie solo il banner.
void usaBanner(StatoProto stato) {
  final b = stato.banner;
  if (b == null) return;
  stato.togliBanner();
  final d = stato.denPerId(b.den);
  if (b.tipo == TipoBanner.invito) {
    final c = stato.chiaveNavigatore.currentContext;
    if (c != null) apriInvito(c, stato, b);
    return;
  }
  if (d == null || stato.denCorrente?.id == d.id) return;
  if (stato.denCorrente == null) {
    stato.entraInDen(d);
    return;
  }
  final contesto = stato.chiaveNavigatore.currentContext;
  if (contesto == null) return;
  apriPassaDiQua(
    contesto,
    verso: d,
    titolo: switch (b.tipo) {
      TipoBanner.postoLibero => T.passaTitolo(d.nome),
      TipoBanner.attesaVuoto => T.bannerAttesa(d.nome),
      TipoBanner.avviso => T.avvisoTitolo(d.nome),
      _ => T.richiamoTitolo(contattoPerId(b.chi ?? '')?.nome ?? T.ciccio, d.nome),
    },
    primo: b.tipo == TipoBanner.postoLibero ? T.passaP1 : T.richiamoP1,
    // La finestra di secondi vale solo per il posto liberato (D-042); il richiamo e l'avviso non ne hanno.
    conFinestra: b.tipo == TipoBanner.postoLibero,
  );
}

/// L'account chiuso (B1), il blocco temporaneo (B1 bis) e la revisione richiesta (B2): una copertura sopra tutto, con una
/// sola azione. Nello stile Sipario di «Io» (060c, B11): logo a 64 dp, lavaggio basso, titolo `titoloScheda` (24, non più
/// il 28 di `titoloSchermata`: Design chiede se serve il 34), il corpo centrato e **una sola chiara**, «Richiedi
/// revisione» (D-049). In revisione l'azione diventa «Richiesta inviata», inattiva, a filetto spento. Nessun «Esci».
/// `BaSchermataCopertura` del design system non cambia: la pagina è composta qui.
class CoperturaAccount extends StatelessWidget {
  const CoperturaAccount({super.key, required this.chiusura});

  final Chiusura chiusura;

  @override
  Widget build(BuildContext context) {
    final stato = ProtoScope.of(context);
    final inviata = stato.revisioneRichiesta;
    final chiuso = chiusura == Chiusura.chiuso;
    final titolo = inviata ? T.revisioneTitolo : (chiuso ? T.chiusoTitolo : T.sospesoTitolo);
    final paragrafi = inviata
        ? const [T.revisioneP1]
        : (chiuso ? const [T.chiusoP1, T.chiusoP2] : const [T.sospesoP1, T.sospesoP2]);
    final riga = !inviata && !chiuso ? T.sospesoRiga : null;
    return PaginaIo(
      nome: titolo,
      titolo: titolo,
      centrata: true,
      corpo: [
        for (var i = 0; i < paragrafi.length; i++) ...[
          Frase(paragrafi[i]),
          if (i == 0 && riga != null) Frase(riga, evidenza: true),
        ],
      ],
      azioni: [
        if (inviata)
          Semantics(
            container: true,
            liveRegion: true,
            child: SecondarioIngresso(testo: T.richiestaInviata, semanticsLabel: T.richiestaInviata),
          )
        else
          pillola(T.richiediRevisione, stato.richiediRevisione, variante: BaVariantePillola.chiara),
      ],
    );
  }
}
