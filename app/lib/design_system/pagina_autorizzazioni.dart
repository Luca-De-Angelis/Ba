// BaPaginaAutorizzazioni (task 039e, Inventario 037 C4, V2 e V3; D-056, D-058): il corpo della pagina
// «Autorizzazioni», raggiunta da Impostazioni → Privacy. Dice che cosa si è autorizzato, quando e con quale
// numero (in parte nascosto), e che chi ascolta soltanto non è mai registrato; «Revoca» sta in fondo.
//
// Due costruttori, perché i due casi non si somigliano:
//   - `.con`    con l'autorizzazione: il riepilogo, le due frasi e **«Revoca» a filetto**
//               (`BaPillola` attiva, mai la chiara: `BaAutorizzazioniTokens.revocaConFiletto`), ancorata in basso;
//   - `.senza`  senza autorizzazione: il riepilogo («Non l'hai data…») e una frase, **nessun tasto**. Il tasto
//               non si può passare: non c'è un invito a dare l'autorizzazione da qui (si dà quando si vuole
//               parlare, dalla stanza, 013 P1–P4).
// Dopo una revoca fuori da un DEN, [fraseDopoRevoca] è una frase ferma in primo piano (R2); nessun tasto per
// riaverla qui.
//
// Il componente non importa le traduzioni e non conosce lo stato dell'app: ogni testo e ogni callback arrivano
// dal chiamante. **Il titolo è un widget del chiamante** (il prototipo gli dà il focus), e le azioni in più
// ([azioniInPiu], per «Indietro») stanno sotto «Revoca»: il design non le ha, sono navigazione.
//
// **Duplicato di proposito:** il corpo che scorre e le azioni ancorate in basso, come nelle pagine del
// prototipo (`PaginaProto`), con gli stessi token. Un guscio di pagina nel design system non c'è ancora
// (debito in `docs/handoff/aperte.md`).
//
// Importa solo widgets.dart: nessuna eccezione.
import 'package:flutter/widgets.dart';

import 'marcatore.dart';
import 'pillola.dart';
import 'riga_impostazione.dart';
import 'tokens.dart';

class BaPaginaAutorizzazioni extends StatelessWidget {
  /// Con l'autorizzazione (V2): il riepilogo, le frasi e «Revoca».
  const BaPaginaAutorizzazioni.con({
    super.key,
    required this.titolo,
    required this.marcatore,
    required this.rigaTitolo,
    required this.riepilogo,
    required this.fraseAscolto,
    required String this.fraseRegistrazione,
    required String this.revocaTesto,
    required this.onRevoca,
    this.revocaSemanticsLabel,
    this.fraseDopoRevoca,
    this.azioniInPiu = const [],
  }) : _con = true;

  /// Senza l'autorizzazione (V3): il riepilogo e una frase. **Nessun tasto**, mai un invito a darla qui.
  const BaPaginaAutorizzazioni.senza({
    super.key,
    required this.titolo,
    required this.marcatore,
    required this.rigaTitolo,
    required this.riepilogo,
    required this.fraseAscolto,
    this.fraseDopoRevoca,
    this.azioniInPiu = const [],
  })  : _con = false,
        fraseRegistrazione = null,
        revocaTesto = null,
        onRevoca = null,
        revocaSemanticsLabel = null;

  final bool _con;

  /// Il titolo della pagina, già composto: gli dà il focus chi lo usa.
  final Widget titolo;

  /// «Impostazioni · Privacy».
  final String marcatore;

  /// «Autorizzazione a parlare».
  final String rigaTitolo;

  /// «Concessa il 12 novembre 2026, con il numero +39 ••• ••• 0000.» oppure «Non l'hai data…».
  final String riepilogo;

  /// «Se ascolti soltanto, non registriamo niente.»: normale con l'autorizzazione, più piccola senza.
  final String fraseAscolto;

  /// «La registrazione e la trascrizione esistono solo quando parli.»: solo con l'autorizzazione.
  final String? fraseRegistrazione;

  /// «Revoca»: solo con l'autorizzazione.
  final String? revocaTesto;

  /// Nullo = «Revoca» inattiva.
  final VoidCallback? onRevoca;

  /// Se manca: [revocaTesto].
  final String? revocaSemanticsLabel;

  /// «Hai revocato l'autorizzazione.»: una frase ferma dopo una revoca fuori da un DEN (R2).
  final String? fraseDopoRevoca;

  /// Sotto «Revoca» (o da sole, senza autorizzazione): per esempio «Indietro» del chiamante.
  final List<Widget> azioniInPiu;

  @override
  Widget build(BuildContext context) {
    assert(
      BaAutorizzazioniTokens.revocaConFiletto,
      'la revoca ha sempre il filetto: questa pagina non disegna la pillola chiara (la revoca non si agevola)',
    );
    final larghezza = MediaQuery.of(context).size.width;
    final margine = BaLayoutTokens.margine(larghezza);
    final colonna = BaLayoutTokens.larghezzaColonna(larghezza);
    final corpo = <Widget>[
      BaMarcatore(testo: marcatore),
      if (fraseDopoRevoca != null) _Frase(fraseDopoRevoca!, evidenza: true),
      BaRigaImpostazione.valore(titolo: rigaTitolo, sottotitolo: riepilogo),
      _Frase(fraseAscolto, piccola: !_con),
      if (fraseRegistrazione != null) _Frase(fraseRegistrazione!, piccola: true),
    ];
    final azioni = <Widget>[
      if (_con)
        BaPillola(
          testo: revocaTesto!,
          semanticsLabel: revocaSemanticsLabel ?? revocaTesto!,
          variante: BaVariantePillola.attiva,
          onTap: onRevoca,
        ),
      ...azioniInPiu,
    ];
    return Column(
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
                    Align(alignment: Alignment.centerLeft, child: titolo),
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
                      if (i > 0) const SizedBox(height: BaControlloTokens.gapCoppia),
                      azioni[i],
                    ],
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}

/// Una frase della pagina: in secondo piano, o in primo piano ([evidenza]).
class _Frase extends StatelessWidget {
  const _Frase(this.testo, {this.evidenza = false, this.piccola = false});

  final String testo;
  final bool evidenza;
  final bool piccola;

  @override
  Widget build(BuildContext context) => Text(
        testo,
        style: (piccola ? BaTestoTokens.minore : BaTestoTokens.corpo).copyWith(
          color: evidenza ? BaColorTokens.testoPrimo : BaColorTokens.testoSecondo,
        ),
      );
}
