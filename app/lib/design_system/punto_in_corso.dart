// BaPuntoInCorso: il marcatore «in corso» di Sipario (050): la parola e il punto che pulsa piano (1,8 s), fermo e
// pieno con «riduci animazioni». Sta sulle schede della home e sopra il titolo della stanza; lo stato non sta
// nel solo colore: ci sono la parola e il punto. Solo widgets.dart.
import 'package:flutter/widgets.dart';

import 'marcatore.dart';
import 'movimento_sipario.dart';
import 'tokens.dart';

/// «in corso»: la parola e il punto che pulsa piano (1,8 s). Con «riduci animazioni» il punto sta fermo.
class BaPuntoInCorso extends StatefulWidget {
  const BaPuntoInCorso({super.key, required this.testo});
  final String testo;

  @override
  State<BaPuntoInCorso> createState() => _BaPuntoInCorsoState();
}

class _BaPuntoInCorsoState extends State<BaPuntoInCorso> with SingleTickerProviderStateMixin {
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
