// Le impostazioni (task 024a, prototipo 001 5d) e la pagina «Persone bloccate» (001 5j), nello stile Sipario di «Io»
// (task 060c, Design 060: `pagina_io.dart`). Righe: lingua e microfono (di sola lettura), «Persone bloccate», «Parlare»
// (037 N3, N4: una frase ferma, senza «ascoltatore» né «partecipante»), «Privacy e autorizzazioni» (la pagina e la
// revoca, in `pagine_autorizzazioni.dart`), «Esci da BA» (apre una conferma e poi porta al login: 060, proposta di
// Design). L'ordine è quello di sempre; i gruppi (Lingua · Microfono / Chi può trovarmi · Disponibile / Avvisi · Temi ·
// Lingue / Posizione · Zona / Richiamo / Persone bloccate / Parlare · Privacy / Esci) sono fatti **solo con lo spazio**.
//
// Le segnalazioni (microfono negato, avvisi spenti dal telefono, «Disponibile» con «Nessuno») hanno il segno e la frase
// sotto la riga e l'azione a filetto sotto la frase, non accanto all'interruttore: a 2,0 non c'è abbastanza larghezza.
// L'interruttore è senza parola (`senzaParola`): lo stato è la pista gialla e il pallino a destra; il suo nome resta per
// lo screen reader.
//
// «Sblocca» toglie la persona dall'elenco subito: lo stato «sblocco in corso» del
// design ha bisogno del tempo, e senza timer non c'è.
import 'package:flutter/widgets.dart';

import '../design_system/marcatore.dart';
import '../design_system/riga_bloccata.dart';
import '../design_system/riga_impostazione.dart';
import '../design_system/tokens.dart';
import 'fogli_avvisi.dart';
import 'fogli_scoperta.dart';
import 'barra_nav.dart';
import 'pagina_ingresso.dart';
import 'pagina_io.dart';
import 'stato.dart';
import 'testi.dart';
import 'util.dart';

// -------------------------------------------------------------- impostazioni

class PaginaImpostazioni extends StatelessWidget {
  const PaginaImpostazioni({super.key});

  @override
  Widget build(BuildContext context) {
    final stato = ProtoScope.of(context);
    return PaginaIo(
      nome: T.impostazioniNome,
      titolo: T.impostazioniTitolo,
      intestazioneFissa: true,
      corpo: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Di sola lettura: nel prototipo la lingua è una e il permesso è dato.
            BaRigaImpostazione.valore(valoreADestra: true, titolo: T.lingua, valore: T.italiano),
            // Il permesso lo cambia il pannello; «Apri» simula il ritorno dalle impostazioni del telefono
            // con il permesso dato.
            if (stato.permessoMic)
              BaRigaImpostazione.valore(valoreADestra: true, titolo: T.microfono, valore: T.consentito)
            else ...[
              BaRigaImpostazione.valore(valoreADestra: true, titolo: T.microfono, sottotitolo: T.micNegata),
              Padding(
                padding: const EdgeInsets.only(bottom: BaSpazioTokens.s),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: IntrinsicWidth(
                    child: AzioneNellaRiga(
                      testo: T.apri,
                      semanticsLabel: '${T.apri} ${T.microfono}',
                      onTap: () => stato.impostaPermessoMic(true),
                    ),
                  ),
                ),
              ),
            ],
            const SpazioGruppo(),
            // «Chi può trovarmi» (030 V1): parte «Chi conosco».
            BaRigaImpostazione.valore(
              valoreADestra: true,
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
              senzaParola: true,
              onCambia: (v) => v ? apriConfermaDisponibile(context) : stato.impostaDisponibile(false),
            ),
            if (stato.disponibileMaIntrovabile)
              const Padding(
                padding: EdgeInsets.only(top: BaSpazioTokens.s),
                child: SegnalazioneIo(frase: T.disponibileIntrovabile),
              ),
            const SpazioGruppo(),
            // «Avvisi sui DEN» (024e, 031 N1–N5): per i DEN su un tema o una lingua che scegli, mai per le persone.
            // Accendere passa dalla richiesta del permesso; se il telefono ha spento le notifiche l'interruttore resta
            // com'è e una frase lo dice, con la via per cambiarlo.
            BaRigaImpostazione.interruttore(
              titolo: T.avvisiTitolo,
              descrizione: T.avvisiDescr,
              acceso: stato.avvisiAccesi,
              parolaAcceso: T.acceso,
              parolaSpento: T.spento,
              senzaParola: true,
              onCambia: (v) => v ? accendiAvvisi(context) : stato.impostaAvvisi(false),
            ),
            if (stato.avvisiSpentiDalTelefono)
              Padding(
                padding: const EdgeInsets.only(top: BaSpazioTokens.s, bottom: BaSpazioTokens.s),
                child: SegnalazioneIo(
                  frase: T.notificheSpente,
                  azione: T.apriImpostazioniTelefono,
                  onAzione: stato.consentiAvvisi,
                ),
              ),
            // I temi e le lingue dei DEN che si scelgono: da loro nascono «Proposti per te» (024d).
            BaRigaImpostazione.valore(
              valoreADestra: true,
              titolo: T.temiRiga,
              valore: T.nTemi(stato.temi.length),
              onTap: () => stato.vai(const Rotta(Pagina.temi)),
            ),
            BaRigaImpostazione.valore(
              valoreADestra: true,
              titolo: T.lingueRiga,
              valore: T.nTemi(stato.lingue.length),
              onTap: () => stato.vai(const Rotta(Pagina.lingue)),
            ),
            const Padding(padding: EdgeInsets.only(top: BaSpazioTokens.s), child: Frase(T.avvisiPersone, piccola: true)),
            const SpazioGruppo(),
            // La posizione (024e, 031 Z1–Z4): si usa solo mentre guardi l'elenco; mai distanze da persone. Non chiesta,
            // la riga apre la richiesta; dato o negato, il permesso si cambia dal telefono (qui, dal pannello).
            BaRigaImpostazione.valore(
              valoreADestra: true,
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
              valoreADestra: true,
              titolo: T.zonaAbituale,
              sottotitolo: T.zonaSotto,
              valore: stato.zona,
              onTap: () => stato.vai(const Rotta(Pagina.zona)),
            ),
            const SpazioGruppo(),
            // Il richiamo (030 C1–C2): parte spento; acceso, le due liste di persone.
            BaRigaImpostazione.interruttore(
              titolo: T.richiamo,
              descrizione: stato.richiamoAcceso ? T.richiamoAccesoFrase : T.richiamoSpentoFrase,
              acceso: stato.richiamoAcceso,
              parolaAcceso: T.acceso,
              parolaSpento: T.spento,
              senzaParola: true,
              onCambia: stato.impostaRichiamo,
            ),
            if (stato.richiamoAcceso) ...[
              BaRigaImpostazione.valore(
                valoreADestra: true,
                titolo: T.chiPuoiAvvisare,
                sottotitolo: T.chiPuoiAvvisareSotto,
                valore: T.nPersone(stato.avvisoA.length),
                onTap: () => stato.vai(const Rotta(Pagina.chiPuoiAvvisare)),
              ),
              BaRigaImpostazione.valore(
                valoreADestra: true,
                titolo: T.chiPuoAvvisarti,
                sottotitolo: T.chiPuoAvvisartiSotto,
                onTap: () => stato.vai(const Rotta(Pagina.chiPuoAvvisarti)),
              ),
              const Padding(padding: EdgeInsets.only(top: BaSpazioTokens.s), child: Frase(T.richiamoRassicura, piccola: true)),
            ],
            const SpazioGruppo(),
            BaRigaImpostazione.valore(
              valoreADestra: true,
              titolo: T.personeBloccate,
              valore: T.nPersone(stato.bloccate.length),
              onTap: () => stato.vai(const Rotta(Pagina.bloccate)),
            ),
            const SpazioGruppo(),
            // «Parlare» (037 N3, N4): una frase ferma, senza «ascoltatore» né «partecipante»; la revoca non è qui: sta in
            // «Privacy e autorizzazioni», non in evidenza (D-056). Riga ferma: non è un'azione.
            RigaFermaIo(titolo: T.parlareRiga, sottotitolo: stato.puoParlare ? T.parlareCon : T.parlareSenza),
            BaRigaImpostazione.valore(
              valoreADestra: true,
              titolo: T.privacyRiga,
              sottotitolo: T.privacySotto,
              onTap: () => stato.vai(const Rotta(Pagina.autorizzazioni)),
            ),
            const SpazioGruppo(),
            // «Esci da BA»: apre una conferma (060); poi porta ad A1.
            RigaFermaIo(titolo: T.esciDaBa, onTap: () => apriConfermaEsci(context)),
          ],
        ),
      ],
      azioni: [SecondarioIngresso(testo: T.indietro, semanticsLabel: T.indietro, onTap: stato.indietro)],
      piede: const BarraProto(),
    );
  }
}

/// «Esci da BA»: la conferma (060, proposta di Design). «Non ora» è la chiara e resta dov'è; «Esci da BA» è il filetto e
/// porta ad A1 (`esciDaBa`).
Future<void> apriConfermaEsci(BuildContext context) async {
  final stato = ProtoScope.leggi(context);
  final esci = await apriFoglioIo<bool>(
    context,
    titolo: T.esciTitolo,
    paragrafi: const [T.esciFrase],
    chiara: (foglio) => AzioneIo(T.nonOra, () => foglio.pop(false)),
    secondaria: (foglio) => AzioneIo(T.esciDaBa, () => foglio.pop(true)),
  );
  if (esci == true) stato.esciDaBa();
}

// ------------------------------------------------------------ persone bloccate

class PaginaBloccate extends StatelessWidget {
  const PaginaBloccate({super.key});

  @override
  Widget build(BuildContext context) {
    final stato = ProtoScope.of(context);
    final righe = stato.righeBloccate;
    return PaginaIo(
      nome: T.bloccateNome,
      titolo: T.bloccateTitolo,
      corpo: [
        // Nessuno da mostrare (alla riapertura, se l'ultima persona è stata sbloccata): la pagina lo dice (041, A121).
        if (righe.isEmpty)
          const Frase(T.bloccateVuota)
        else ...[
          // L'introduzione sta sotto il titolo (043, A133, come in Fase 2 5d): chi apre la pagina legge prima che cosa
          // succede, poi la lista. Scorre con la lista (non è ancorata) e a lista vuota non c'è: descrive persone già in
          // elenco. Il testo è quello del 041 (060).
          const Frase(T.bloccateNota041, piccola: true),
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
      azioni: [SecondarioIngresso(testo: T.indietro, semanticsLabel: T.indietro, onTap: stato.indietro)],
    );
  }
}
