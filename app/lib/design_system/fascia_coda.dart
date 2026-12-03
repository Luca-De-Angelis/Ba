// BaFasciaCoda · stato (task 039, Inventario): la fascia ferma che dice «In coda» (DEN pieno) o
// «In attesa» (DEN vuoto) dentro la stanza, con una frase. La parola e il bordo spesso portano
// l'informazione: il colore da solo no. Un fatto fermo: nessuna posizione, nessun conteggio,
// nessun conto alla rovescia.
//
// **Non è `BaFasciaAttesa`.** Quella è il sotto-DEN d'attesa (W2: sagome e «Lascia il gruppo»);
// questa è lo stato di chi aspetta. Il nome «attesa» resta del sotto-DEN nel codice (D-060, A111).
//
// Importa solo widgets.dart: nessuna eccezione.
import 'package:flutter/widgets.dart';

import 'tokens.dart';

class BaFasciaCoda extends StatelessWidget {
  const BaFasciaCoda({
    super.key,
    required this.stato,
    required this.frase,
    this.annuncia = false,
  });

  /// La parola: «In coda» o «In attesa», già tradotta.
  final String stato;

  /// La frase sotto la parola («Ti avvisiamo quando arriva qualcuno.»).
  final String frase;

  /// Annuncia la fascia allo screen reader quando compare o cambia (D-034).
  final bool annuncia;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      container: true,
      liveRegion: annuncia,
      label: '$stato. $frase',
      excludeSemantics: true,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(BaCodaTokens.bandaRaggio),
          border: Border.all(color: BaColorTokens.ascoltoGruppoBordo, width: BaCodaTokens.bandaBordo),
        ),
        child: SizedBox(
          width: double.infinity,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: BaSpazioTokens.md, vertical: BaSpazioTokens.m),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(stato, style: BaTestoTokens.corpo.copyWith(color: BaColorTokens.testoPrimo)),
                const SizedBox(height: BaSpazioTokens.xxs),
                Text(frase, style: BaTestoTokens.minore.copyWith(color: BaColorTokens.testoSecondo)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
