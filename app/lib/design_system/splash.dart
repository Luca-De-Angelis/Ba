// BaSplash: la splash all'avvio (task 052c, 052 di Design, passo A0 di 013), direzione A «Onda con pulsazione».
// Il logo C22 sul fondo dell'app: i 28 raggi si accendono uno dopo l'altro dall'alto in senso orario, il logo pulsa
// due volte, il segno «ba» compare, e sotto una barra sottile avanza. Poi la splash svanisce e sale la schermata che
// segue (il login).
//
// **Un solo controllo di animazione da 1180 ms pilota tutto** (un intervallo per raggio, due tratti per la pulsazione,
// la barra); l'uscita (180 e 320 ms) è implicita. Nessun `Timer`.
//
// **I valori sono token dal 056c** (`BaSplashTokens`, A164): picco 106%, durate 1500 / 3000 / 600 ms, logo 128 dp (tablet
// 168), barra 160 × 4 dp (tablet 200 × 4), la curva simulata a quattro tratti e i tempi dell'onda. Restano da provare su
// dispositivo. Questo file ha solo le funzioni (`BaSplashMovimento`), senza numeri propri. Fondo, colori, curve e le
// durate di 180 e 320 ms sono token che esistono già.
//   • Durata: circa 1500 ms (1180 di avanzamento, l'ultimo punto di `BaSplashTokens.barraCurvaProva`, e 320 di uscita).
//     **Minimo 600 ms** (per evitare il lampo) e **massimo 3000 ms** (oltre si passa comunque) sono la regola dell'app
//     vera, che segue l'avanzamento reale e oggi non c'è: qui la barra è simulata e dura sempre 1180 ms, dentro i due
//     limiti.
//   • **Quando compare:** solo all'avvio dall'icona, mai da un avviso o da un invito: lo decide chi la costruisce.
//
// **«Riduci movimento»** (D-066): logo fermo con i raggi accesi, nessuna onda e nessuna pulsazione; la barra avanza a
// quattro scatti sullo stesso orologio; l'uscita è immediata.
//
// **Screen reader:** un solo elemento, nome «BA», valore «Sto aprendo BA» che diventa «A
// metà» (da 50%) e «Quasi pronto» (da 90%), annunciati in modo cortese (`liveRegion`) **solo a quei due passaggi**, non a
// ogni fotogramma; raggi e barra sono decorativi; nessuna percentuale. **Senza il ruolo «barra di avanzamento»:** il framework (`SemanticsRole.progressBar`) pretende un valore numerico o una percentuale, che Design esclude (`aperte.md`); il nome e il valore bastano a dire che cosa sta succedendo. Le frasi sono parametri: le dà chi la usa.
// Quando la splash esce, la schermata che segue nasce allora, e con lei il suo focus.
//
// Importa solo widgets.dart.
import 'package:flutter/widgets.dart';

import 'logo.dart';
import 'tokens.dart';

/// Il movimento della splash (052, 056c): le funzioni che trasformano l'orologio (0–1) in raggio acceso, scala del logo,
/// «ba» e avanzamento della barra. **Nessun numero proprio**: tutti i valori sono in `BaSplashTokens` (056c, A164), e la
/// durata dell'avanzamento è l'ultimo punto di `BaSplashTokens.barraCurvaProva` (1180 ms), una sola fonte.
class BaSplashMovimento {
  BaSplashMovimento._();

  static final List<Offset> _curva = BaSplashTokens.barraCurvaProva;

  /// L'ultimo punto della curva simulata: dura quanto l'avanzamento (l'ultimo raggio finisce con la barra).
  static final double _totaleMs = _curva.last.dx;

  /// La durata dell'avanzamento simulato.
  static final Duration avanzamento = Duration(milliseconds: _totaleMs.round());

  static final double _inizioMs = BaSplashTokens.raggioPrimo.inMicroseconds / 1000;
  static final double _durataRaggioMs = BaSplashTokens.raggioDurata.inMicroseconds / 1000;
  static final double _passoMs = BaSplashTokens.raggioPasso.inMicroseconds / 1000;
  static final double _lettereMs = BaSplashTokens.baComparsa.inMicroseconds / 1000;

  /// L'accensione del raggio [k] (da 0 a 1) all'istante [t] (0–1 dell'orologio), con la curva di assestamento.
  static double raggio(double t, int k) {
    final p = ((t * _totaleMs - (_inizioMs + k * _passoMs)) / _durataRaggioMs).clamp(0.0, 1.0);
    return BaMovimentoTokens.curvaAssestamento.transform(p);
  }

  /// La scala del logo: 1 → picco → 1, due volte, con la curva di assestamento in salita e in discesa.
  static double scala(double t) {
    final u = (t * BaSplashTokens.pulsazioneCicli) % 1.0;
    final su = BaMovimentoTokens.curvaAssestamento.transform(u < 0.5 ? u * 2 : 1 - (u - 0.5) * 2);
    return 1 + (BaSplashTokens.pulsazionePicco - 1) * su;
  }

  /// L'opacità del segno «ba».
  static double lettere(double t) => (t * _totaleMs / _lettereMs).clamp(0.0, 1.0);

  /// L'avanzamento simulato della barra all'istante [t]: lineare dentro ogni tratto, mai fermo.
  static double quota(double t) {
    final ms = t * _totaleMs;
    for (var i = 1; i < _curva.length; i++) {
      final fine = _curva[i];
      if (ms <= fine.dx) {
        final inizio = _curva[i - 1];
        return inizio.dy + (fine.dy - inizio.dy) * ((ms - inizio.dx) / (fine.dx - inizio.dx));
      }
    }
    return 1;
  }

  /// Con «riduci movimento»: quattro scatti (25, 50, 75, 100%) sullo stesso orologio.
  static double quotaAScatti(double t) => ((t * 4).floor() + 1).clamp(1, 4) / 4;
}

class BaSplash extends StatefulWidget {
  const BaSplash({
    super.key,
    required this.nome,
    required this.valoreAvvio,
    required this.valoreMeta,
    required this.valorePronto,
    required this.dopo,
  });

  /// Il nome per lo screen reader («BA») e le tre frasi del valore, nell'ordine in cui compaiono.
  final String nome;
  final String valoreAvvio;
  final String valoreMeta;
  final String valorePronto;

  /// La schermata che segue (il login): nasce quando la splash comincia a uscire.
  final WidgetBuilder dopo;

  @override
  State<BaSplash> createState() => _BaSplashState();
}

class _BaSplashState extends State<BaSplash> with SingleTickerProviderStateMixin {
  late final AnimationController _orologio = AnimationController(vsync: this, duration: BaSplashMovimento.avanzamento);
  late final BaAnimazioneLogo _animazione = BaAnimazioneLogo(
    orologio: _orologio,
    raggio: BaSplashMovimento.raggio,
    scala: BaSplashMovimento.scala,
    lettere: BaSplashMovimento.lettere,
  );

  /// 0 all'avvio, 1 da metà, 2 quasi pronto: le frasi cambiano solo qui, **due volte**, non a ogni fotogramma.
  int _fase = 0;
  bool _uscita = false;

  @override
  void initState() {
    super.initState();
    _orologio
      ..addListener(_aggiornaFase)
      ..addStatusListener((s) {
        if (s == AnimationStatus.completed && mounted) setState(() => _uscita = true);
      })
      ..forward();
  }

  void _aggiornaFase() {
    // Con «riduci movimento» la quota è a scatti: la fase segue quella che si vede.
    final q = _quotaVisibile();
    final fase = q >= BaSplashTokens.letturaQuasiPronto ? 2 : (q >= BaSplashTokens.letturaAMeta ? 1 : 0);
    if (fase != _fase) setState(() => _fase = fase);
  }

  bool _ridotto = false;

  double _quotaVisibile() => _ridotto ? BaSplashMovimento.quotaAScatti(_orologio.value) : BaSplashMovimento.quota(_orologio.value);

  @override
  void dispose() {
    _orologio.dispose();
    super.dispose();
  }

  String get _valore => switch (_fase) {
        0 => widget.valoreAvvio,
        1 => widget.valoreMeta,
        _ => widget.valorePronto,
      };

  @override
  Widget build(BuildContext context) {
    _ridotto = BaMovimentoTokens.statico(context);
    final tablet = BaLayoutTokens.tabletDi(context);
    final lato = tablet ? BaSplashTokens.logoLatoTablet : BaSplashTokens.logoLato;
    final lunga = tablet ? BaSplashTokens.barraLarghezzaTablet : BaSplashTokens.barraLarghezza;
    final sfuma = BaMovimentoTokens.durata(context, BaMovimentoTokens.scheda);
    final sale = BaMovimentoTokens.durata(context, BaMovimentoTokens.assestamento);

    final splash = ColoredBox(
      color: BaColorTokens.fondoApp,
      child: Center(
        child: ExcludeSemantics(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              BaLogo(lato: lato, semanticsLabel: widget.nome, animazione: _ridotto ? null : _animazione),
              const SizedBox(height: BaSpazioTokens.xxl),
              _Barra(orologio: _orologio, lunghezza: lunga, ridotto: _ridotto),
            ],
          ),
        ),
      ),
    );

    return Stack(
      fit: StackFit.expand,
      children: [
        if (_uscita)
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: 1),
            duration: sale,
            curve: BaMovimentoTokens.curvaAssestamento,
            builder: (context, v, figlio) => Opacity(
              opacity: v.clamp(0.0, 1.0),
              child: Transform.translate(offset: Offset(0, (1 - v) * BaSpazioTokens.s), child: figlio),
            ),
            child: Builder(builder: widget.dopo),
          ),
        // La splash resta sotto finché non è svanita: poi non si tocca e non si legge.
        IgnorePointer(
          ignoring: _uscita,
          child: ExcludeSemantics(
            excluding: _uscita,
            child: Semantics(
              container: true,
              label: widget.nome,
              value: _valore,
              liveRegion: true,
              child: AnimatedOpacity(
                opacity: _uscita ? 0 : 1,
                duration: sfuma,
                curve: BaMovimentoTokens.curvaScheda,
                child: splash,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// La barra decorativa: traccia e riempimento, 4 dp di altezza.
class _Barra extends StatelessWidget {
  const _Barra({required this.orologio, required this.lunghezza, required this.ridotto});

  final Animation<double> orologio;
  final double lunghezza;
  final bool ridotto;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: lunghezza,
      height: BaSpazioTokens.xxs,
      child: DecoratedBox(
        // La traccia è pietra600 (`testoSpento` ha lo stesso colore pieno): nessun colore nuovo.
        decoration: BoxDecoration(color: BaColorTokens.testoSpento, borderRadius: BorderRadius.circular(BaSpazioTokens.xxs)),
        child: AnimatedBuilder(
          animation: orologio,
          builder: (context, _) {
            final q = ridotto ? BaSplashMovimento.quotaAScatti(orologio.value) : BaSplashMovimento.quota(orologio.value);
            return Align(
              alignment: Alignment.centerLeft,
              child: FractionallySizedBox(
                widthFactor: q,
                heightFactor: 1,
                child: DecoratedBox(
                  decoration: BoxDecoration(color: BaColorTokens.azioneChiara, borderRadius: BorderRadius.circular(BaSpazioTokens.xxs)),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
