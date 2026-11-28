// I fogli della scoperta (task 024d, prototipo 031): la conferma prima di «Disponibile a chiacchierare»
// (D2, tre frasi) e l'invito di una persona disponibile (L2), che da chi **non ha una stanza aperta** propone di
// crearne uno con la persona già scelta (proposta di Luca, D-055: il foglio del 031 presuppone un DEN).
// Le azioni sono alla pari (a filetto): nessun gesto è obbligato, «Non ora» c'è sempre.
import 'package:flutter/widgets.dart';

import '../design_system/foglio.dart';
import '../design_system/pillola.dart';
import 'fogli_creazione.dart';
import 'persone.dart';
import 'stato.dart';
import 'testi.dart';
import 'util.dart';

/// Accendere «Disponibile a chiacchierare» passa da una conferma con **tre frasi**: la terza, più piccola,
/// dice che si spegne con un tocco e da sola quando si entra in una stanza. «Accendi» e «Non ora» alla pari.
Future<void> apriConfermaDisponibile(BuildContext context) async {
  final stato = ProtoScope.leggi(context);
  final accendi = await showBaFoglio<bool>(
    context,
    etichettaVelo: T.chiudi,
    builder: (foglio) => BaFoglio.richiesta(
      titolo: T.disponibileConfermaTitolo,
      paragrafi: const [T.disponibileP1, T.disponibileP2],
      paragrafiMinori: const [T.disponibileP3],
      azioni: [
        azioneFoglio(T.accendi, () => Navigator.of(foglio).pop(true), variante: BaVariantePillola.attiva),
        azioneFoglio(T.nonOra, () => Navigator.of(foglio).pop(false), variante: BaVariantePillola.attiva),
      ],
    ),
  );
  if (accendi == true) stato.impostaDisponibile(true);
}

/// «Invita» su una persona disponibile. Con una stanza aperta: «Invita Marta a Cena senza fretta». Senza DEN: il foglio
/// propone «Crea un DEN», con la persona già scelta fra gli invitati.
Future<void> apriInvitaDisponibile(BuildContext context, Contatto c) async {
  final stato = ProtoScope.leggi(context);
  final d = stato.denCorrente;
  if (d != null) {
    final invita = await showBaFoglio<bool>(
      context,
      etichettaVelo: T.chiudi,
      builder: (foglio) => BaFoglio.richiesta(
        titolo: T.invitaATitolo(c.nome, d.nome),
        paragrafi: const [T.invitaFrase],
        azioni: [
          azioneFoglio(T.invita, () => Navigator.of(foglio).pop(true), variante: BaVariantePillola.attiva),
          azioneFoglio(T.nonOra, () => Navigator.of(foglio).pop(false), variante: BaVariantePillola.attiva),
        ],
      ),
    );
    if (invita == true) stato.invita(c.id);
    return;
  }
  final crea = await showBaFoglio<bool>(
    context,
    etichettaVelo: T.chiudi,
    builder: (foglio) => BaFoglio.richiesta(
      titolo: T.creaDenPerInvitareTitolo(c.nome),
      paragrafi: [T.creaDenPerInvitareFrase(c.nome)],
      azioni: [
        azioneFoglio(T.creaUnDen, () => Navigator.of(foglio).pop(true), variante: BaVariantePillola.attiva),
        azioneFoglio(T.nonOra, () => Navigator.of(foglio).pop(false), variante: BaVariantePillola.attiva),
      ],
    ),
  );
  if (crea == true && context.mounted) await apriCreazione(context, invitata: c.id);
}
