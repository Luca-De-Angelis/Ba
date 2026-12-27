// BaBarraNavigazione: la barra in basso della home, di sole icone (050, §6; decisione di Luca). Cinque voci:
// Home, Cerca, «Crea un DEN» al centro (il bottone giallo, l'unica chiara), Persone, Io. Il nome di ogni voce è
// **solo per lo screen reader**: la barra non scrive parole. La voce attiva ha una pillola 64 × 44 centrata
// sull'icona, con il bordo e l'icona più marcati; la pillola compare in 240 ms, subito con «riduci animazioni».
//
// Una voce con `onTap` nullo **non è disponibile** (oggi «Cerca»: non ha una pagina decisa): l'icona c'è, ma è
// nel colore dell'inattivo, non prende il tocco né il focus, e il suo nome per lo screen reader lo dice
// («Cerca, non ancora disponibile»: il testo lo dà chi chiama). Non sembra rotta: sta al suo posto, ferma.
//
// Misure dai token già esistenti: il bottone centrale sp14 (56, `BaControlloTokens.primario`), la pillola 64 × 44
// (4 × sp4 per 44 = `areaMinima`), bersagli ≥ 48 (`BaControlloTokens.coppia`). Solo widgets.dart.
import 'package:flutter/widgets.dart';

import 'icone.dart';
import 'movimento_sipario.dart';
import 'tokens.dart';
import 'touchable.dart';

/// Una voce della barra.
@immutable
class BaVoceNavigazione {
  const BaVoceNavigazione({required this.icona, required this.nome, this.onTap, this.centrale = false});

  final BaTipoIcona icona;

  /// Il nome per lo screen reader (e il suggerimento al passaggio sul web). Mai mostrato come testo.
  final String nome;

  /// Nullo = voce non disponibile.
  final VoidCallback? onTap;

  /// Il bottone giallo di «Crea un DEN»: una sola per barra, la chiara della schermata.
  final bool centrale;
}

class BaBarraNavigazione extends StatelessWidget {
  const BaBarraNavigazione({super.key, required this.voci, required this.attiva, this.nomeBarra = 'Principale'})
      : assert(attiva >= 0);

  final List<BaVoceNavigazione> voci;

  /// L'indice della voce attiva; -1 se nessuna.
  final int attiva;

  /// Il nome della barra per lo screen reader (`nav` «Principale»).
  final String nomeBarra;

  static const double _pillolaLarghezza = BaSpazioTokens.l * 4; // 64
  static const double _iconaLato = BaSpazioTokens.xxl; // 24

  @override
  Widget build(BuildContext context) {
    assert(voci.where((v) => v.centrale).length <= 1, 'una sola chiara per schermata');
    return Semantics(
      container: true,
      explicitChildNodes: true,
      label: nomeBarra,
      child: Container(
        decoration: const BoxDecoration(
          color: BaColorTokens.superficieFoglio,
          border: Border(top: BorderSide(color: BaColorTokens.filettoBase)),
        ),
        padding: const EdgeInsets.symmetric(vertical: BaSpazioTokens.s),
        child: Row(
          children: [
            for (var i = 0; i < voci.length; i++) Expanded(child: _Voce(voce: voci[i], attiva: i == attiva)),
          ],
        ),
      ),
    );
  }
}

class _Voce extends StatelessWidget {
  const _Voce({required this.voce, required this.attiva});
  final BaVoceNavigazione voce;
  final bool attiva;

  @override
  Widget build(BuildContext context) {
    final disponibile = voce.onTap != null;
    return Semantics(
      selected: attiva,
      child: Center(
        child: BaTouchable(
          semanticsLabel: voce.nome,
          onTap: voce.onTap,
          estensione: BaTouchable.estesa,
          builder: (context, stato) => voce.centrale ? _centro() : _icona(context, disponibile),
        ),
      ),
    );
  }

  Widget _centro() {
    return Container(
      width: BaControlloTokens.primario,
      height: BaControlloTokens.primario,
      alignment: Alignment.center,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: BaColorTokens.azioneChiaraPiena),
        boxShadow: [
          BoxShadow(
            color: BaColorTokens.azioneChiaraOmbra,
            blurRadius: BaColorTokens.azioneChiaraOmbraSfocatura,
            offset: Offset(0, BaColorTokens.azioneChiaraOmbraSpostamento),
          ),
        ],
      ),
      child: const BaIcona(tipo: BaTipoIcona.piu, lato: BaSpazioTokens.xxl, colore: BaColorTokens.testoSuChiara),
    );
  }

  Widget _icona(BuildContext context, bool disponibile) {
    final colore = !disponibile
        ? BaColorTokens.testoInattivo
        : attiva
            ? BaColorTokens.testoPrimo
            : BaColorTokens.testoSecondo;
    return AnimatedContainer(
      duration: BaMovimentoSipario.durata(context, BaMovimentoSipario.pillolaBarra),
      curve: BaMovimentoSipario.curvaSalita,
      width: BaBarraNavigazione._pillolaLarghezza,
      height: BaControlloTokens.areaMinima,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(BaRaggioTokens.pillola),
        border: Border.all(color: attiva ? BaColorTokens.azioneAttivaBordo : const Color(0x00000000)),
        gradient: attiva
            ? const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: BaColorTokens.azioneAttivaFondo)
            : null,
      ),
      child: BaIcona(tipo: voce.icona, lato: BaBarraNavigazione._iconaLato, colore: colore),
    );
  }
}
