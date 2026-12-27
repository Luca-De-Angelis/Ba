// La barra in basso del prototipo (050, 031 H1): sole icone, cinque voci. Home, «Crea un DEN» (la chiara, apre
// la creazione come la pillola di prima), Persone («Aggiungi persone»), Io («Impostazioni») e Cerca, **non
// disponibile**: non ha una pagina decisa (aperta in `docs/handoff/aperte.md`). Nessun flusso nuovo: le voci portano
// alle pagine che c'erano già.
import 'package:flutter/widgets.dart';

import '../design_system/barra_navigazione.dart';
import '../design_system/icone.dart';
import 'fogli_creazione.dart';
import 'stato.dart';
import 'testi.dart';

class BarraProto extends StatelessWidget {
  const BarraProto({super.key});

  @override
  Widget build(BuildContext context) {
    final stato = ProtoScope.of(context);
    final attiva = switch (stato.corrente.pagina) {
      Pagina.elenco => 0,
      Pagina.aggiungiPersone => 3,
      Pagina.impostazioni => 4,
      _ => -1,
    };
    return BaBarraNavigazione(
      nomeBarra: T.navNome,
      attiva: attiva,
      voci: [
        BaVoceNavigazione(icona: BaTipoIcona.casa, nome: T.navHome, onTap: () => stato.vaiAllaVoce(null)),
        const BaVoceNavigazione(icona: BaTipoIcona.lente, nome: T.navCerca),
        BaVoceNavigazione(icona: BaTipoIcona.piu, nome: T.creaUnDen, centrale: true, onTap: () => apriCreazione(context)),
        BaVoceNavigazione(icona: BaTipoIcona.persone, nome: T.navPersone, onTap: () => stato.vaiAllaVoce(Pagina.aggiungiPersone)),
        BaVoceNavigazione(icona: BaTipoIcona.io, nome: T.navIo, onTap: () => stato.vaiAllaVoce(Pagina.impostazioni)),
      ],
    );
  }
}
