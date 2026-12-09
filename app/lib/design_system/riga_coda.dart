// BaRigaCoda: una riga di «Le tue code» (Inventario C4, K1): il DEN, lo stato
// («In coda · entri a microfono spento») e l'uscita («Esci dalla coda»).
//
// **Nessuna posizione, nessun conteggio, nessun numero massimo:** l'API non ha
// dove metterli, quindi non si possono passare. Il tempo non è un fatto da
// mostrare qui (regola 3: niente contatori che accumulano).
//
// Layout (task 041, A123): **l'uscita sta sempre sotto** nome e stato, a sinistra, a
// ogni taglia e in ogni lingua. Una lista non cambia forma da una riga all'altra
// (T11 bis): con un layout «accanto finché sta» due righe di lunghezza diversa
// avrebbero forme diverse alla stessa scala (era un `Wrap`). L'uscita è una
// BaPillola spenta con l'altezza minima `uscitaAltezza` (44): non si riscrive il
// controllo. Differenze dal prototipo, segnalate nel report del task 022: il testo
// dell'uscita è 16 (non 14) e il padding è quello della pillola.
//
// **Perché `spenta` e non `attiva` (045, A139):** l'uscita di una riga di stato è
// un'azione di servizio. La riga informa («In coda», «In attesa»); l'uscita è il
// «torna indietro» di una scelta già fatta («Mettiti in coda»), come «Esci» nella
// barra. Una `attiva` invita a fare, e qui non vogliamo invitare a lasciare la coda
// (né a restarci). Diverso da «Sblocca», «Apri», «Rimuovi», «Togli», dove l'azione è
// lo scopo della riga. Si rivede se «Le tue code» diventa il posto dove si gestiscono
// le code. I pulsanti dell'avviso di turno (A114) non sono voci di riga e non cambiano.
//
// I testi arrivano dal chiamante. Per lo screen reader la riga ha due elementi:
// il nome con lo stato, e il bottone di uscita.
//
// Importa solo widgets.dart: nessuna eccezione.
import 'package:flutter/widgets.dart';

import 'pillola.dart';
import 'tokens.dart';

class BaRigaCoda extends StatelessWidget {
  const BaRigaCoda({
    super.key,
    required this.nome,
    required this.stato,
    required this.uscitaTesto,
    this.onEsci,
    this.uscitaSemanticsLabel,
  });

  /// Il DEN in cui si è in coda.
  final String nome;

  /// Lo stato, già composto («In coda · entri a microfono spento»).
  final String stato;

  /// Il testo dell'uscita («Esci dalla coda»).
  final String uscitaTesto;

  /// Nullo = l'uscita è inattiva.
  final VoidCallback? onEsci;

  /// Se manca: [uscitaTesto].
  final String? uscitaSemanticsLabel;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(
        minHeight: BaCodaTokens.rigaAltezza,
        minWidth: double.infinity,
      ),
      padding: const EdgeInsets.symmetric(vertical: BaSpazioTokens.sm),
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: BaColorTokens.filettoDivisorio)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Semantics(
            container: true,
            label: '$nome. $stato',
            excludeSemantics: true,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(nome, style: BaTestoTokens.corpo.copyWith(color: BaColorTokens.testoPrimo)),
                const SizedBox(height: BaSpazioTokens.xxs),
                Text(stato, style: BaTestoTokens.minore.copyWith(color: BaColorTokens.testoSecondo)),
              ],
            ),
          ),
          const SizedBox(height: BaSpazioTokens.s),
          // container: l'uscita è un nodo suo per lo screen reader, anche quando è
          // inattiva (senza azione, un nodo si fonde con quello accanto).
          // IntrinsicWidth: la pillola prende la larghezza del suo testo (e, se non
          // entra, va a capo dentro il limite), non tutta la riga. BaPillola non si
          // tocca.
          Semantics(
            container: true,
            child: IntrinsicWidth(
              child: BaPillola(
                testo: uscitaTesto,
                semanticsLabel: uscitaSemanticsLabel ?? uscitaTesto,
                variante: BaVariantePillola.spenta,
                onTap: onEsci,
                allarga: false,
                altezzaMinima: BaCodaTokens.uscitaAltezza,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
