// BaFoglioInvito: il foglio «Hai un invito» (task 033, Inventario C4; prototipo
// 030: I2, I3, I3 bis). Per chi ha BA: «Invito di Marta a Cena senza fretta»,
// una frase e due azioni, «Entra» e «Non ora». Due stati in cui l'invito non
// serve più: **scaduto** («Questo invito è scaduto») e **annullato** («Questo
// invito non è più valido»), con un'azione sola, «Ho capito».
//
// Un invito si accetta ascoltando: «Entra» porta fra il pubblico (D-006, D-041).
// Il foglio **non dice chi ha annullato né perché, e non dice se la persona che
// invita è nel DEN**. L'invito scade dopo 7 giorni (`BaPersoneTokens.invitoScadenza`,
// ipotesi) ma **l'interfaccia non mostra il numero di giorni**: il componente non lo
// conosce. Tutti i testi arrivano dal chiamante.
//
// **Alla pari** (task 041, A122, 030 I2; 047): «Entra» è **`chiara`** (la principale) e «Non ora» è **`attiva`**:
// è l'app a offrire la scelta e rifiutare vale quanto accettare (`BaRegole` 1; GLOSSARY
// «Alla pari»). Un invito non blocca niente e «Non ora» c'è sempre. Il chiamante può
// cambiare la variante di ognuna con `BaAzioneFoglio.variante`. **«Ho capito»** in scaduto e
// annullato è **`attiva`** (a filetto, task 042, A126): il foglio si chiude anche toccando fuori, quindi
// il gesto non è obbligato; la chiara è solo dove la pagina non si supera senza il gesto (`BaRegole` 1).
// Come in «La coda è piena adesso» (S1).
//
// Si compone con le facce che `BaFoglio` ha già (`invito` e `richiesta`): nessun
// foglio nuovo, nessuna navigazione. La notifica a schermo bloccato (I1) è una
// superficie di sistema, senza azioni (D-025): **non è un widget Flutter**.
//
// Importa solo widgets.dart: nessuna eccezione.
import 'package:flutter/widgets.dart';

import 'foglio.dart';
import 'pillola.dart';

enum BaStatoInvito { valido, scaduto, annullato }

/// La stessa azione con la variante [predefinita], se il chiamante non ne ha scelta una: «Entra» è chiara e «Non ora» è a filetto
/// (alla pari, 047), e «Ho capito» (scaduto, annullato) è a filetto perché il foglio si chiude anche toccando fuori.
BaAzioneFoglio _conVariante(BaAzioneFoglio a, BaVariantePillola predefinita) =>
    BaAzioneFoglio(testo: a.testo, semanticsLabel: a.semanticsLabel, onTap: a.onTap, variante: a.variante ?? predefinita);

class BaFoglioInvito extends StatelessWidget {
  const BaFoglioInvito._({super.key, required this.stato, required this.foglio});

  /// L'invito si può accettare: [titolo] («Invito di Marta a Cena senza
  /// fretta»), la [frase] («Entri ad ascoltare.»), «Entra» e «Non ora».
  BaFoglioInvito.valido({
    Key? key,
    required String titolo,
    required String frase,
    required BaAzioneFoglio entra,
    required BaAzioneFoglio nonOra,
  }) : this._(
          key: key,
          stato: BaStatoInvito.valido,
          foglio: BaFoglio.invito(titolo: titolo, paragrafi: [frase], azioni: [_conVariante(entra, BaVariantePillola.chiara), _conVariante(nonOra, BaVariantePillola.attiva)]),
        );

  /// L'invito è scaduto («Questo invito è scaduto», «Chiedi a Marta di invitarti
  /// di nuovo.»): un'azione sola, «Ho capito».
  BaFoglioInvito.scaduto({
    Key? key,
    required String titolo,
    required String frase,
    required BaAzioneFoglio haCapito,
  }) : this._(
          key: key,
          stato: BaStatoInvito.scaduto,
          foglio: BaFoglio.richiesta(titolo: titolo, paragrafi: [frase], azioni: [_conVariante(haCapito, BaVariantePillola.attiva)]),
        );

  /// L'invito è stato annullato («Questo invito non è più valido», «Chi lo ha
  /// mandato lo ha annullato.»): un'azione sola, «Ho capito». Non dice chi né
  /// perché.
  BaFoglioInvito.annullato({
    Key? key,
    required String titolo,
    required String frase,
    required BaAzioneFoglio haCapito,
  }) : this._(
          key: key,
          stato: BaStatoInvito.annullato,
          foglio: BaFoglio.richiesta(titolo: titolo, paragrafi: [frase], azioni: [_conVariante(haCapito, BaVariantePillola.attiva)]),
        );

  final BaStatoInvito stato;
  final BaFoglio foglio;

  @override
  Widget build(BuildContext context) => foglio;
}
