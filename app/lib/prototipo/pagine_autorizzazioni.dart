// L'autorizzazione a parlare e la sua revoca (task 037c, prototipo 037 V1–V3, R1–R3, D1–D4; D-056, D-058).
//
// «Privacy e autorizzazioni» sta nelle impostazioni (il profilo non esiste ancora come schermata: ipotesi del 037) ed
// è un valore e una freccia come le altre righe: la revoca **non si agevola**. La pagina «Autorizzazioni» dice che cosa
// si è autorizzato, quando e con quale numero (finto), e «Revoca» sta in fondo, a filetto: mai la pillola chiara
// (`BaAutorizzazioniTokens.revocaConFiletto`). Senza autorizzazione, una frase e nessun tasto: non c'è un invito a darla,
// si dà quando si vuole parlare, dalla stanza (013 P1–P4).
//
// La revoca ha **un solo passo** di conferma (`revocaPassiDiConferma`, ipotesi da validare con il legale: GDPR art. 7
// comma 3): «Revoca l'autorizzazione» e «Non ora» alla pari. Fuori da un DEN la conferma è una pagina (R1, titolo 22);
// da dentro, dove si arriva da «Altro → Impostazioni → Privacy e autorizzazioni», un foglio (D1) con la frase in più
// della variante: **A** si resta in ascolto, **B** si esce dal DEN. Nessun testo promette la cancellazione dei dati.
import 'package:flutter/widgets.dart';

import '../design_system/foglio.dart';
import '../design_system/marcatore.dart';
import '../design_system/pillola.dart';
import '../design_system/riga_impostazione.dart';
import '../design_system/tokens.dart';
import 'fogli_partecipante.dart';
import 'pagina_base.dart';
import 'stato.dart';
import 'testi.dart';
import 'util.dart';

/// Quante conferme chiede la revoca: una (D-058). Se il token cambiasse, serve un secondo passo.
const int _passiDiConferma = BaAutorizzazioniTokens.revocaPassiDiConferma;

class PaginaAutorizzazioni extends StatelessWidget {
  const PaginaAutorizzazioni({super.key});

  @override
  Widget build(BuildContext context) {
    final stato = ProtoScope.of(context);
    final ha = stato.haAutorizzazione;
    return PaginaProto(
      nome: T.autorizzazioniNome,
      titolo: T.autorizzazioniTitolo,
      corpo: [
        const BaMarcatore(testo: T.privacyMarcatore),
        // Dopo una revoca fuori da un DEN: una frase ferma, nessun tasto per riaverla qui (R2).
        if (stato.revocaFatta == EsitoRevoca.fuoriDaUnDen) const Frase(T.haiRevocato, evidenza: true),
        BaRigaImpostazione.valore(
          titolo: T.autorizzazioneRiga,
          sottotitolo: ha ? T.autorizzazioneRiepilogo : T.autorizzazioneNonData,
        ),
        Frase(T.soloAscolto, piccola: !ha),
        if (ha) const Frase(T.soloQuandoParli, piccola: true),
      ],
      azioni: [
        // La revoca non si agevola: a filetto (variante `attiva`), mai `chiara`; sta sopra «Indietro» e non ha altro.
        if (ha) pillola(T.revoca, () => _revoca(context, stato), variante: BaVariantePillola.attiva),
        pillola(T.indietro, stato.indietro, variante: BaVariantePillola.spenta),
      ],
    );
  }

  /// Fuori da un DEN la pagina di conferma (R1); da dentro il foglio (D1).
  void _revoca(BuildContext context, StatoProto stato) {
    if (stato.denCorrente == null) {
      stato.vai(const Rotta(Pagina.revoca));
    } else {
      apriRevocaDaDentro(context);
    }
  }
}

/// R1: l'unico passo di conferma, fuori da un DEN. Titolo 22 (è un flusso). «Revoca l'autorizzazione» e «Non ora» alla
/// pari; la terza frase, più piccola, dice come riaverla.
class PaginaRevoca extends StatelessWidget {
  const PaginaRevoca({super.key});

  @override
  Widget build(BuildContext context) {
    assert(_passiDiConferma == 1, 'la revoca ha un solo passo di conferma (D-058): con più passi serve una pagina in più');
    final stato = ProtoScope.of(context);
    return PaginaProto(
      nome: T.revocaTitolo,
      titolo: T.revocaTitolo,
      corpo: const [Frase(T.revocaP1), Frase(T.revocaP2), Frase(T.revocaP3, piccola: true)],
      azioni: [
        pillola(T.revocaAzione, () {
          stato.revocaLAutorizzazione();
          stato.indietro();
        }, variante: BaVariantePillola.attiva),
        pillola(T.nonOra, stato.indietro, variante: BaVariantePillola.attiva),
      ],
    );
  }
}

/// D1 e D3: la conferma da dentro un DEN, in un foglio. La frase in più dice che cosa succede qui: con la variante A
/// (il valore del token) si scende dal palco e si resta in ascolto, con la B si esce dal DEN.
Future<void> apriRevocaDaDentro(BuildContext context) async {
  final stato = ProtoScope.leggi(context);
  final conferma = await showBaFoglio<bool>(
    context,
    etichettaVelo: T.chiudi,
    builder: (foglio) => BaFoglio.richiesta(
      titolo: T.revocaTitolo,
      paragrafi: [T.revocaP1, stato.revocaDaDentroRestaInAscolto ? T.revocaDentroA : T.revocaDentroB],
      paragrafiMinori: const [T.revocaP2],
      azioni: [
        azioneFoglio(T.revocaAzione, () => Navigator.of(foglio).pop(true), variante: BaVariantePillola.attiva),
        azioneFoglio(T.nonOra, () => Navigator.of(foglio).pop(false), variante: BaVariantePillola.attiva),
      ],
    ),
  );
  if (conferma == true) stato.revocaLAutorizzazione();
}

/// G1: il passo facoltativo a fine registrazione (D-057): «Vuoi poter parlare?», con «Verifica il numero ora» e
/// «Non ora» alla pari (l'app prosegue anche senza). Riusa i passi del numero, del codice e del consenso (013 P2–P4);
/// «Non ora» porta all'elenco in ascolto, senza colpa e senza ripresentare la domanda: si parla dalla stanza.
class PaginaVuoiParlare extends StatelessWidget {
  const PaginaVuoiParlare({super.key});

  @override
  Widget build(BuildContext context) {
    final stato = ProtoScope.of(context);
    return PaginaProto(
      nome: T.vuoiParlareNome,
      titolo: T.vuoiParlareTitolo,
      corpo: const [Frase(T.vuoiParlareFrase), Frase(T.soloAscolto)],
      azioni: [
        pillola(
          T.verificaOra,
          () => apriFoglioPartecipante(
            context,
            perCreare: false,
            perRegistrazione: true,
            alTermine: () {
              stato.daiLAutorizzazione();
              stato.finisciAccesso(stato.nickname);
            },
          ),
          variante: BaVariantePillola.attiva,
        ),
        pillola(T.nonOra, () => stato.finisciAccesso(stato.nickname), variante: BaVariantePillola.attiva),
      ],
    );
  }
}
