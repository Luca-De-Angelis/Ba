// BaSchedaDen: la scheda di un DEN della home di Sipario (050, 031 H1): «In primo piano» (grande), le righe che
// scorrono di lato (Temi, Vicino a te, Di chi segui) e «Aperti ora». Una scheda ha:
//   • il **lavaggio** della tinta del DEN (`BaLavaggioTokens`: .06–.34 secondo quanti sono sul palco), steso sulla
//     superficie; il colore non porta mai da solo un'informazione;
//   • il marcatore «in corso» (parola e punto che pulsa piano: fermo con «riduci animazioni»), se qualcuno parla;
//   • il titolo in Bricolage (24 nelle schede, 34 nella scheda grande);
//   • il campione delle presenze e le **informazioni, ognuna con la sua icona e la sua parola** («Aperto»,
//     «Vicino», «3 sul palco»): l'icona da sola non dice niente, e il nome per lo screen reader contiene la
//     parola visibile («Aperto: entra chiunque»). Se non entrano in una riga vanno a capo.
//
// Importa solo widgets.dart. Non sostituisce BaRigaDen (la riga delle altre pagine).
import 'package:flutter/widgets.dart';

import 'icone.dart';
import 'marcatore.dart';
import 'movimento_sipario.dart';
import 'sagoma.dart';
import 'tokens.dart';
import 'touchable.dart';

/// Un'informazione della scheda: l'icona e la sua parola.
@immutable
class BaInfoScheda {
  const BaInfoScheda({required this.icona, required this.parola});
  final BaTipoIcona icona;
  final String parola;
}

class BaSchedaDen extends StatelessWidget {
  const BaSchedaDen({
    super.key,
    required this.nome,
    required this.semanticsLabel,
    required this.tinta,
    required this.sagome,
    required this.tinte,
    this.informazioni = const [],
    this.inCorso,
    this.frase,
    this.motivo,
    this.grande = false,
    this.larghezza,
    this.intensita = 0,
    this.onTap,
  });

  final String nome;
  final String semanticsLabel;

  /// L'indice della tinta del lavaggio (la prima del palco, di norma).
  final int tinta;

  /// Le sagome e le tinte delle presenze mostrate nel campione (vuote = nessun campione).
  final List<int> sagome;
  final List<int> tinte;
  final List<BaInfoScheda> informazioni;

  /// La parola del marcatore «in corso», o nulla se nessuno parla.
  final String? inCorso;
  final String? frase;
  final String? motivo;

  /// La scheda grande di «In primo piano»: titolo a 34.
  final bool grande;

  /// Una larghezza fissa (le righe di lato); nulla = piena.
  final double? larghezza;

  /// Da 0 a 1: quanto è forte il lavaggio (chi è sul palco, in proporzione).
  final double intensita;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final titolo = grande ? BaTestoTokens.titoloHero : BaTestoTokens.titoloScheda;
    final lavaggio = BaLavaggioTokens.colore(BaTintaTokens.mazzo[tinta % BaTintaTokens.mazzo.length], intensita);
    return SizedBox(
      width: larghezza,
      child: BaTouchable(
        semanticsLabel: semanticsLabel,
        onTap: onTap,
        raggio: BaRaggioTokens.riquadro,
        builder: (context, stato) => Container(
          width: double.infinity,
          padding: const EdgeInsets.all(BaSpazioTokens.l),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(BaRaggioTokens.riquadro),
            border: Border.all(color: BaColorTokens.filettoBase),
            color: BaColorTokens.superficieFoglio,
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [lavaggio, BaColorTokens.superficieFoglio],
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              if (inCorso != null) ...[
                _InCorso(testo: inCorso!),
                const SizedBox(height: BaSpazioTokens.s),
              ],
              Text(
                nome,
                textScaler: TextScaler.linear(BaScalaTokens.titolo(context)),
                style: titolo.copyWith(color: BaColorTokens.testoPrimo),
              ),
              if (sagome.isNotEmpty) ...[
                const SizedBox(height: BaSpazioTokens.m),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    for (var i = 0; i < sagome.length; i++) ...[
                      if (i > 0) const SizedBox(width: BaSpazioTokens.xxs),
                      BaSagoma(tinta: tinte[i % tinte.length], sagoma: sagome[i], lato: BaPresenzaTokens.pubblico),
                    ],
                  ],
                ),
              ],
              if (informazioni.isNotEmpty) ...[
                const SizedBox(height: BaSpazioTokens.m),
                Wrap(
                  spacing: BaSpazioTokens.l,
                  runSpacing: BaSpazioTokens.s,
                  children: [for (final i in informazioni) _Info(info: i)],
                ),
              ],
              if (frase != null) ...[
                const SizedBox(height: BaSpazioTokens.s),
                Text(frase!, style: BaTestoTokens.minore.copyWith(color: BaColorTokens.testoSecondo)),
              ],
              if (motivo != null) ...[
                const SizedBox(height: BaSpazioTokens.s),
                Text(motivo!, style: BaTestoTokens.minore.copyWith(color: BaColorTokens.testoSecondo)),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _Info extends StatelessWidget {
  const _Info({required this.info});
  final BaInfoScheda info;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        BaIcona(tipo: info.icona, lato: BaSpazioTokens.xl, colore: BaColorTokens.testoSecondo),
        const SizedBox(width: BaSpazioTokens.xs),
        Flexible(child: Text(info.parola, style: BaTestoTokens.minore.copyWith(color: BaColorTokens.testoSecondo))),
      ],
    );
  }
}

/// «in corso»: la parola e il punto che pulsa piano (1,8 s). Con «riduci animazioni» il punto sta fermo.
class _InCorso extends StatefulWidget {
  const _InCorso({required this.testo});
  final String testo;

  @override
  State<_InCorso> createState() => _InCorsoState();
}

class _InCorsoState extends State<_InCorso> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: BaMovimentoSipario.puntoInCorso);

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (BaMovimentoTokens.statico(context)) {
      _c.stop();
      _c.value = 1;
    } else if (!_c.isAnimating) {
      _c.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        FadeTransition(
          opacity: Tween<double>(begin: BaPresenzaTokens.scheletroOpacitaMin, end: 1).animate(_c),
          child: const DecoratedBox(
            decoration: BoxDecoration(shape: BoxShape.circle, color: BaColorTokens.azioneChiara),
            child: SizedBox(width: BaSpazioTokens.s, height: BaSpazioTokens.s),
          ),
        ),
        const SizedBox(width: BaSpazioTokens.s),
        BaMarcatore(testo: widget.testo, colore: BaColorTokens.azioneChiara),
      ],
    );
  }
}
