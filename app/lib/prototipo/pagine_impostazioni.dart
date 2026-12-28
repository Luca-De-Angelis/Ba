// Le impostazioni (task 024a, prototipo 001 5d) e la pagina «Persone bloccate» (001 5j). Righe: lingua e
// microfono (di sola lettura, chiaramente inattive), «Persone bloccate», «Parlare» (037 N3, N4: una frase ferma, senza
// «ascoltatore» né «partecipante»), «Privacy e autorizzazioni» (la pagina e la revoca, in `pagine_autorizzazioni.dart`),
// «Esci da BA» (porta al login: proposta del task 024, nessun documento dice dove si va). L'azione con la conseguenza scritta che c'era prima (task 024) e le sue
// due conferme non ci sono più: D-056 le sostituisce con la revoca in un solo passo (task 037c).
//
// Il permesso del microfono negato (simulazione del pannello) mostra «Negato» con «Apri» (001).
//
// «Sblocca» toglie la persona dall'elenco subito: lo stato «sblocco in corso» del
// design ha bisogno del tempo, e senza timer non c'è.
import 'package:flutter/widgets.dart';

import '../design_system/marcatore.dart';
import '../design_system/messaggio.dart';
import '../design_system/pillola.dart';
import '../design_system/riga_bloccata.dart';
import '../design_system/riga_impostazione.dart';
import '../design_system/tokens.dart';
import 'fogli_avvisi.dart';
import 'fogli_scoperta.dart';
import 'barra_nav.dart';
import 'pagina_base.dart';
import 'stato.dart';
import 'testi.dart';
import 'util.dart';

// -------------------------------------------------------------- impostazioni

class PaginaImpostazioni extends StatelessWidget {
  const PaginaImpostazioni({super.key});

  @override
  Widget build(BuildContext context) {
    final stato = ProtoScope.of(context);
    return PaginaProto(
      nome: T.impostazioniNome,
      titolo: T.impostazioniTitolo,
      stileTitolo: BaTestoTokens.titoloScheda,
      corpo: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Di sola lettura: nel prototipo la lingua è una e il permesso è dato.
            BaRigaImpostazione.valore(titolo: T.lingua, valore: T.italiano),
            // Il permesso lo cambia il pannello; «Apri» simula il ritorno dalle impostazioni del telefono
            // con il permesso dato.
            if (stato.permessoMic)
              BaRigaImpostazione.valore(titolo: T.microfono, valore: T.consentito)
            else
              BaRigaImpostazione.negata(
                titolo: T.microfono,
                frase: T.micNegata,
                apri: T.apri,
                apriSemanticsLabel: '${T.apri} ${T.microfono}',
                onApri: () => stato.impostaPermessoMic(true),
              ),
            // «Chi può trovarmi» (030 V1): parte «Chi conosco».
            BaRigaImpostazione.valore(
              titolo: T.chiPuoTrovarmi,
              valore: switch (stato.visibilita) {
                Visibilita.nessuno => T.visNessuno,
                Visibilita.conosco => T.visConosco,
                Visibilita.tutti => T.visTutti,
              },
              sottotitolo: T.visConoscoFrase,
              onTap: () => stato.vai(const Rotta(Pagina.chiPuoTrovarmi)),
            ),
            // «Disponibile a chiacchierare» (024d, 031 D1–D6): parte spento; accendere passa da una conferma.
            BaRigaImpostazione.interruttore(
              titolo: T.disponibileTitolo,
              descrizione: T.disponibileDescr,
              acceso: stato.disponibile,
              parolaAcceso: T.acceso,
              parolaSpento: T.spento,
              onCambia: (v) => v ? apriConfermaDisponibile(context) : stato.impostaDisponibile(false),
            ),
            if (stato.disponibileMaIntrovabile)
              const Padding(padding: EdgeInsets.only(bottom: BaSpazioTokens.m), child: Frase(T.disponibileIntrovabile, piccola: true)),
            // «Avvisi sui DEN» (024e, 031 N1–N5): per i DEN su un tema o una lingua che scegli, mai per le persone.
            // Accendere passa dalla richiesta del permesso; se il telefono ha spento le notifiche l'interruttore resta
            // com'è e una frase lo dice, con la via per cambiarlo.
            BaRigaImpostazione.interruttore(
              titolo: T.avvisiTitolo,
              descrizione: T.avvisiDescr,
              acceso: stato.avvisiAccesi,
              parolaAcceso: T.acceso,
              parolaSpento: T.spento,
              onCambia: (v) => v ? accendiAvvisi(context) : stato.impostaAvvisi(false),
            ),
            if (stato.avvisiSpentiDalTelefono) ...[
              const BaMessaggio(testo: T.notificheSpente, variante: BaVarianteMessaggio.errore),
              const SizedBox(height: BaSpazioTokens.s),
              pillola(T.apriImpostazioniTelefono, stato.consentiAvvisi, variante: BaVariantePillola.attiva),
              const SizedBox(height: BaSpazioTokens.m),
            ],
            // I temi e le lingue dei DEN che si scelgono: da loro nascono «Proposti per te» (024d).
            BaRigaImpostazione.valore(
              titolo: T.temiRiga,
              valore: T.nTemi(stato.temi.length),
              onTap: () => stato.vai(const Rotta(Pagina.temi)),
            ),
            BaRigaImpostazione.valore(
              titolo: T.lingueRiga,
              valore: T.nTemi(stato.lingue.length),
              onTap: () => stato.vai(const Rotta(Pagina.lingue)),
            ),
            const Padding(padding: EdgeInsets.only(bottom: BaSpazioTokens.m), child: Frase(T.avvisiPersone, piccola: true)),
            // La posizione (024e, 031 Z1–Z4): si usa solo mentre guardi l'elenco; mai distanze da persone. Non chiesta,
            // la riga apre la richiesta; dato o negato, il permesso si cambia dal telefono (qui, dal pannello).
            BaRigaImpostazione.valore(
              titolo: T.posizioneAttuale,
              sottotitolo: T.posizioneSotto,
              valore: switch (stato.permessoPosizione) {
                PermessoSistema.nonChiesto => T.posNonChiesta,
                PermessoSistema.consentito => T.posConsentita,
                PermessoSistema.negato => T.posNonAutorizzata,
              },
              onTap: stato.permessoPosizione == PermessoSistema.nonChiesto ? () => apriRichiestaPosizione(context) : null,
            ),
            BaRigaImpostazione.valore(
              titolo: T.zonaAbituale,
              sottotitolo: T.zonaSotto,
              valore: stato.zona,
              onTap: () => stato.vai(const Rotta(Pagina.zona)),
            ),
            // Il richiamo (030 C1–C2): parte spento; acceso, le due liste di persone.
            BaRigaImpostazione.interruttore(
              titolo: T.richiamo,
              descrizione: stato.richiamoAcceso ? T.richiamoAccesoFrase : T.richiamoSpentoFrase,
              acceso: stato.richiamoAcceso,
              parolaAcceso: T.acceso,
              parolaSpento: T.spento,
              onCambia: stato.impostaRichiamo,
            ),
            if (stato.richiamoAcceso) ...[
              BaRigaImpostazione.valore(
                titolo: T.chiPuoiAvvisare,
                sottotitolo: T.chiPuoiAvvisareSotto,
                valore: T.nPersone(stato.avvisoA.length),
                onTap: () => stato.vai(const Rotta(Pagina.chiPuoiAvvisare)),
              ),
              BaRigaImpostazione.valore(
                titolo: T.chiPuoAvvisarti,
                sottotitolo: T.chiPuoAvvisartiSotto,
                onTap: () => stato.vai(const Rotta(Pagina.chiPuoAvvisarti)),
              ),
              const Padding(padding: EdgeInsets.only(top: BaSpazioTokens.m), child: Frase(T.richiamoRassicura, piccola: true)),
            ],
            BaRigaImpostazione.valore(
              titolo: T.personeBloccate,
              valore: T.nPersone(stato.bloccate.length),
              onTap: () => stato.vai(const Rotta(Pagina.bloccate)),
            ),
            // «Parlare» (037 N3, N4): una frase ferma, senza «ascoltatore» né «partecipante»; la revoca non è qui: sta in
            // «Privacy e autorizzazioni», non in evidenza (D-056).
            BaRigaImpostazione.valore(
              titolo: T.parlareRiga,
              sottotitolo: stato.puoParlare ? T.parlareCon : T.parlareSenza,
            ),
            BaRigaImpostazione.valore(
              titolo: T.privacyRiga,
              sottotitolo: T.privacySotto,
              onTap: () => stato.vai(const Rotta(Pagina.autorizzazioni)),
            ),
            BaRigaImpostazione.valore(titolo: T.esciDaBa, onTap: stato.esciDaBa),
          ],
        ),
      ],
      azioni: [pillola(T.indietro, stato.indietro, variante: BaVariantePillola.spenta)],
      piede: const BarraProto(),
    );
  }
}

// ------------------------------------------------------------ persone bloccate

class PaginaBloccate extends StatelessWidget {
  const PaginaBloccate({super.key});

  @override
  Widget build(BuildContext context) {
    final stato = ProtoScope.of(context);
    final righe = stato.righeBloccate;
    return PaginaProto(
      nome: T.bloccateNome,
      titolo: T.bloccateTitolo,
      stileTitolo: BaTestoTokens.titoloScheda,
      corpo: [
        // Nessuno da mostrare (alla riapertura, se l'ultima persona è stata sbloccata): la pagina lo dice (041, A121).
        if (righe.isEmpty)
          const Frase(T.bloccateVuota)
        else ...[
          // L'introduzione sta sotto il titolo (043, A133, come in Fase 2 5d): chi apre la pagina legge prima che cosa
          // succede, poi la lista. Scorre con la lista (non è ancorata) e a lista vuota non c'è: descrive persone già in elenco.
          const Frase(T.bloccateNota, piccola: true),
          const BaMarcatore(testo: T.bloccateGruppo),
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final r in righe)
                BaRigaBloccata(
                  key: ValueKey(r.persona.id),
                  nome: r.persona.nome,
                  iniziali: r.persona.iniziali,
                  tinta: r.persona.tinta,
                  sagoma: r.persona.sagoma,
                  data: stato.quandoBloccata(r.persona),
                  // «✓ Sblocco fatto» resta finché si lascia la pagina (041): la riga la toglie il prototipo, non un timer.
                  stato: r.fatto ? BaStatoRigaBloccata.sbloccata : BaStatoRigaBloccata.bloccata,
                  sbloccaTesto: T.sblocca,
                  sbloccoFattoTesto: T.sbloccoFatto,
                  sbloccaSemanticsLabel: '${T.sblocca} ${r.persona.nome}',
                  onSblocca: () => stato.sblocca(r.persona),
                ),
            ],
          ),
        ],
      ],
      azioni: [pillola(T.indietro, stato.indietro, variante: BaVariantePillola.spenta)],
    );
  }
}
