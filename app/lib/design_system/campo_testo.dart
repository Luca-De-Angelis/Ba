// BaCampoTesto: il campo di testo di BA (task 022; i token sono
// `BaAccessoTokens.campoAltezza` e `campoLinea`, e `BaCreazioneTokens.descrizioneAltezza`).
// Email (A1), numero (P2), nome (A5), descrizione (C3, G5): una riga con **la
// linea sotto, non una scatola**; sopra l'etichetta in marcatore, sotto il testo
// di aiuto.
//
// Si costruisce con `EditableText` di widgets.dart. Il controller e il focus
// sono del chiamante (il focus, se manca, lo crea il componente); il tipo di
// tastiera (`TextInputType`), i suggerimenti di autocompilazione (`AutofillHints`)
// e `onChanged` arrivano dal chiamante.
//
// Stati: vuoto (con il segnaposto), a fuoco (la linea `azioneChiara`),
// compilato, errore (linea `erroreFiletto`, segno «!» e una frase: **mai il solo
// colore**, e annunciata).
//
// **Senza Material né Cupertino non ci sono il menù di selezione né le maniglie**
// (incolla da pressione lunga, taglia, seleziona tutto, e il posizionamento del
// cursore col dito): richiederebbero la toolbar di Material o di Cupertino. Si
// scrive, si incolla dalla tastiera del telefono e da tastiera fisica, e si
// cancella; il resto, in produzione, va aggiunto. Vedi `docs/handoff/produzione.md`.
//
// Il testo scritto nel campo è `BaTestoTokens.campo` (20/400, task 032): non è un titolo,
// quindi non usa `foglio` (20/600).
//
// Importa solo widgets.dart: nessuna eccezione.
import 'package:flutter/widgets.dart';

import 'segno_errore.dart';
import 'tokens.dart';

/// Il segno «!» e una frase: l'errore di un campo o del codice. Non è un
/// riquadro (a quello serve BaMessaggio): sono il segno e la frase, **annunciati**
/// allo screen reader quando compaiono o cambiano.
class BaFraseErrore extends StatelessWidget {
  const BaFraseErrore({super.key, required this.frase});

  /// La frase, già tradotta. Non dice di chi è la colpa.
  final String frase;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      container: true,
      liveRegion: true,
      label: frase,
      excludeSemantics: true,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const BaSegnoErrore(),
          const SizedBox(width: BaSpazioTokens.sm),
          Expanded(
            child: Text(frase, style: BaTestoTokens.corpo.copyWith(color: BaColorTokens.erroreTesto)),
          ),
        ],
      ),
    );
  }
}

class BaCampoTesto extends StatefulWidget {
  const BaCampoTesto({
    super.key,
    required this.controller,
    required this.etichetta,
    this.focusNode,
    this.aiuto,
    this.segnaposto,
    this.prefisso,
    this.errore,
    this.tastiera,
    this.autofillHints,
    this.onChanged,
    this.onSubmitted,
    this.minRighe = 1,
    this.maxRighe = 1,
    this.segnapostoSuPiuRighe = false,
    this.semanticsLabel,
    this.scalaMassimaCampo,
  }) : assert(minRighe >= 1 && maxRighe >= minRighe);

  final TextEditingController controller;

  /// Se manca, lo crea e lo libera il componente.
  final FocusNode? focusNode;

  /// L'etichetta in marcatore sopra la linea («Email»).
  final String etichetta;

  /// Il testo di aiuto sotto la linea; sparisce quando c'è un errore.
  final String? aiuto;

  /// Il testo che si vede a campo vuoto.
  final String? segnaposto;

  /// Un testo fisso davanti al valore («+39»).
  final String? prefisso;

  /// L'errore: una frase. Nulla = nessun errore.
  final String? errore;

  /// Il tipo di tastiera (`TextInputType.emailAddress`, `.phone`…).
  final TextInputType? tastiera;

  /// I suggerimenti di autocompilazione (`AutofillHints.email`…).
  final Iterable<String>? autofillHints;

  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;

  /// La descrizione è a più righe: `minRighe` 3, `maxRighe` più alto. Con più
  /// righe il campo non scende sotto `descrizioneAltezza`.
  final int minRighe;
  final int maxRighe;

  /// Un campo di una riga mostra il segnaposto **su una riga**, troncato con i puntini, a ogni
  /// scala (task 032c): «nome@esempio.it» e «320 000 0000» non vanno a capo né si spezzano. Il
  /// segnaposto fatto di più parole («Nickname, alias, email o numero») può andare a capo fra
  /// le parole, mai a metà: lo chiede così, con questo parametro. Nei campi a più righe
  /// (descrizione) il segnaposto va a capo sempre.
  final bool segnapostoSuPiuRighe;

  /// Se manca: [etichetta].
  final String? semanticsLabel;

  /// Un tetto alla scala del **solo testo del campo** (valore, prefisso, segnaposto), non dell'etichetta né della frase
  /// sotto: il corpo del campo cresce col testo di sistema fino a questa scala e non oltre. Nullo = nessun tetto, come
  /// sempre (059c: il numero di telefono sta su una riga a 2,0 con 1,55). Un tetto locale è un'eccezione all'accessibilità:
  /// chi lo usa lo dichiara.
  final double? scalaMassimaCampo;

  @override
  State<BaCampoTesto> createState() => _BaCampoTestoState();
}

class _BaCampoTestoState extends State<BaCampoTesto> {
  FocusNode? _proprio;
  final GlobalKey<EditableTextState> _chiave = GlobalKey<EditableTextState>();

  FocusNode get _focus => widget.focusNode ?? (_proprio ??= FocusNode(debugLabel: 'BaCampoTesto'));

  bool get _multi => widget.maxRighe > 1;
  bool get _segnapostoUnaRiga => !_multi && !widget.segnapostoSuPiuRighe;

  @override
  void initState() {
    super.initState();
    _focus.addListener(_cambiato);
    widget.controller.addListener(_cambiato);
  }

  @override
  void didUpdateWidget(BaCampoTesto vecchio) {
    super.didUpdateWidget(vecchio);
    if (vecchio.focusNode != widget.focusNode) {
      (vecchio.focusNode ?? _proprio)?.removeListener(_cambiato);
      _focus.addListener(_cambiato);
    }
    if (vecchio.controller != widget.controller) {
      vecchio.controller.removeListener(_cambiato);
      widget.controller.addListener(_cambiato);
    }
  }

  @override
  void dispose() {
    (widget.focusNode ?? _proprio)?.removeListener(_cambiato);
    widget.controller.removeListener(_cambiato);
    _proprio?.dispose();
    super.dispose();
  }

  void _cambiato() {
    if (mounted) setState(() {});
  }

  /// Un tocco sul campo (la linea, il prefisso, il vuoto) dà il focus e apre la
  /// tastiera.
  void _tocca() {
    _focus.requestFocus();
    _chiave.currentState?.requestKeyboard();
  }

  /// Il tetto alla scala del testo del campo ([BaCampoTesto.scalaMassimaCampo]); senza, il figlio com'è.
  Widget _conTetto(BuildContext context, Widget figlio) {
    final tetto = widget.scalaMassimaCampo;
    if (tetto == null) return figlio;
    final media = MediaQuery.of(context);
    return MediaQuery(data: media.copyWith(textScaler: media.textScaler.clamp(maxScaleFactor: tetto)), child: figlio);
  }

  @override
  Widget build(BuildContext context) {
    final errore = widget.errore;
    final aFuoco = _focus.hasFocus;
    final vuoto = widget.controller.text.isEmpty;

    final Color linea = errore != null
        ? BaColorTokens.erroreFiletto
        : aFuoco
            ? BaColorTokens.azioneChiara
            : BaColorTokens.filettoMarcato;

    final stileTesto = BaTestoTokens.campo.copyWith(color: BaColorTokens.testoPrimo);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        // L'etichetta la legge il campo (`label` sotto): qui è solo visiva.
        ExcludeSemantics(
          child: Text(
            widget.etichetta.toUpperCase(),
            textScaler: TextScaler.linear(BaScalaTokens.marcatore(context)),
            style: BaTestoTokens.marcatore.copyWith(color: BaColorTokens.testoTerzo),
          ),
        ),
        const SizedBox(height: BaSpazioTokens.s),
        _conTetto(
          context,
          GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: _tocca,
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: _multi ? BaCreazioneTokens.descrizioneAltezza : BaAccessoTokens.campoAltezza,
            ),
            child: DecoratedBox(
              decoration: BoxDecoration(
                border: Border(bottom: BorderSide(color: linea, width: BaAccessoTokens.campoLinea)),
              ),
              child: Padding(
                padding: const EdgeInsets.only(bottom: BaSpazioTokens.s),
                child: Row(
                  crossAxisAlignment: _multi ? CrossAxisAlignment.start : CrossAxisAlignment.center,
                  children: [
                    if (widget.prefisso != null) ...[
                      ExcludeSemantics(
                        child: Text(
                          widget.prefisso!,
                          style: stileTesto.copyWith(color: BaColorTokens.testoSecondo),
                        ),
                      ),
                      const SizedBox(width: BaSpazioTokens.m),
                    ],
                    Expanded(
                      child: Stack(
                        alignment: _multi ? Alignment.topLeft : Alignment.centerLeft,
                        children: [
                          if (vuoto && widget.segnaposto != null)
                            ExcludeSemantics(
                              child: Text(
                                widget.segnaposto!,
                                style: stileTesto.copyWith(color: BaColorTokens.testoSpento),
                                maxLines: _segnapostoUnaRiga ? 1 : null,
                                softWrap: !_segnapostoUnaRiga,
                                overflow: _segnapostoUnaRiga ? TextOverflow.ellipsis : TextOverflow.clip,
                              ),
                            ),
                          Semantics(
                            label: widget.semanticsLabel ?? widget.etichetta,
                            child: EditableText(
                              key: _chiave,
                              controller: widget.controller,
                              focusNode: _focus,
                              style: stileTesto,
                              cursorColor: BaColorTokens.azioneChiara,
                              backgroundCursorColor: BaColorTokens.testoSpento,
                              selectionColor: BaColorTokens.azioneAttivaBordo,
                              keyboardType: widget.tastiera ?? (_multi ? TextInputType.multiline : TextInputType.text),
                              autofillHints: widget.autofillHints,
                              minLines: widget.minRighe,
                              maxLines: widget.maxRighe,
                              onChanged: widget.onChanged,
                              onSubmitted: widget.onSubmitted,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        ),
        if (errore != null) ...[
          const SizedBox(height: BaSpazioTokens.s),
          BaFraseErrore(frase: errore),
        ] else if (widget.aiuto != null) ...[
          const SizedBox(height: BaSpazioTokens.s),
          Text(
            widget.aiuto!,
            style: BaTestoTokens.minore.copyWith(color: BaColorTokens.testoTerzo),
          ),
        ],
      ],
    );
  }
}
