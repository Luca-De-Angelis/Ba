// BaMovimentoSipario: le durate e le curve della tabella di movimento del 050 (Sipario, §9).
//
// **Le durate e le curve qui sotto sono PROVVISORIE, fuori da tokens.dart** (pillola della barra, arrivo
// dell'avviso, punto «in corso»); le durate **non sono provate su dispositivo** (`docs/handoff/aperte.md`).
// Per le altre il 051 (Design) usa solo token che esistono già, in `BaMovimentoTokens`: salire sul palco =
// `assestamento` (320 ms) e barra delle azioni = `scheda` (180); microfono = `glifo` (140); filtro =
// `ricompattamento` (200); lo scorrimento non ha una durata nostra.
//
// Con «riduci movimento» (`BaMovimentoTokens.statico`) **tutte le durate sono zero** (051c, D-066): nessuna
// dissolvenza di ripiego; restano la spunta, la parola e l'anello. Solo widgets.dart.
import 'package:flutter/widgets.dart';

import 'tokens.dart';

class BaMovimentoSipario {
  BaMovimentoSipario._();

  static const Duration arrivoAvviso = Duration(milliseconds: 320);
  static const Duration pillolaBarra = Duration(milliseconds: 240);
  /// Il punto «in corso» pulsa piano (1,8 s) e si ferma con «riduci animazioni».
  static const Duration puntoInCorso = Duration(milliseconds: 1800);

  static const Cubic curvaSalita = Cubic(0.2, 0.8, 0.2, 1);
  static const Cubic curvaAvviso = Cubic(0.2, 0.9, 0.3, 1);
  static const Cubic curvaStandard = Cubic(0.4, 0, 0.2, 1);

  /// La durata da usare: zero con «riduci movimento».
  static Duration durata(BuildContext c, Duration d) => BaMovimentoTokens.durata(c, d);
}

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
      duration: BaMovimentoSipario.durata(context, BaMovimentoSipario.arrivoAvviso),
      curve: ridotto ? Curves.linear : BaMovimentoSipario.curvaAvviso,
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
