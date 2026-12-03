// I fogli della coda (task 024b, prototipo 015): «Mettiti in coda» (K2, con e senza
// «Aspetta con altri» K2 ter), «Aspetta con altri» (W1), «Le tue code» (K1), «La coda è
// piena adesso» (S1) e «Vuoi passare di qua?» (K6). Sono i fogli del design system con il
// loro stato finto: gli interruttori cambiano davvero, ma nessuna posizione, nessun
// conteggio e **nessun conto alla rovescia** (il tempo è la frase «pochi secondi»).
//
// 039 (D-060): «Mettiti in attesa» (A2, DEN vuoto), «Le tue code e attese» (K1), «Hai molte code aperte» (K1 ter,
// il tetto, senza numero) e «Il tuo turno … è scaduto» (T1). Nessun `Timer`: la scadenza la scatta il pannello.
//
// «Aspetta con altri» c'è solo per chi ha la capacità (un interruttore del pannello): chi
// non ce l'ha non vede né l'etichetta né una traccia della riga (022).
import 'package:flutter/widgets.dart';

import '../design_system/foglio.dart';
import '../design_system/foglio_passi.dart';
import '../design_system/fogli_coda.dart';
import '../design_system/interruttore_riga.dart';
import '../design_system/riga_coda.dart';
import 'stato.dart';
import 'testi.dart';
import 'util.dart';

/// «Mettiti in coda» (K2). Con «Aspetta con altri» acceso, «Mettiti in coda» porta a W1.
Future<void> apriMettitiInCoda(BuildContext context) async {
  final stato = ProtoScope.leggi(context);
  final d = stato.denCorrente;
  if (d == null) return;
  if (stato.tettoRaggiunto) {
    await apriTetto(context);
    return;
  }
  if (d.codaPiena) {
    await apriCodaPiena(context);
    return;
  }
  final vai = await showBaFoglio<bool>(
    context,
    etichettaVelo: T.chiudi,
    builder: (_) => const _MettitiInCoda(),
  );
  if (vai != true || !context.mounted) return;
  if (stato.capacitaAspettare && stato.aspettaConAltri) {
    await apriAspetta(context);
  } else {
    stato.mettitiInCoda();
  }
}

class _MettitiInCoda extends StatelessWidget {
  const _MettitiInCoda();

  @override
  Widget build(BuildContext context) {
    final stato = ProtoScope.of(context);
    return BaFoglioMettitiInCoda(
      titolo: T.mettitiInCoda,
      frase: T.mettitiFrase,
      ingressoAutomatico: BaInterruttoreRiga(
        titolo: T.ingressoTitolo,
        descrizione: stato.ingressoAutomatico ? T.ingressoAcceso : T.ingressoSpento,
        acceso: stato.ingressoAutomatico,
        parolaAcceso: T.acceso,
        parolaSpento: T.spento,
        onCambia: stato.impostaIngressoAutomatico,
      ),
      // Solo per chi ha la capacità: senza, la riga non esiste.
      aspettaConAltri: stato.capacitaAspettare
          ? BaInterruttoreRiga(
              titolo: T.aspettaTitolo,
              descrizione: T.aspettaDescrizione,
              acceso: stato.aspettaConAltri,
              parolaAcceso: T.acceso,
              parolaSpento: T.spento,
              onCambia: stato.impostaAspettaConAltri,
            )
          : null,
      rigaSale: T.saliraiMicSpento,
      mettitiInCoda: azioneFoglio(T.mettitiInCoda, () => Navigator.of(context).pop(true)),
      nonOra: azioneFoglio(T.nonOra, () => Navigator.of(context).pop(false)),
    );
  }
}

/// «Aspetta con altri» (W1): «Entra nel gruppo» mette in coda, nel gruppo d'attesa.
Future<void> apriAspetta(BuildContext context) async {
  final stato = ProtoScope.leggi(context);
  final entra = await showBaFoglio<bool>(
    context,
    etichettaVelo: T.chiudi,
    builder: (foglio) => BaFoglioAspettaConAltri(
      titolo: T.aspettaTitolo,
      paragrafi: const [BaParagrafoPasso(T.aspettaP1), BaParagrafoPasso(T.aspettaP2, evidenza: true)],
      entra: azioneFoglio(T.entraNelGruppo, () => Navigator.of(foglio).pop(true)),
      nonOra: azioneFoglio(T.nonOra, () => Navigator.of(foglio).pop(false)),
    ),
  );
  if (entra == true) stato.mettitiInCoda(ingruppo: true);
}

/// «Le tue code e attese» (K1, 039): una riga per coda («In coda») e una per attesa («In attesa»), con la loro uscita.
Future<void> apriLeTueCode(BuildContext context) => showBaFoglio<void>(
      context,
      etichettaVelo: T.chiudi,
      builder: (_) => const _LeTueCode(),
    );

class _LeTueCode extends StatelessWidget {
  const _LeTueCode();

  @override
  Widget build(BuildContext context) {
    final stato = ProtoScope.of(context);
    BaRigaCoda riga(String id, {required bool attesa}) {
      final nome = stato.denPerId(id)!.nome;
      final uscita = attesa ? T.esciDallAttesa : T.esciDallaCoda;
      return BaRigaCoda(
        nome: nome,
        stato: attesa ? T.codeRigaAttesa : T.codeStato,
        uscitaTesto: uscita,
        uscitaSemanticsLabel: '$uscita, $nome',
        onEsci: () => attesa ? stato.esciDallAttesa(id) : stato.esciDallaCoda(id),
      );
    }

    return BaFoglioLeTueCode(
      titolo: T.codeTitolo,
      frase: stato.codeAperte == 0 ? T.codeVuotaFrase : T.codeFrase,
      code: [
        for (final id in stato.code)
          if (stato.denPerId(id) != null) riga(id, attesa: false),
        for (final id in stato.attese)
          if (stato.denPerId(id) != null) riga(id, attesa: true),
      ],
      chiudi: azioneFoglio(T.chiudi, () => Navigator.of(context).pop()),
    );
  }
}

/// «Mettiti in attesa» (A2): un DEN vuoto. Oltre il tetto apre «Hai molte code aperte». Nessun ingresso automatico.
Future<void> apriMettitiInAttesa(BuildContext context) async {
  final stato = ProtoScope.leggi(context);
  if (stato.denCorrente == null) return;
  if (stato.tettoRaggiunto) {
    await apriTetto(context);
    return;
  }
  final vai = await showBaFoglio<bool>(
    context,
    etichettaVelo: T.chiudi,
    builder: (foglio) => BaFoglioMettitiInAttesa(
      titolo: T.mettitiInAttesa,
      frase: T.attesaFrase,
      nelFrattempo: T.attesaNelFrattempo,
      mettitiInAttesa: azioneFoglio(T.mettitiInAttesa, () => Navigator.of(foglio).pop(true)),
      nonOra: azioneFoglio(T.nonOra, () => Navigator.of(foglio).pop(false)),
    ),
  );
  if (vai == true) stato.mettitiInAttesa();
}

/// «Hai molte code aperte» (K1 ter): il tetto. **Il numero non c'è**; l'azione porta a «Le tue code e attese».
Future<void> apriTetto(BuildContext context) async {
  final vaiAlleCode = await showBaFoglio<bool>(
    context,
    etichettaVelo: T.chiudi,
    builder: (foglio) => BaFoglioTettoCode(
      titolo: T.tettoTitolo,
      frase: T.tettoFrase,
      leTueCode: azioneFoglio(T.codeTitolo, () => Navigator.of(foglio).pop(true)),
      chiudi: azioneFoglio(T.chiudi, () => Navigator.of(foglio).pop(false)),
    ),
  );
  if (vaiAlleCode == true && context.mounted) await apriLeTueCode(context);
}

/// «Il tuo turno in {DEN} è scaduto» (T1): un fatto fermo, senza colpa e senza conto alla rovescia.
Future<void> apriTurnoScaduto(BuildContext context, String id) async {
  final stato = ProtoScope.leggi(context);
  final den = stato.denPerId(id);
  if (den == null) return;
  final di = await showBaFoglio<bool>(
    context,
    etichettaVelo: T.chiudi,
    builder: (foglio) => BaFoglioTurnoScaduto(
      titolo: T.turnoScadutoTitolo(den.nome),
      frase: T.turnoScadutoFrase,
      mettitiDiNuovo: azioneFoglio(T.mettitiInCodaDiNuovo, () => Navigator.of(foglio).pop(true)),
      chiudi: azioneFoglio(T.chiudi, () => Navigator.of(foglio).pop(false)),
    ),
  );
  stato.turnoScadutoVisto();
  if (di == true) stato.mettitiInCodaDi(id);
}

/// I due tasti del pannello che scattano la scadenza («il posto scade», «l'avviso si chiude»): il turno scade, si
/// esce dalla coda e il foglio T1 lo dice. Senza `Timer`: lo scatta chi prova.
void scattaScadenza(StatoProto stato, {required bool avvisoChiuso}) {
  if (avvisoChiuso) {
    stato.chiudiAvviso();
  } else {
    stato.postoScade();
  }
  final id = stato.turnoScadutoDen;
  final contesto = stato.chiaveNavigatore.currentContext;
  if (id != null && contesto != null) apriTurnoScaduto(contesto, id);
}

/// «La coda è piena adesso» (S1): si resta nel pubblico e si ascolta.
Future<void> apriCodaPiena(BuildContext context) => showBaFoglio<void>(
      context,
      etichettaVelo: T.chiudi,
      builder: (foglio) => BaFoglioCodaPiena(
        titolo: T.codaPienaTitolo,
        frase: T.codaPienaFrase,
        haCapito: azioneFoglio(T.hoCapito, () => Navigator.of(foglio).pop()),
      ),
    );

/// «Vuoi passare di qua?» (K6): si partecipa a un solo DEN alla volta (D-042). [titolo] e
/// [primo] dicono perché (un posto che si libera, un richiamo); «Passa» porta nel DEN.
/// «Hai pochi secondi per decidere.» vale **solo** per il posto liberato in coda (finestra di 30 secondi, D-042): un invito non ha
/// nessuna finestra di secondi (scade dopo 7 giorni, il numero non si mostra), quindi passa [conFinestra] falso.
Future<void> apriPassaDiQua(BuildContext context,
    {required Den verso, required String titolo, required String primo, String? invitoDa, bool conFinestra = true}) async {
  final stato = ProtoScope.leggi(context);
  final passa = await showBaFoglio<bool>(
    context,
    etichettaVelo: T.chiudi,
    builder: (foglio) => BaFoglioPassaDiQua(
      titolo: titolo,
      paragrafi: [BaParagrafoPasso(primo), if (conFinestra) const BaParagrafoPasso(T.passaP2, evidenza: true)],
      passa: azioneFoglio(T.passa, () => Navigator.of(foglio).pop(true)),
      restaQui: azioneFoglio(T.restaQui, () => Navigator.of(foglio).pop(false)),
    ),
  );
  if (passa != true) return;
  // Un invito accettato: si entra fra il pubblico e la stanza lo dice.
  if (invitoDa != null) {
    stato.entraPerInvito(verso, invitoDa);
  } else {
    stato.passaA(verso);
  }
}
