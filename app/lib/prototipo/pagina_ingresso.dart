// Lo stile Sipario dell'ingresso (task 059c, Design 059): le pagine A1–A6 e i secondari del foglio A7.
//
// `PaginaProto` (la pagina del resto del prototipo) non cambia: questa pagina è solo dell'ingresso. Il linguaggio
// comune di Design 059: lo stesso fondo e lo stesso lavaggio di tinta su ogni schermata, il logo C22 sempre a 64 dp, il
// titolo Bricolage `titoloHero`, la colonna del layout, una chiara per schermata e i secondari **tutti uguali**, a
// filetto neutro, in colonna sotto la chiara. Nessuna transizione di pagina nuova, nessun timer.
//
// **I valori che non sono token** (Design li propone per `BaAccessoTokens`, ma `tokens.dart` non si tocca: A180) sono
// qui, in un posto solo.
import 'package:flutter/widgets.dart';

import '../design_system/logo.dart';
import '../design_system/tokens.dart';
import '../design_system/touchable.dart';
import 'pagina_base.dart';
import 'testi.dart';

/// I valori dell'ingresso che non sono token. **059, proposta di Design**: `logoIngresso`, `lavaggioIngresso` e
/// `ingressoAltezzaLavaggio` (changelog 059, «Token proposti»); il tetto del campo del numero è una scelta di Luca (A7).
class IngressoValori {
  IngressoValori._();

  /// Il logo, sempre 64 dp, anche sul tablet.
  static const double logo = 64;

  /// Il lavaggio: indaco (il primo del mazzo) a grado 1,0, cioè `opacitaMax` in alto, che sfuma.
  static const double lavaggioGrado = 1.0;

  /// L'altezza del lavaggio, in frazione dell'altezza della pagina.
  static const double lavaggioAltezza = 0.92;

  /// Il tetto alla scala del testo del **solo campo del numero** (A7), perché il numero stia su una riga anche a 2,0.
  /// Un tetto locale: è un'eccezione all'accessibilità, da riconfermare (A181).
  static const double scalaCampoNumero = 1.55;

  /// La prima frase di A3: 20 con peso 600 (Design 059: «la frase che pesa di più»). Il corpo è quello di `campo`.
  static final TextStyle fraseGrande = BaTestoTokens.campo.copyWith(fontWeight: FontWeight.w600);
}

/// Il lavaggio di tinta, lo stesso su tutte le schermate dell'ingresso: non porta nessuna informazione.
class LavaggioIngresso extends StatelessWidget {
  /// [grado] è il grado di tinta: 1,0 all'ingresso (059c), 0,4 in «Io» (060c, `IoValori.lavaggioGrado`).
  const LavaggioIngresso({super.key, this.grado = IngressoValori.lavaggioGrado});

  final double grado;

  @override
  Widget build(BuildContext context) {
    final tinta = BaLavaggioTokens.colore(BaTintaTokens.mazzo[0], grado);
    return Positioned(
      left: 0,
      right: 0,
      top: 0,
      height: MediaQuery.sizeOf(context).height * IngressoValori.lavaggioAltezza,
      child: IgnorePointer(
        child: ExcludeSemantics(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [tinta, tinta.withValues(alpha: 0)],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Un secondario dell'ingresso (Design 059, `.tx`): filetto neutro, testo pieno, almeno 48 dp. Tutti uguali: «Indietro»,
/// «Non ora», «Mandalo di nuovo». Inattivo (senza [onTap]) ha il filetto base e il testo inattivo. **Non è
/// `BaPillola`**: la differenza fra i tre gradi dei secondari resta nel resto dell'app (Design la decide nel 060).
class SecondarioIngresso extends StatelessWidget {
  const SecondarioIngresso({super.key, required this.testo, required this.semanticsLabel, this.onTap});

  final String testo;
  final String semanticsLabel;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return BaTouchable(
      semanticsLabel: semanticsLabel,
      onTap: onTap,
      suChiara: false,
      estensione: const EdgeInsets.symmetric(vertical: BaControlloTokens.areaEstesa),
      raggio: BaRaggioTokens.pillola,
      builder: (context, stato) => Container(
        constraints: const BoxConstraints(minHeight: BaControlloTokens.coppia, minWidth: double.infinity),
        padding: const EdgeInsets.symmetric(horizontal: BaSpazioTokens.xl, vertical: BaSpazioTokens.sm),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(BaRaggioTokens.pillola),
          border: Border.all(color: stato.inattivo ? BaColorTokens.filettoBase : BaColorTokens.filettoMarcato),
        ),
        child: Text(
          testo,
          textAlign: TextAlign.center,
          style: BaTestoTokens.controllo.copyWith(
            color: stato.inattivo ? BaColorTokens.testoInattivo : BaColorTokens.testoPrimo,
          ),
        ),
      ),
    );
  }
}

/// Una frase dell'ingresso. [peso] la mette in primo piano: un filo bianco a sinistra e il testo primo (la prima di A3,
/// i 18 anni di A4, «Se ascolti soltanto…»). Il peso non è solo il colore: è anche il filo. [grande] è la prima di A3.
class FraseIngresso extends StatelessWidget {
  const FraseIngresso(this.testo, {super.key, this.peso = false, this.grande = false, this.piccola = false});

  final String testo;
  final bool peso;
  final bool grande;
  final bool piccola;

  @override
  Widget build(BuildContext context) {
    final stile = grande
        ? IngressoValori.fraseGrande
        : (piccola ? BaTestoTokens.minore : BaTestoTokens.corpo);
    final testoW = Text(testo, style: stile.copyWith(color: peso ? BaColorTokens.testoPrimo : BaColorTokens.testoSecondo));
    if (!peso) return testoW;
    return DecoratedBox(
      decoration: const BoxDecoration(
        border: Border(left: BorderSide(color: BaColorTokens.testoPrimo, width: BaAccessoTokens.campoLinea)),
      ),
      child: Padding(padding: const EdgeInsets.only(left: BaSpazioTokens.md), child: testoW),
    );
  }
}

/// Una pagina dell'ingresso: lavaggio, logo, titolo `titoloHero`, corpo che scorre e azioni in colonna in fondo (T11).
/// Le [azioni] sono la chiara e poi i secondari ([SecondarioIngresso]), tutti uno sotto l'altro.
class PaginaIngresso extends StatelessWidget {
  const PaginaIngresso({
    super.key,
    required this.nome,
    required this.titolo,
    this.corpo = const [],
    this.azioni = const [],
  });

  final String nome;
  final String titolo;
  final List<Widget> corpo;
  final List<Widget> azioni;

  @override
  Widget build(BuildContext context) {
    final larghezza = MediaQuery.sizeOf(context).width;
    final margine = BaLayoutTokens.margine(larghezza);
    final colonna = BaLayoutTokens.larghezzaColonna(larghezza);
    return PaginaGuscio(
      nome: nome,
      figlio: (context, titoloFocus) => Stack(
        children: [
          const LavaggioIngresso(),
          Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.fromLTRB(margine, BaSpazioTokens.xxl, margine, BaSpazioTokens.s),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(maxWidth: colonna),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const Align(
                            alignment: Alignment.centerLeft,
                            child: BaLogo(lato: IngressoValori.logo, semanticsLabel: T.logoNome),
                          ),
                          const SizedBox(height: BaSpazioTokens.l),
                          Align(
                            alignment: Alignment.centerLeft,
                            child: TitoloPagina(focus: titoloFocus, testo: titolo, stile: BaTestoTokens.titoloHero),
                          ),
                          for (final w in corpo) ...[const SizedBox(height: BaSpazioTokens.l), w],
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              if (azioni.isNotEmpty)
                Padding(
                  padding: EdgeInsets.fromLTRB(margine, BaSpazioTokens.m, margine, BaSpazioTokens.xxl),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(maxWidth: colonna),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          for (var i = 0; i < azioni.length; i++) ...[
                            if (i > 0) const SizedBox(height: BaSpazioTokens.m),
                            azioni[i],
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
