// BaMovimentoSipario: le durate e le curve della tabella di movimento del 050 (Sipario, §9).
//
// **PROVVISORIE, fuori da tokens.dart.** L'eccezione di Luca sui token (task 050c) copre solo la proposta
// del 050, che non include il movimento; qui i valori stanno in un posto solo, con il loro nome, e
// vanno portati in `BaMovimentoTokens` quando Design li conferma: le durate **non sono provate su
// dispositivo** (aperta in `docs/handoff/aperte.md`).
//
// Con «riduci movimento» (`BaMovimentoTokens.statico`) **tutte le durate sono zero** (051c, D-066): nessuna
// dissolvenza di ripiego; restano la spunta, la parola e l'anello. Solo widgets.dart.
import 'package:flutter/widgets.dart';

import 'tokens.dart';

class BaMovimentoSipario {
  BaMovimentoSipario._();

  static const Duration salireSulPalco = Duration(milliseconds: 420);
  static const Duration arrivoAvviso = Duration(milliseconds: 320);
  static const Duration cambioMicrofono = Duration(milliseconds: 260);
  static const Duration scorrimentoRiga = Duration(milliseconds: 280);
  static const Duration cambioFiltro = Duration(milliseconds: 200);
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
