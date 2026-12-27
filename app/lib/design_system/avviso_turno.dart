// BaAvvisoTurno (task 039, Inventario N1–N5): la struttura dell'avviso «tocca a te» (coda) o
// «c'è qualcuno» (attesa): icona di BA con l'etichetta, titolo (il nome del DEN), frase, e
// **due pulsanti**: «Entra», `chiara` (046, A114: il gesto che il brief di Andrea mette in primo piano; dal 047 un caso di T9 ter,
// la principale di un'azione a due), e l'uscita, `spenta` (di servizio). Mai un nome di persona, una
// posizione o un conteggio; mai un'azione sul microfono (si entra a microfono spento).
//
// **Solo struttura.** L'isola dinamica iOS, la notifica espansa Android e l'attività iOS a schermo
// bloccato sono superfici **del sistema**: l'app Flutter non le crea (non ci sono notifiche vere
// nel prototipo) e i loro raggi sono dell'OS. Questo componente è ciò che il banner del prototipo e
// la galleria mostrano al loro posto. Dove l'OS disegna i pulsanti (Android, azioni standard) non c'è
// codice da cambiare: la chiara si disegna solo dove l'interfaccia è nostra.
//
// Con testo grande i pulsanti vanno uno sotto l'altro (Wrap), senza spezzare una parola. Il tempo
// («Hai pochi secondi per entrare.») è una frase ferma, mai un conto alla rovescia.
//
// Importa solo widgets.dart: nessuna eccezione.
import 'package:flutter/widgets.dart';

import 'pillola.dart';
import 'movimento_sipario.dart';
import 'tokens.dart';

class BaAvvisoTurno extends StatelessWidget {
  const BaAvvisoTurno({
    super.key,
    required this.etichetta,
    required this.titolo,
    required this.frase,
    this.tempo,
    required this.entraTesto,
    this.onEntra,
    required this.uscitaTesto,
    this.onEsci,
    this.entraSemanticsLabel,
    this.uscitaSemanticsLabel,
  });

  /// «BA · in coda» / «BA · in attesa».
  final String etichetta;

  /// Il nome del DEN.
  final String titolo;

  /// «Si è liberato un posto in …» / «C'è qualcuno in …»: la frase già composta.
  final String frase;

  /// «Hai pochi secondi per entrare.»: solo per la coda; per l'attesa nullo.
  final String? tempo;

  final String entraTesto;
  final VoidCallback? onEntra;
  final String uscitaTesto;
  final VoidCallback? onEsci;

  /// Se mancano: [entraTesto] e [uscitaTesto].
  final String? entraSemanticsLabel;
  final String? uscitaSemanticsLabel;

  @override
  Widget build(BuildContext context) {
    return BaArrivoAvviso(
      child: Semantics(
      container: true,
      liveRegion: true,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: BaColorTokens.fondoApp,
          borderRadius: BorderRadius.circular(BaRaggioTokens.foglio),
          // Sipario (050): il giallo dell'azione sul bordo e sul punto: l'avviso si vede ma non grida.
          border: Border.all(color: BaColorTokens.azioneChiara),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: BaSpazioTokens.md, vertical: BaSpazioTokens.m),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              ExcludeSemantics(
                child: Row(
                  children: [
                    const SizedBox(
                      width: BaSpazioTokens.m,
                      height: BaSpazioTokens.m,
                      child: DecoratedBox(
                        decoration: BoxDecoration(color: BaColorTokens.azioneChiara, shape: BoxShape.circle),
                      ),
                    ),
                    const SizedBox(width: BaSpazioTokens.s),
                    Flexible(
                      child: Text(etichetta, style: BaTestoTokens.minore.copyWith(color: BaColorTokens.testoSecondo)),
                    ),
                  ],
                ),
              ),
              Semantics(
                label: [etichetta, titolo, frase, ?tempo].join('. '),
                excludeSemantics: true,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(height: BaSpazioTokens.s),
                    Text(titolo, style: BaTestoTokens.titoloSchedaPiccola.copyWith(color: BaColorTokens.testoPrimo)),
                    const SizedBox(height: BaSpazioTokens.xxs),
                    Text(frase, style: BaTestoTokens.minore.copyWith(color: BaColorTokens.testoSecondo)),
                    if (tempo != null) ...[
                      const SizedBox(height: BaSpazioTokens.xxs),
                      Text(tempo!, style: BaTestoTokens.minore.copyWith(color: BaColorTokens.testoSecondo)),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: BaSpazioTokens.m),
              Wrap(
                spacing: BaSpazioTokens.s,
                runSpacing: BaSpazioTokens.s,
                children: [
                  BaPillola(
                    testo: entraTesto,
                    semanticsLabel: entraSemanticsLabel ?? entraTesto,
                    variante: BaVariantePillola.chiara,
                    onTap: onEntra,
                    allarga: false,
                    altezzaMinima: BaCodaTokens.uscitaAltezza,
                  ),
                  BaPillola(
                    testo: uscitaTesto,
                    semanticsLabel: uscitaSemanticsLabel ?? uscitaTesto,
                    variante: BaVariantePillola.spenta,
                    onTap: onEsci,
                    allarga: false,
                    altezzaMinima: BaCodaTokens.uscitaAltezza,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    ),
    );
  }
}
