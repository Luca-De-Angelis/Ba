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

import '../design_system/conferma_revoca.dart';
import '../design_system/foglio.dart';
import '../design_system/pagina_autorizzazioni.dart';
import '../design_system/pillola.dart';
import '../design_system/tokens.dart';
import 'fogli_partecipante.dart';
import 'pagina_base.dart';
import 'pagina_ingresso.dart';
import 'stato.dart';
import 'testi.dart';
import 'util.dart';

/// V2 e V3: la pagina «Autorizzazioni». Compone `BaPaginaAutorizzazioni` (task 039e) con lo stato finto: sceglie il
/// caso (con o senza autorizzazione), passa i testi di `T` e tiene «Indietro», che è navigazione e non è del design.
class PaginaAutorizzazioni extends StatelessWidget {
  const PaginaAutorizzazioni({super.key});

  @override
  Widget build(BuildContext context) {
    final stato = ProtoScope.of(context);
    final ha = stato.haAutorizzazione;
    // Dopo una revoca fuori da un DEN: una frase ferma, nessun tasto per riaverla qui (R2).
    final dopoRevoca = stato.revocaFatta == EsitoRevoca.fuoriDaUnDen ? T.haiRevocato : null;
    final indietro = pillola(T.indietro, stato.indietro, variante: BaVariantePillola.spenta);
    return PaginaGuscio(
      nome: T.autorizzazioniNome,
      figlio: (context, titoloFocus) {
        final titolo = TitoloPagina(focus: titoloFocus, testo: T.autorizzazioniTitolo, stile: BaTestoTokens.titoloScheda);
        return ha
            ? BaPaginaAutorizzazioni.con(
                titolo: titolo,
                marcatore: T.privacyMarcatore,
                rigaTitolo: T.autorizzazioneRiga,
                riepilogo: T.autorizzazioneRiepilogo,
                fraseAscolto: T.soloAscolto,
                fraseRegistrazione: T.soloQuandoParli,
                revocaTesto: T.revoca,
                onRevoca: () => _revoca(context, stato),
                fraseDopoRevoca: dopoRevoca,
                azioniInPiu: [indietro],
              )
            : BaPaginaAutorizzazioni.senza(
                titolo: titolo,
                marcatore: T.privacyMarcatore,
                rigaTitolo: T.autorizzazioneRiga,
                riepilogo: T.autorizzazioneNonData,
                fraseAscolto: T.soloAscolto,
                fraseDopoRevoca: dopoRevoca,
                azioniInPiu: [indietro],
              );
      },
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

/// R1: l'unico passo di conferma, fuori da un DEN. Compone `BaConfermaRevoca.pagina` (task 039e): titolo 22 (è un
/// flusso), «Non ora» chiara e «Revoca l'autorizzazione» spenta (047); la terza frase, più piccola, dice come riaverla.
class PaginaRevoca extends StatelessWidget {
  const PaginaRevoca({super.key});

  @override
  Widget build(BuildContext context) {
    final stato = ProtoScope.of(context);
    return PaginaGuscio(
      nome: T.revocaTitolo,
      figlio: (context, titoloFocus) => BaConfermaRevoca.pagina(
        titolo: TitoloPagina(focus: titoloFocus, testo: T.revocaTitolo, stile: BaTestoTokens.titoloScheda),
        paragrafi: const [T.revocaP1, T.revocaP2],
        paragrafiMinori: const [T.revocaP3],
        revocaTesto: T.revocaAzione,
        nonOraTesto: T.nonOra,
        onRevoca: () {
          stato.revocaLAutorizzazione();
          stato.indietro();
        },
        onNonOra: stato.indietro,
      ),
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
    // La frase della variante la sceglie il prototipo: il componente non decide fra A e B (A38).
    builder: (foglio) => BaConfermaRevoca.foglio(
      titoloFoglio: T.revocaTitolo,
      paragrafi: const [T.revocaP1],
      fraseDaDentro: stato.revocaDaDentroRestaInAscolto ? T.revocaDentroA : T.revocaDentroB,
      paragrafiMinori: const [T.revocaP2],
      revocaTesto: T.revocaAzione,
      nonOraTesto: T.nonOra,
      onRevoca: () => Navigator.of(foglio).pop(true),
      onNonOra: () => Navigator.of(foglio).pop(false),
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
