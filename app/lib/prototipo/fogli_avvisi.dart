// I fogli degli avvisi sui DEN e della posizione (task 024e, prototipo 031 N1, N2, Z1). Sono i fogli **prima** del
// permesso di sistema (che qui è simulato dal pannello): dicono che cosa arriva e che non arriva mai per le persone
// (G09), o come si usa la posizione e che non ci sono distanze da persone (G15). Il rifiuto è una scelta normale:
// «Non ora» è alla pari e non lascia colpa; dopo il rifiuto la frase dice dove cambiare idea. Nessun timer.
import 'package:flutter/widgets.dart';

import '../design_system/foglio.dart';
import '../design_system/richiesta_permesso.dart';
import 'stato.dart';
import 'testi.dart';
import 'util.dart';

/// Accendere «Avvisi sui DEN»: con il permesso dato si accende; mai chiesto, passa da N1; già rifiutato, da N2.
Future<void> accendiAvvisi(BuildContext context) async {
  final stato = ProtoScope.leggi(context);
  switch (stato.permessoNotifiche) {
    case PermessoSistema.consentito:
      stato.impostaAvvisi(true);
    case PermessoSistema.nonChiesto:
      await apriRichiestaAvvisi(context);
    case PermessoSistema.negato:
      await apriAvvisiSpenti(context);
  }
}

/// N1: «Consenti gli avvisi» e «Non ora» alla pari. «Non ora» è un rifiuto e porta a N2.
Future<void> apriRichiestaAvvisi(BuildContext context) async {
  final stato = ProtoScope.leggi(context);
  final consenti = await showBaFoglio<bool>(
    context,
    etichettaVelo: T.chiudi,
    builder: (foglio) => BaRichiestaPermesso(
      titolo: T.avvisiTitolo,
      frase: T.avvisiRichiestaP1,
      fraseOpzionale: T.avvisiRichiestaP2,
      consenti: azioneFoglio(T.consentiAvvisi, () => Navigator.of(foglio).pop(true)),
      nonOra: azioneFoglio(T.nonOra, () => Navigator.of(foglio).pop(false)),
    ),
  );
  if (consenti == true) {
    stato.consentiAvvisi();
  } else if (consenti == false) {
    stato.rifiutaAvvisi();
    if (context.mounted) await apriAvvisiSpenti(context);
  }
}

/// N2: dopo il rifiuto. Nessuna colpa e nessun invito a ripensarci: la frase dice dove cambiare idea. «Apri le
/// impostazioni del telefono» simula il ritorno con il permesso dato (come «Apri» del microfono).
Future<void> apriAvvisiSpenti(BuildContext context) async {
  final stato = ProtoScope.leggi(context);
  final apri = await showBaFoglio<bool>(
    context,
    etichettaVelo: T.chiudi,
    builder: (foglio) => BaRichiestaPermesso.dopoIlRifiuto(
      titolo: T.avvisiSpentiTitolo,
      frase: T.avvisiSpentiP1,
      fraseSeCambiIdea: T.avvisiSpentiP2,
      apriImpostazioni: azioneFoglio(T.apriImpostazioniTelefono, () => Navigator.of(foglio).pop(true)),
      chiudi: azioneFoglio(T.chiudi, () => Navigator.of(foglio).pop(false)),
    ),
  );
  if (apri == true) stato.consentiAvvisi();
}

/// Z1: la richiesta della posizione, sopra l'elenco o dalla riga «Posizione attuale». «Non ora» è un rifiuto: la home
/// usa la zona abituale e lo dice (Z2).
Future<void> apriRichiestaPosizione(BuildContext context) async {
  final stato = ProtoScope.leggi(context);
  final usa = await showBaFoglio<bool>(
    context,
    etichettaVelo: T.chiudi,
    builder: (foglio) => BaRichiestaPermesso(
      titolo: T.posRichiestaTitolo,
      frase: T.posRichiestaP1,
      fraseOpzionale: T.posRichiestaP2,
      consenti: azioneFoglio(T.usaLaPosizione, () => Navigator.of(foglio).pop(true)),
      nonOra: azioneFoglio(T.nonOra, () => Navigator.of(foglio).pop(false)),
    ),
  );
  if (usa != null) stato.impostaPermessoPosizione(usa ? PermessoSistema.consentito : PermessoSistema.negato);
}
