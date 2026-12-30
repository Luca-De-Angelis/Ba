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
// **Testo grande (054c):** il titolo non torna più a 22 né perde «in corso»: da 1,6 usa `titoloScheda`.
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
    this.marcatoreVisibile = true,
    this.unaRiga = false,
  });

  /// Il titolo su una riga con i puntini (A169, decisione 057: `titoloUnaRigaConFascia`). Il nome intero resta nel
  /// nome per lo screen reader.
  final bool unaRiga;

  /// Falso nella stanza compatta (054c): il marcatore («entra chiunque») non si vede, lo dice il lucchetto nella riga
  /// delle informazioni, e per lo screen reader resta nel nome «nome. marcatore».
  final bool marcatoreVisibile;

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
    // Il titolo della stanza (36) cresce con il testo fino a 1,6 (`BaScalaTokens.maxTitolo`, al massimo 57,6). Da lì
    // smette di crescere e passa allo stile scheda (24 × 1,6 = 38,4): una riga per «Cucina di notte», e il palco
    // sotto non scorre (054, D-068). «In corso» resta a ogni scala (il suo tetto è `maxMarcatore`).
    final oltreTetto = MediaQuery.textScalerOf(context).scale(1) >= BaScalaTokens.maxTitolo;
    final stile = grande ? (oltreTetto ? BaTestoTokens.titoloScheda : BaTestoTokens.titoloStanza) : BaTestoTokens.stanza;
    return Semantics(
      container: true,
      header: true,
      label: '$nome. $marcatore',
      excludeSemantics: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (inCorso != null) ...[
            BaPuntoInCorso(testo: inCorso!),
            const SizedBox(height: BaSpazioTokens.s),
          ],
          Text(
            nome,
            maxLines: unaRiga ? 1 : null,
            overflow: unaRiga ? TextOverflow.ellipsis : TextOverflow.clip,
            textScaler: TextScaler.linear(BaScalaTokens.titolo(context)),
            style: stile.copyWith(
              color: spenta ? BaColorTokens.testoTerzo : BaColorTokens.testoPrimo,
            ),
          ),
          if (marcatoreVisibile) ...[
            const SizedBox(height: BaSpazioTokens.xs),
            BaMarcatore(
              testo: marcatore,
              colore: spenta ? BaColorTokens.testoInattivo : BaColorTokens.testoTerzo,
            ),
          ],
        ],
      ),
    );
  }
}
