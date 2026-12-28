// BaIntestazione: il nome della stanza e, sotto, il suo marcatore (task 029,
// Inventario C2). Cinque stati: pubblica, su invito, viva, in ingresso,
// disconnessa.
//
// **Proposta del task 029:** nei prototipi i primi quattro non si distinguono per
// l'aspetto ma per il testo del marcatore («entra chiunque», «su invito», «Sto
// entrando»), che arriva dal chiamante; solo *disconnessa* ha un aspetto proprio:
// nome e marcatore **spenti**. Lo stato non è il solo tono: il marcatore che il
// chiamante scrive lo dice a parole («linea persa»). L'enum c'è perché chi usa
// il componente nomini lo stato e perché i test lo provino per intero.
//
// Per lo screen reader un solo elemento, «nome. marcatore», come intestazione.
//
// Valori che i token non hanno (segnalati nel report del task 029): la distanza
// fra nome e marcatore (5 nel prototipo 002: uso `BaSpazioTokens.xs`).
//
// Importa solo widgets.dart: nessuna eccezione.
import 'package:flutter/widgets.dart';

import 'marcatore.dart';
import 'punto_in_corso.dart';
import 'tokens.dart';

enum BaStatoIntestazione { pubblica, suInvito, viva, inIngresso, disconnessa }

class BaIntestazione extends StatelessWidget {
  const BaIntestazione({
    super.key,
    required this.nome,
    required this.marcatore,
    this.stato = BaStatoIntestazione.viva,
    this.grande = false,
    this.inCorso,
  });

  /// Il titolo della stanza di Sipario (050): Bricolage a 36. Senza, come prima (22).
  final bool grande;

  /// La parola del marcatore «in corso» sopra il titolo, con il punto che pulsa piano; nulla = non c'è.
  final String? inCorso;

  final String nome;

  /// Il marcatore sotto il nome, già composto («entra chiunque · 5 sul palco»).
  final String marcatore;

  final BaStatoIntestazione stato;

  @override
  Widget build(BuildContext context) {
    final spenta = stato == BaStatoIntestazione.disconnessa;
    // A testo molto grande (dove il titolo smette di crescere, `BaScalaTokens.maxTitolo`) la stanza torna compatta: il
    // titolo a 22 e senza «in corso». Il testo scala, la geometria cede: lo spazio serve al palco.
    final compatta = MediaQuery.textScalerOf(context).scale(1) >= BaScalaTokens.maxTitolo;
    final titoloGrande = grande && !compatta;
    return Semantics(
      container: true,
      header: true,
      label: '$nome. $marcatore',
      excludeSemantics: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (inCorso != null && !compatta) ...[
            BaPuntoInCorso(testo: inCorso!),
            const SizedBox(height: BaSpazioTokens.s),
          ],
          Text(
            nome,
            textScaler: TextScaler.linear(BaScalaTokens.titolo(context)),
            style: (titoloGrande ? BaTestoTokens.titoloStanza : BaTestoTokens.stanza).copyWith(
              color: spenta ? BaColorTokens.testoTerzo : BaColorTokens.testoPrimo,
            ),
          ),
          const SizedBox(height: BaSpazioTokens.xs),
          BaMarcatore(
            testo: marcatore,
            colore: spenta ? BaColorTokens.testoInattivo : BaColorTokens.testoTerzo,
          ),
        ],
      ),
    );
  }
}
