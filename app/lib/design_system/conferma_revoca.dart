// BaConfermaRevoca (task 039e, Inventario 037 C4, R1, D1 e D3; D-056, D-058): la conferma della revoca
// dell'autorizzazione a parlare. **Un solo passo** (`BaAutorizzazioniTokens.revocaPassiDiConferma`, ipotesi da
// validare con il legale: GDPR, art. 7, comma 3): revocare deve essere facile quanto dare il consenso. La frase
// dice che cosa succede; **la gerarchia è invertita** (047, T9 ter, D-056): «Non ora» è la principale,
// `chiara` e sopra; «Revoca l'autorizzazione» è `spenta` e sotto (la revoca non si agevola, mai la chiara).
// Il rischio è dichiarato: una revoca spenta è meno evidente di un consenso (GDPR, art. 7, comma 3: da
// validare con il legale, A42). Nessun testo promette la cancellazione dei dati
// (testo da validare con il legale): i paragrafi sono del chiamante.
//
// Due costruttori, un solo contenuto:
//   - `.pagina`  fuori da un DEN (R1): una pagina, titolo 22, corpo che scorre e le due azioni ancorate;
//   - `.foglio`  da dentro un DEN (D1, D3): un `BaFoglio.richiesta`, con [fraseDaDentro] in più.
// **[fraseDaDentro] arriva dal chiamante:** il componente non sceglie fra la variante A («resti in ascolto») e la
// B («uscirai da questo DEN»), che è una decisione aperta (`BaAutorizzazioniTokens.revocaDaDentroRestaInAscolto`,
// A38 in `docs/handoff/aperte.md`) e non legge il token. Alla pagina non si può passare.
//
// Il componente non importa le traduzioni e non conosce lo stato dell'app: testi e callback dal chiamante.
// **Duplicato di proposito:** nella pagina, il corpo che scorre e le azioni ancorate, come `PaginaProto` del
// prototipo (stessi token); un guscio di pagina nel design system non c'è ancora (debito in `aperte.md`).
//
// Importa solo widgets.dart: nessuna eccezione.
import 'package:flutter/widgets.dart';

import 'foglio.dart';
import 'pillola.dart';
import 'tokens.dart';

class BaConfermaRevoca extends StatelessWidget {
  /// La conferma come pagina (R1), fuori da un DEN. [titolo] è un widget del chiamante (prende il focus);
  /// [paragrafi] stanno in secondo piano, [paragrafiMinori] più piccoli.
  const BaConfermaRevoca.pagina({
    super.key,
    required Widget this.titolo,
    this.paragrafi = const [],
    this.paragrafiMinori = const [],
    required this.revocaTesto,
    required this.nonOraTesto,
    required this.onRevoca,
    required this.onNonOra,
  })  : titoloFoglio = null,
        fraseDaDentro = null,
        _comeFoglio = false;

  /// La conferma come foglio (D1, D3), da dentro un DEN. [fraseDaDentro] segue i [paragrafi]: la dice il
  /// chiamante (A o B). Va dentro `showBaFoglio`.
  const BaConfermaRevoca.foglio({
    super.key,
    required String this.titoloFoglio,
    this.paragrafi = const [],
    this.fraseDaDentro,
    this.paragrafiMinori = const [],
    required this.revocaTesto,
    required this.nonOraTesto,
    required this.onRevoca,
    required this.onNonOra,
  })  : titolo = null,
        _comeFoglio = true;

  final bool _comeFoglio;

  /// Il titolo della pagina, già composto.
  final Widget? titolo;

  /// Il titolo del foglio («Revocare l'autorizzazione?»), anche per lo screen reader.
  final String? titoloFoglio;

  final List<String> paragrafi;

  /// Solo nel foglio: la riga in più di D1 e D3, passata dal chiamante.
  final String? fraseDaDentro;

  final List<String> paragrafiMinori;

  /// «Revoca l'autorizzazione».
  final String revocaTesto;

  /// «Non ora».
  final String nonOraTesto;

  /// Nulli = inattivi.
  final VoidCallback? onRevoca;
  final VoidCallback? onNonOra;

  @override
  Widget build(BuildContext context) {
    assert(
      BaAutorizzazioniTokens.revocaPassiDiConferma == 1,
      'la revoca ha un solo passo di conferma (D-058): con più passi serve un contenuto in più',
    );
    assert(
      BaAutorizzazioniTokens.revocaConFiletto,
      'la revoca non è mai la pillola chiara: in questa conferma è spenta (047), «Non ora» è la chiara',
    );
    return _comeFoglio ? _foglio() : _pagina(context);
  }

  Widget _foglio() => BaFoglio.richiesta(
        titolo: titoloFoglio!,
        paragrafi: [...paragrafi, ?fraseDaDentro],
        paragrafiMinori: paragrafiMinori,
        azioni: [
          BaAzioneFoglio(testo: nonOraTesto, semanticsLabel: nonOraTesto, onTap: onNonOra, variante: BaVariantePillola.chiara),
          BaAzioneFoglio(testo: revocaTesto, semanticsLabel: revocaTesto, onTap: onRevoca, variante: BaVariantePillola.spenta),
        ],
      );

  Widget _pagina(BuildContext context) {
    final larghezza = MediaQuery.of(context).size.width;
    final margine = BaLayoutTokens.margine(larghezza);
    final colonna = BaLayoutTokens.larghezzaColonna(larghezza);
    final corpo = <Widget>[
      for (final p in paragrafi) _Frase(p),
      for (final p in paragrafiMinori) _Frase(p, piccola: true),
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
        Padding(
          padding: EdgeInsets.fromLTRB(margine, BaSpazioTokens.m, margine, BaSpazioTokens.xxl),
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: colonna),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  BaPillola(testo: nonOraTesto, semanticsLabel: nonOraTesto, variante: BaVariantePillola.chiara, onTap: onNonOra),
                  const SizedBox(height: BaControlloTokens.gapCoppia),
                  BaPillola(testo: revocaTesto, semanticsLabel: revocaTesto, variante: BaVariantePillola.spenta, onTap: onRevoca),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Una frase della pagina, in secondo piano.
class _Frase extends StatelessWidget {
  const _Frase(this.testo, {this.piccola = false});

  final String testo;
  final bool piccola;

  @override
  Widget build(BuildContext context) => Text(
        testo,
        style: (piccola ? BaTestoTokens.minore : BaTestoTokens.corpo).copyWith(color: BaColorTokens.testoSecondo),
      );
}
