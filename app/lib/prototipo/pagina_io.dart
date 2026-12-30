// Lo stile Sipario della sezione «Io» (task 060c, Design 060): le Impostazioni, le sottopagine e i loro fogli.
//
// È lo stile dell'ingresso (`pagina_ingresso.dart`, 059c) «con meno»: il lavaggio indaco a grado 0,4 e non 1,0, il logo
// a 64 dp, il titolo `titoloScheda` (24) su tutte le pagine, le liste in colonna senza scatole (i gruppi si fanno solo
// con lo spazio), i secondari a filetto in colonna ([SecondarioIngresso], lo stesso del 059c, non `BaPillola`) e, nelle
// conferme, la chiara è «Non ora». `PaginaProto` e i fogli del design system non cambiano: questa pagina e [apriFoglioIo]
// sono solo del prototipo, e il resto dell'app (home, stanza, persone…) resta com'è.
//
// **I valori che non sono token** (Design li propone: `lavaggioProfilo`, e il logo a 64 che è quello del 059) sono qui,
// in un posto solo, come costanti locali: `tokens.dart` non si tocca (060, proposta di Design). L'interruttore ha già le
// sue misure (44 × 26, pallino 16: `BaCodaTokens`) e non ne introduce di nuove.
import 'package:flutter/widgets.dart';

import '../design_system/foglio.dart';
import '../design_system/icone.dart';
import '../design_system/logo.dart';
import '../design_system/messaggio.dart';
import '../design_system/pillola.dart';
import '../design_system/tokens.dart';
import '../design_system/touchable.dart';
import 'pagina_base.dart';
import 'pagina_ingresso.dart';
import 'testi.dart';

/// I valori di «Io» che non sono token. **060, proposta di Design.**
class IoValori {
  IoValori._();

  /// Il lavaggio indaco a grado 0,4 (opacità circa .17), non 1,0 come all'ingresso: nessun colore oltre al giallo.
  static const double lavaggioGrado = 0.4;

  /// Lo spazio fra un gruppo di righe e l'altro (24 dp): i gruppi non hanno titolo, perché sarebbero testi nuovi.
  static const double gruppo = BaSpazioTokens.xxl;
}

/// Una pagina di «Io»: lavaggio, logo, titolo `titoloScheda`, corpo che scorre e azioni in colonna in fondo (T11).
/// [sopraTitolo] è un segno sopra il titolo (il marcatore di B9). [centrata] centra il corpo nell'altezza (B11).
class PaginaIo extends StatelessWidget {
  const PaginaIo({
    super.key,
    required this.nome,
    required this.titolo,
    this.sopraTitolo,
    this.corpo = const [],
    this.azioni = const [],
    this.piede,
    this.centrata = false,
    this.intestazioneFissa = false,
  });

  final String nome;
  final String titolo;
  final Widget? sopraTitolo;
  final List<Widget> corpo;

  /// Le azioni ancorate in basso: la chiara, se c'è, e poi i secondari ([SecondarioIngresso]), uno sotto l'altro.
  final List<Widget> azioni;

  /// A tutta larghezza, sotto le azioni: la barra in basso, nelle Impostazioni.
  final Widget? piede;

  /// Centra il corpo nell'altezza (B11). Senza, il contenuto sta in alto (B3, B9…).
  final bool centrata;

  /// Il logo, il segno e il titolo restano fermi in alto e scorre solo il corpo (B1, Design 060: «B1-base-tel-10-fine»).
  /// Senza, scorrono via insieme al corpo.
  final bool intestazioneFissa;

  @override
  Widget build(BuildContext context) {
    final larghezza = MediaQuery.sizeOf(context).width;
    final margine = BaLayoutTokens.margine(larghezza);
    final colonna = BaLayoutTokens.larghezzaColonna(larghezza);
    return PaginaGuscio(
      nome: nome,
      figlio: (context, titoloFocus) {
        final testata = <Widget>[
          const Align(
            alignment: Alignment.centerLeft,
            child: BaLogo(lato: IngressoValori.logo, semanticsLabel: T.logoNome),
          ),
          const SizedBox(height: BaSpazioTokens.m),
          ?sopraTitolo,
          if (sopraTitolo != null) const SizedBox(height: BaSpazioTokens.s),
          Align(
            alignment: Alignment.centerLeft,
            child: TitoloPagina(focus: titoloFocus, testo: titolo, stile: BaTestoTokens.titoloScheda),
          ),
        ];
        final righe = [for (final w in corpo) ...[const SizedBox(height: BaSpazioTokens.m), w]];
        final contenuto = Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [if (!intestazioneFissa) ...testata, ...righe],
        );
        return Stack(
          children: [
            const LavaggioIngresso(grado: IoValori.lavaggioGrado),
            Column(
              children: [
                if (intestazioneFissa)
                  Padding(
                    padding: EdgeInsets.fromLTRB(margine, BaSpazioTokens.xxl, margine, 0),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: BoxConstraints(maxWidth: colonna),
                        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: testata),
                      ),
                    ),
                  ),
                Expanded(
                  child: LayoutBuilder(
                    builder: (context, c) => SingleChildScrollView(
                      padding: EdgeInsets.fromLTRB(
                        margine,
                        intestazioneFissa ? 0 : BaSpazioTokens.xxl,
                        margine,
                        BaSpazioTokens.s,
                      ),
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          minHeight: c.maxHeight - (intestazioneFissa ? 0 : BaSpazioTokens.xxl) - BaSpazioTokens.s,
                        ),
                        child: Align(
                          alignment: centrata ? Alignment.center : Alignment.topCenter,
                          child: ConstrainedBox(constraints: BoxConstraints(maxWidth: colonna), child: contenuto),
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
                ?piede,
              ],
            ),
          ],
        );
      },
    );
  }
}

/// Lo spazio fra un gruppo di righe e il successivo.
class SpazioGruppo extends StatelessWidget {
  const SpazioGruppo({super.key});

  @override
  Widget build(BuildContext context) => const SizedBox(height: IoValori.gruppo);
}

/// Una riga di scelta a tutta larghezza (B7 Temi e Lingue, B8 Zona): il testo, l'icona del tema se c'è e, se scelta, la
/// spunta gialla e la parola [parolaScelto] («Nella scelta»: Design 060 scrive le due forme di genere, che la regola del
/// 032c vieta, A190). Mai solo colore. Un nodo per lo screen reader con `selected`.
class RigaSceltaIo extends StatelessWidget {
  const RigaSceltaIo({
    super.key,
    required this.testo,
    required this.scelto,
    required this.parolaScelto,
    required this.onTap,
    this.icona,
  });

  final String testo;
  final bool scelto;
  final String parolaScelto;
  final VoidCallback onTap;
  final BaTipoIcona? icona;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      container: true,
      selected: scelto,
      child: BaTouchable(
        semanticsLabel: testo,
        onTap: onTap,
        raggio: 0,
        builder: (context, stato) => Container(
          constraints: const BoxConstraints(minHeight: BaControlloTokens.primario, minWidth: double.infinity),
          padding: const EdgeInsets.symmetric(vertical: BaSpazioTokens.s),
          decoration: const BoxDecoration(border: Border(top: BorderSide(color: BaColorTokens.filettoDivisorio))),
          child: Row(
            children: [
              if (icona != null) ...[
                BaIcona(tipo: icona!, lato: BaSpazioTokens.xxl, colore: BaColorTokens.testoPrimo),
                const SizedBox(width: BaSpazioTokens.md),
              ],
              Expanded(child: Text(testo, style: BaTestoTokens.corpo.copyWith(color: BaColorTokens.testoPrimo))),
              if (scelto) ...[
                const SizedBox(width: BaSpazioTokens.s),
                const _SpuntaGialla(),
                const SizedBox(width: BaSpazioTokens.xs),
                // La parola in Plex Mono maiuscolo, in secondo piano (Design 060): la spunta gialla e la parola dicono che è scelta.
                Text(
                  parolaScelto.toUpperCase(),
                  textScaler: TextScaler.linear(BaScalaTokens.marcatore(context)),
                  style: BaTestoTokens.marcatore.copyWith(color: BaColorTokens.testoTerzo),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _SpuntaGialla extends StatelessWidget {
  const _SpuntaGialla();

  @override
  Widget build(BuildContext context) =>
      const CustomPaint(size: Size.square(BaSpazioTokens.l), painter: _PittoreSpuntaGialla());
}

class _PittoreSpuntaGialla extends CustomPainter {
  const _PittoreSpuntaGialla();

  @override
  void paint(Canvas canvas, Size size) {
    final l = size.width;
    final spunta = Path()
      ..moveTo(0.18 * l, 0.54 * l)
      ..lineTo(0.42 * l, 0.78 * l)
      ..lineTo(0.84 * l, 0.26 * l);
    canvas.drawPath(
      spunta,
      Paint()
        ..color = BaColorTokens.azioneChiara
        ..style = PaintingStyle.stroke
        ..strokeWidth = BaCreazioneTokens.sceltaBordoScelta
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
  }

  @override
  bool shouldRepaint(_PittoreSpuntaGialla vecchio) => false;
}

/// Un'azione di un foglio di «Io»: il testo e il tocco. Il nome per lo screen reader è il testo.
class AzioneIo {
  const AzioneIo(this.testo, this.onTap);

  final String testo;
  final VoidCallback? onTap;
}

/// Un foglio di «Io» (F1–F6, «Esci da BA»): titolo `titoloScheda` (24), le frasi, una chiara e un secondario a filetto
/// ([SecondarioIngresso]). Compone `BaFoglio` dal suo costruttore base, senza toccarlo: gli altri fogli restano com'erano.
/// Nelle conferme la chiara è «Non ora» ([chiara]) e l'azione delicata è il secondario ([secondaria]).
Future<R?> apriFoglioIo<R>(
  BuildContext context, {
  required String titolo,
  List<String> paragrafi = const [],
  List<String> paragrafiMinori = const [],
  required AzioneIo Function(NavigatorState foglio) chiara,
  required AzioneIo Function(NavigatorState foglio) secondaria,
}) {
  return showBaFoglio<R>(
    context,
    etichettaVelo: T.chiudi,
    builder: (foglio) {
      final nav = Navigator.of(foglio);
      final c = chiara(nav);
      final s = secondaria(nav);
      return BaFoglio(
        semanticsLabel: titolo,
        corpo: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              titolo,
              textScaler: TextScaler.linear(BaScalaTokens.titolo(foglio)),
              style: BaTestoTokens.titoloScheda.copyWith(color: BaColorTokens.testoPrimo),
            ),
            for (final p in paragrafi) ...[
              const SizedBox(height: BaSpazioTokens.m),
              Text(p, style: BaTestoTokens.corpo.copyWith(color: BaColorTokens.testoSecondo)),
            ],
            for (final p in paragrafiMinori) ...[
              const SizedBox(height: BaSpazioTokens.m),
              Text(p, style: BaTestoTokens.minore.copyWith(color: BaColorTokens.testoSecondo)),
            ],
          ],
        ),
        azioni: [
          BaPillola(
            testo: c.testo,
            semanticsLabel: c.testo,
            variante: BaVariantePillola.chiara,
            onTap: c.onTap,
            estensione: const EdgeInsets.symmetric(vertical: BaControlloTokens.areaEstesa),
          ),
          SecondarioIngresso(testo: s.testo, semanticsLabel: s.testo, onTap: s.onTap),
        ],
      );
    },
  );
}


/// Una riga ferma di «Io» (Design 060: «Parlare» e «Esci da BA»): etichetta in `testoSecondo`, perché non è un valore da
/// cambiare. Con [onTap] («Esci da BA» apre la conferma) è toccabile e per lo screen reader è un pulsante; senza, è solo
/// testo. Stessa forma di `BaRigaValore`: filetto sopra, almeno 48 dp.
class RigaFermaIo extends StatelessWidget {
  const RigaFermaIo({super.key, required this.titolo, this.sottotitolo, this.onTap});

  final String titolo;
  final String? sottotitolo;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    Widget riga(bool premuto) => Container(
          constraints: const BoxConstraints(minHeight: BaControlloTokens.coppia, minWidth: double.infinity),
          padding: const EdgeInsets.symmetric(vertical: BaSpazioTokens.s),
          alignment: Alignment.centerLeft,
          decoration: const BoxDecoration(border: Border(top: BorderSide(color: BaColorTokens.filettoDivisorio))),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(titolo, style: BaTestoTokens.corpo.copyWith(color: BaColorTokens.testoSecondo)),
              if (sottotitolo != null) ...[
                const SizedBox(height: BaSpazioTokens.xxs),
                Text(sottotitolo!, style: BaTestoTokens.minore.copyWith(color: BaColorTokens.testoSecondo)),
              ],
            ],
          ),
        );
    if (onTap == null) {
      return Semantics(container: true, label: [titolo, ?sottotitolo].join('. '), excludeSemantics: true, child: riga(false));
    }
    return BaTouchable(
      semanticsLabel: titolo,
      onTap: onTap,
      raggio: 0,
      builder: (context, stato) => riga(false),
    );
  }
}

/// Una segnalazione di «Io» (Design 060, B1): il segno «!» e la frase in corallo (`BaMessaggio`), e **sotto la riga a
/// cui appartiene**, non accanto all'interruttore, l'azione a filetto, piccola e a sinistra. Senza [azione] è solo la frase.
class SegnalazioneIo extends StatelessWidget {
  const SegnalazioneIo({super.key, required this.frase, this.azione, this.onAzione, this.azioneSemanticsLabel});

  final String frase;
  final String? azione;
  final VoidCallback? onAzione;
  final String? azioneSemanticsLabel;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        BaMessaggio(testo: frase, variante: BaVarianteMessaggio.errore),
        if (azione != null) ...[
          const SizedBox(height: BaSpazioTokens.s),
          IntrinsicWidth(child: AzioneNellaRiga(testo: azione!, onTap: onAzione, semanticsLabel: azioneSemanticsLabel)),
        ],
      ],
    );
  }
}

/// L'azione piccola sotto una riga («Apri», «Apri le impostazioni del telefono»): una `BaPillola` `attiva`, cioè un
/// filetto con il testo pieno, alta almeno `areaMinima` e larga quanto il suo testo.
class AzioneNellaRiga extends StatelessWidget {
  const AzioneNellaRiga({super.key, required this.testo, this.onTap, this.semanticsLabel});

  final String testo;
  final VoidCallback? onTap;
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) => Semantics(
        container: true,
        child: BaPillola(
          testo: testo,
          semanticsLabel: semanticsLabel ?? testo,
          variante: BaVariantePillola.attiva,
          onTap: onTap,
          allarga: false,
          altezzaMinima: BaControlloTokens.areaMinima,
        ),
      );
}
