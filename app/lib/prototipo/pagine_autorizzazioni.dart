// L'autorizzazione a parlare e la sua revoca (task 037c, prototipo 037 V1–V3, R1–R3, D1–D4; D-056, D-058).
//
// «Privacy e autorizzazioni» sta nelle impostazioni (il profilo non esiste ancora come schermata: ipotesi del 037) ed
// è un valore e una freccia come le altre righe: la revoca **non si agevola**. La pagina «Autorizzazioni» dice che cosa
// si è autorizzato, quando e con quale numero (finto), e «Revoca» sta in fondo, a filetto: mai la pillola chiara
// (`BaAutorizzazioniTokens.revocaConFiletto`). Senza autorizzazione, una frase e nessun tasto: non c'è un invito a darla,
// si dà quando si vuole parlare, dalla stanza (013 P1–P4).
//
// La revoca ha **un solo passo** di conferma (`revocaPassiDiConferma`, ipotesi da validare con il legale: GDPR art. 7
// comma 3): «Non ora» è la chiara e «Revoca l'autorizzazione» è spenta (047: gerarchia invertita, la revoca non si agevola). Fuori da un DEN la conferma è una pagina (R1, titolo 22);
// da dentro, dove si arriva da «Altro → Impostazioni → Privacy e autorizzazioni», un foglio (D1) con la frase in più
// della variante: **A** si resta in ascolto, **B** si esce dal DEN. Nessun testo promette la cancellazione dei dati.
import 'package:flutter/widgets.dart';

import '../design_system/marcatore.dart';
import '../design_system/pillola.dart';
import '../design_system/riga_impostazione.dart';
import 'fogli_partecipante.dart';
import 'pagina_ingresso.dart';
import 'pagina_io.dart';
import 'stato.dart';
import 'testi.dart';
import 'util.dart';

/// V2 e V3: la pagina «Autorizzazioni», nello stile Sipario di «Io» (060c, B9). Il marcatore sta sopra il titolo; la riga
/// «Autorizzazione a parlare» ha il riepilogo; le due frasi di privacy («Se ascolti soltanto…», «La registrazione e la
/// trascrizione…») sono tolte in tutti gli stati (060: da segnalare al legale, A182). Con l'autorizzazione «Indietro» è la
/// chiara e «Revoca» sta sotto, a filetto (D-056: la revoca non si agevola); negli altri due stati non c'è «Revoca» e
/// «Indietro» è a filetto. Il componente `BaPaginaAutorizzazioni` del design system non cambia: la pagina è composta qui.
class PaginaAutorizzazioni extends StatelessWidget {
  const PaginaAutorizzazioni({super.key});

  @override
  Widget build(BuildContext context) {
    final stato = ProtoScope.of(context);
    final ha = stato.haAutorizzazione;
    // Dopo una revoca fuori da un DEN: una frase ferma, nessun tasto per riaverla qui (R2).
    final dopoRevoca = stato.revocaFatta == EsitoRevoca.fuoriDaUnDen ? T.haiRevocato : null;
    return PaginaIo(
      nome: T.autorizzazioniNome,
      titolo: T.autorizzazioniTitolo,
      sopraTitolo: const BaMarcatore(testo: T.privacyMarcatore),
      corpo: [
        if (dopoRevoca != null) const Frase(T.haiRevocato, evidenza: true),
        BaRigaImpostazione.valore(
          titolo: T.autorizzazioneRiga,
          sottotitolo: ha ? T.autorizzazioneRiepilogo : T.autorizzazioneNonData,
        ),
      ],
      azioni: [
        if (ha) ...[
          pillola(T.indietro, stato.indietro, variante: BaVariantePillola.chiara),
          SecondarioIngresso(testo: T.revoca, semanticsLabel: T.revoca, onTap: () => _revoca(context, stato)),
        ] else
          SecondarioIngresso(testo: T.indietro, semanticsLabel: T.indietro, onTap: stato.indietro),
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

/// R1: l'unico passo di conferma, fuori da un DEN (B10, 060c). Due frasi: la prima e quella piccola, che dice come
/// riaverla (la frase sui dati, `T.revocaP2`, è tolta: A182). «Non ora» è la chiara e «Revoca l'autorizzazione» è il
/// filetto (047: gerarchia invertita, la revoca non si agevola).
class PaginaRevoca extends StatelessWidget {
  const PaginaRevoca({super.key});

  @override
  Widget build(BuildContext context) {
    final stato = ProtoScope.of(context);
    return PaginaIo(
      nome: T.revocaTitolo,
      titolo: T.revocaTitolo,
      corpo: const [Frase(T.revocaP1), Frase(T.revocaP3, piccola: true)],
      azioni: [
        pillola(T.nonOra, stato.indietro, variante: BaVariantePillola.chiara),
        SecondarioIngresso(
          testo: T.revocaAzione,
          semanticsLabel: T.revocaAzione,
          onTap: () {
            stato.revocaLAutorizzazione();
            stato.indietro();
          },
        ),
      ],
    );
  }
}

/// D1 e D3 (F6, 060c): la conferma da dentro un DEN, in un foglio. La frase in più dice che cosa succede qui: con la
/// variante A (il valore del token) si scende dal palco e si resta in ascolto, con la B si esce dal DEN. «Non ora» chiara,
/// «Revoca l'autorizzazione» a filetto; la frase sui dati (`T.revocaP2`) è tolta (A182).
Future<void> apriRevocaDaDentro(BuildContext context) async {
  final stato = ProtoScope.leggi(context);
  final conferma = await apriFoglioIo<bool>(
    context,
    titolo: T.revocaTitolo,
    // La frase della variante la sceglie il prototipo: il componente non decide fra A e B (A38).
    paragrafi: [T.revocaP1, stato.revocaDaDentroRestaInAscolto ? T.revocaDentroA : T.revocaDentroB],
    chiara: (foglio) => AzioneIo(T.nonOra, () => foglio.pop(false)),
    secondaria: (foglio) => AzioneIo(T.revocaAzione, () => foglio.pop(true)),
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
    return PaginaIngresso(
      nome: T.vuoiParlareNome,
      titolo: T.vuoiParlareTitolo,
      corpo: const [FraseIngresso(T.vuoiParlareFrase), FraseIngresso(T.soloAscolto, peso: true)],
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
          variante: BaVariantePillola.chiara,
        ),
        SecondarioIngresso(testo: T.nonOra, semanticsLabel: T.nonOra, onTap: () => stato.finisciAccesso(stato.nickname)),
      ],
    );
  }
}
