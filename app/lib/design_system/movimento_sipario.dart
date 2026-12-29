// Il movimento di Sipario (050, §9) sta nei token (056c, A153): durate e curve di pillola della barra, arrivo
// dell'avviso e punto «in corso» sono in `BaMovimentoTokens` (`pillolaBarra`, `arrivoAvviso`, `puntoInCorso` e le curve
// `curvaPillolaBarra`, `curvaArrivoAvviso`); `BaMovimentoSipario` non c'è più. Le durate **non sono provate su dispositivo**
// (`docs/handoff/aperte.md`).
//
// Con «riduci movimento» (`BaMovimentoTokens.statico`) **tutte le durate sono zero** (051c, D-066): nessuna
// dissolvenza di ripiego; restano la spunta, la parola e l'anello. Solo widgets.dart.
import 'package:flutter/widgets.dart';

import 'tokens.dart';

/// BaArrivoAvviso: l'arrivo di un avviso (050, §9): 320 ms · curva dell'avviso; sale di poco e prende corpo.
/// Con «riduci movimento» compare subito, senza spostamento e senza dissolvenza (durata 0, D-066). Non usa `Timer`.
class BaArrivoAvviso extends StatelessWidget {
  const BaArrivoAvviso({super.key, required this.child});

  final Widget child;

  /// Di quanto sale l'avviso arrivando: un passo `xl` (20 dp).
  static const double _scarto = BaSpazioTokens.xl;

  @override
  Widget build(BuildContext context) {
    final ridotto = BaMovimentoTokens.statico(context);
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: 1),
      duration: BaMovimentoTokens.durata(context, BaMovimentoTokens.arrivoAvviso),
      curve: ridotto ? Curves.linear : BaMovimentoTokens.curvaArrivoAvviso,
      builder: (context, t, figlio) => Opacity(
        // Lo screen reader lo trova subito, anche a opacità zero: è un avviso (regione viva).
        alwaysIncludeSemantics: true,
        opacity: ridotto ? 1.0 : t.clamp(0.0, 1.0),
        child: Transform.translate(offset: ridotto ? Offset.zero : Offset(0, -_scarto * (1 - t)), child: figlio),
      ),
      child: child,
    );
  }
}
