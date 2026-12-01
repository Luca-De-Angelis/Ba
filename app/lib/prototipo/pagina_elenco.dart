// L'elenco dei DEN (task 024a, prototipi 013 A6 e 014 E1): l'intestazione «DEN» con
// «in ascolto» o «puoi parlare» (037 N1, N2), le righe (viva, spenta, su invito), la riga
// «Impostazioni ›» e l'azione «Crea un DEN». Il tocco di una riga porta nella stanza
// **come pubblico** (D-006). Un DEN privato su invito si vede solo da chi può parlare
// (D-041). L'elenco ha **un'azione sola** in fondo (014b); le impostazioni sono una
// riga, non un'azione: proposta del task 024, nessun documento dice da dove si aprono.
//
// La scoperta (task 024d, 031): l'elenco diventa la home di chi ascolta, con «Proposti per te» (le righe con
// il motivo: tema o lingua scelti) e «Aperti ora»; da acceso, la riga di stato di «Disponibile a chiacchierare»
// in cima, con «Spegni». «Crea un DEN» resta l'unica azione; «Aggiungi persone ›» e «Impostazioni ›» restano
// le due righe in fondo (proposta di Luca, D-055). I punti di aggancio (G14, G07, G13) si vedono solo se li
// accende il pannello dello strumento.
//
// «Crea un DEN» (task 024b): senza l'autorizzazione a parlare passa prima dal flusso
// al volo (014 R1–R2) e poi dai passi della creazione; con l'autorizzazione apre subito i passi (C1–C5).
import 'package:flutter/widgets.dart';

import '../design_system/intestazione.dart';
import '../design_system/marcatore.dart';
import '../design_system/messaggio.dart';
import '../design_system/pillola.dart';
import '../design_system/punto_aggancio.dart';
import '../design_system/riga_den.dart';
import '../design_system/riga_impostazione.dart';
import '../design_system/tokens.dart';
import 'fogli_creazione.dart';
import 'pagina_base.dart';
import 'stato.dart';
import 'testi.dart';
import 'util.dart';

class PaginaElenco extends StatelessWidget {
  const PaginaElenco({super.key});

  @override
  Widget build(BuildContext context) {
    final stato = ProtoScope.of(context);
    return PaginaProto(
      nome: T.elencoNome,
      intestazione: BaIntestazione(
        nome: T.elencoTitolo,
        marcatore: stato.puoParlare ? T.puoiParlare : T.seiAscoltatore,
      ),
      corpo: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ..._statoDisponibile(stato),
            ..._statoPosizione(stato),
            // Dopo una revoca da dentro un DEN con la variante B (si esce): una frase ferma, nessuna spinta (037 D4).
            if (stato.revocaFatta == EsitoRevoca.uscitoDalDen) ...const [Frase(T.haiRevocato, evidenza: true), SizedBox(height: BaSpazioTokens.m)],
            if (stato.reteHomeFallisce) ...[
              const BaMessaggio(testo: T.reteHomeErrore, variante: BaVarianteMessaggio.errore),
              const SizedBox(height: BaSpazioTokens.m),
              pillola(T.riprova, stato.cambiaReteHome),
            ] else ...[
              const BaMarcatore(testo: T.propostiPerTe),
              if (stato.denProposti.isEmpty)
                const Padding(padding: EdgeInsets.symmetric(vertical: BaSpazioTokens.m), child: Frase(T.nessunaProposta))
              else
                for (final d in stato.denProposti) _riga(stato, d, motivo: stato.motivoDi(d)),
              const BaMarcatore(testo: T.apertiOra),
              for (final d in stato.denAperti) _riga(stato, d),
            ],
            if (stato.agganciVisibili) ...const [
              SizedBox(height: BaSpazioTokens.m),
              BaPuntoAggancio(titolo: T.aggancioEvidenza, sottotitolo: 'G14'),
              SizedBox(height: BaSpazioTokens.s),
              BaPuntoAggancio(titolo: T.aggancioAvvisi, sottotitolo: 'G07'),
              SizedBox(height: BaSpazioTokens.s),
              BaPuntoAggancio(titolo: T.aggancioPreferiti, sottotitolo: 'G13'),
              SizedBox(height: BaSpazioTokens.m),
            ],
            // L'ingresso di «Aggiungi persone»: il «+» di D-039 non è disegnato (proposta del 024c).
            BaRigaImpostazione.valore(titolo: T.aggiungiPersone, onTap: () => stato.vai(const Rotta(Pagina.aggiungiPersone))),
            BaRigaImpostazione.valore(
              titolo: T.impostazioniRiga,
              onTap: () => stato.vai(const Rotta(Pagina.impostazioni)),
            ),
          ],
        ),
      ],
      azioni: [
        pillola(T.creaUnDen, () => apriCreazione(context)),
      ],
    );
  }

  /// La riga di stato di «Disponibile a chiacchierare» (D4), o l'errore con il suo rimedio se con «Nessuno» in
  /// «Chi può trovarmi» non ti trova nessuno (D5).
  List<Widget> _statoDisponibile(StatoProto stato) {
    if (!stato.disponibile) return const [];
    if (stato.disponibileMaIntrovabile) {
      return [
        const BaMessaggio(testo: T.disponibileIntrovabile, variante: BaVarianteMessaggio.errore),
        const SizedBox(height: BaSpazioTokens.s),
        pillola(T.cambiaChiPuoTrovarmi, () => stato.vai(const Rotta(Pagina.chiPuoTrovarmi)), variante: BaVariantePillola.attiva),
        const SizedBox(height: BaSpazioTokens.m),
      ];
    }
    return [
      BaRigaImpostazione.stato(
        titolo: T.statoDisponibileTitolo,
        frase: T.statoDisponibileFrase,
        azione: T.spegni,
        semanticsLabel: T.spegni,
        onAzione: () => stato.impostaDisponibile(false),
      ),
      const SizedBox(height: BaSpazioTokens.m),
    ];
  }

  /// La posizione rifiutata (Z2): si usa la zona abituale e lo si dice, con la zona e «Cambia». Nessuna colpa, nessuna
  /// distanza; i DEN della zona hanno «zona abituale» nel marcatore.
  List<Widget> _statoPosizione(StatoProto stato) {
    if (stato.permessoPosizione != PermessoSistema.negato) return const [];
    return [
      BaRigaImpostazione.stato(
        titolo: T.viciniTitolo,
        frase: T.zonaAbitualeMessaggio(stato.zona),
        azione: T.cambia,
        semanticsLabel: T.cambia,
        onAzione: () => stato.vai(const Rotta(Pagina.zona)),
      ),
      const SizedBox(height: BaSpazioTokens.m),
    ];
  }

  Widget _riga(StatoProto stato, Den d, {String? motivo}) => BaRigaDen(
        nome: d.nome,
        marcatore: T.marcatoreDen(d.suInvito ? 'Su invito' : 'Entra chiunque', d.palco.length, posizione: stato.marcaPosizione(d)),
        frase: d.palco.isEmpty ? d.frase : null,
        motivo: motivo,
        presenze: d.palco.length,
        tinte: d.palco.isEmpty ? const [0] : [for (final p in d.palco) p.tinta],
        sagome: d.palco.isEmpty ? const [0] : [for (final p in d.palco) p.sagoma],
        stato: d.suInvito ? BaStatoRigaDen.suInvito : (d.palco.isEmpty ? BaStatoRigaDen.spenta : BaStatoRigaDen.viva),
        onTap: () => stato.entraInDen(d),
      );
}
