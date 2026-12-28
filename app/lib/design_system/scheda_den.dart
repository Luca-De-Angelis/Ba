// BaSchedaDen: la scheda di un DEN della home di Sipario (050, 031 H1): «In primo piano» (grande), le righe che
// scorrono di lato (Temi, Vicino a te, Di chi segui) e «Aperti ora». Una scheda ha:
//   • il **lavaggio** della tinta del DEN (`BaLavaggioTokens`: .06–.34 secondo quanti sono sul palco), steso sulla
//     superficie; il colore non porta mai da solo un'informazione;
//   • il marcatore «in corso» (parola e punto che pulsa piano: fermo con «riduci animazioni»), se qualcuno parla;
//   • il titolo in Bricolage (24 nelle schede, 34 nella scheda grande);
//   • il campione delle presenze e le **informazioni**, ognuna con la sua icona e il suo **nome accessibile**.
//     Dal 051c (D-067) il lucchetto (aperto o chiuso) e le persone **non hanno la parola**: solo il segno, e per le
//     persone il numero; lo stato lo porta la forma, e il nome per lo screen reader dice il resto («Aperto: entra
//     chiunque», «3 sul palco»). Le altre informazioni (per esempio «Vicino») tengono la parola. Se non entrano in
//     una riga vanno a capo.
//   • **le icone crescono con il testo, a gradini** (053c, A160, D-069): 20 dp sotto la scala 1,3, 24 da 1,3, 28 da 1,8,
//     per il lucchetto, le persone, il tema e il segnaposto; il centro resta sulla linea del testo (051c). Le soglie
//     sono **provvisorie** e locali (non sono token), come quelle di `BaMovimentoSipario`.
//   • le schede di una riga che scorre di lato **hanno la stessa altezza** (quella della più alta): le tiene uguali
//     chi le dispone, con `IntrinsicHeight`; la scheda riempie l'altezza che riceve e a testo grande cresce.
//
// Importa solo widgets.dart. Non sostituisce BaRigaDen (la riga delle altre pagine).
import 'package:flutter/widgets.dart';

import 'icone.dart';
import 'punto_in_corso.dart';
import 'sagoma.dart';
import 'tokens.dart';
import 'touchable.dart';

/// Un'informazione della scheda: l'icona, il suo [nome] per lo screen reader (sempre) e, se serve, un testo visibile
/// ([parola]: una parola o un numero). Senza [parola] resta il solo segno (051c, D-067).
@immutable
class BaInfoScheda {
  const BaInfoScheda({required this.icona, required this.nome, this.parola});
  final BaTipoIcona icona;

  /// Il nome accessibile («Aperto: entra chiunque», «3 sul palco»).
  final String nome;

  /// Il testo accanto all'icona, o niente.
  final String? parola;
}

/// Le soglie provvisorie (D-069) della scala del testo oltre le quali le icone delle informazioni passano a 24 e a 28 dp.
const double _soglia24 = 1.3;
const double _soglia28 = 1.8;

/// Il lato delle icone delle informazioni secondo la scala del testo: 20 · 24 · 28.
/// 28 dp è `BaPresenzaTokens.glifo` (= sp7 di `tokens.dart`): `BaSpazioTokens` non ha ancora un nome per quel passo e
/// i token non si toccano in questo task (un alias in `BaSpazioTokens` è rimandato, `aperte.md`).
double latoIconaInfo(BuildContext context) {
  final scala = BaScalaTokens.testo(context);
  if (scala >= _soglia28) return BaPresenzaTokens.glifo;
  if (scala >= _soglia24) return BaSpazioTokens.xxl;
  return BaSpazioTokens.xl;
}

/// Da quale scala del testo la stanza va **compatta** (054c, D-068): la riga di stato e «N in ascolto» si fondono nella riga
/// delle informazioni e la fascia «chi mi sente» è di una riga. **Provvisoria e locale**, come le soglie delle icone:
/// non è un token (D-069 per le soglie delle icone, D-068 per questa). Sotto, la stanza è com'era.
const double sogliaStanzaCompatta = 1.3;

/// Vero se la stanza va compatta (testo da 1,3, a ogni larghezza: una sola regola).
bool stanzaCompatta(BuildContext context) => BaScalaTokens.testo(context) >= sogliaStanzaCompatta;

/// La riga delle informazioni: ognuna col suo segno e il suo nome accessibile, tutte sulla stessa linea di centro,
/// a capo se non entrano. È la riga della scheda DEN e, dal 054c, quella della stanza compatta (lucchetto · persone ·
/// cuffie). Le icone crescono a gradini con il testo (`latoIconaInfo`).
class BaRigaInformazioni extends StatelessWidget {
  const BaRigaInformazioni({super.key, required this.informazioni});

  final List<BaInfoScheda> informazioni;

  @override
  Widget build(BuildContext context) {
    // Tutte le informazioni sulla stessa linea di centro, a 1,0, a 2,0 e quando vanno a capo: con il testo
    // grande il numero è più alto dell'icona e senza il centro l'icona sola (il lucchetto) resterebbe in alto.
    return Wrap(
      spacing: BaSpazioTokens.l,
      runSpacing: BaSpazioTokens.s,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [for (final i in informazioni) _Info(info: i)],
    );
  }
}

class BaSchedaDen extends StatelessWidget {
  const BaSchedaDen({
    super.key,
    required this.nome,
    required this.semanticsLabel,
    required this.tinta,
    required this.sagome,
    required this.tinte,
    this.informazioni = const [],
    this.inCorso,
    this.frase,
    this.motivo,
    this.grande = false,
    this.larghezza,
    this.intensita = 0,
    this.onTap,
  });

  final String nome;
  final String semanticsLabel;

  /// L'indice della tinta del lavaggio (la prima del palco, di norma).
  final int tinta;

  /// Le sagome e le tinte delle presenze mostrate nel campione (vuote = nessun campione).
  final List<int> sagome;
  final List<int> tinte;
  final List<BaInfoScheda> informazioni;

  /// La parola del marcatore «in corso», o nulla se nessuno parla.
  final String? inCorso;
  final String? frase;
  final String? motivo;

  /// La scheda grande di «In primo piano»: titolo a 34.
  final bool grande;

  /// Una larghezza fissa (le righe di lato); nulla = piena.
  final double? larghezza;

  /// Da 0 a 1: quanto è forte il lavaggio (chi è sul palco, in proporzione).
  final double intensita;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final titolo = grande ? BaTestoTokens.titoloHero : BaTestoTokens.titoloScheda;
    final lavaggio = BaLavaggioTokens.colore(BaTintaTokens.mazzo[tinta % BaTintaTokens.mazzo.length], intensita);
    return SizedBox(
      width: larghezza,
      child: BaTouchable(
        semanticsLabel: semanticsLabel,
        onTap: onTap,
        raggio: BaRaggioTokens.riquadro,
        builder: (context, stato) => Container(
          width: double.infinity,
          padding: const EdgeInsets.all(BaSpazioTokens.l),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(BaRaggioTokens.riquadro),
            border: Border.all(color: BaColorTokens.filettoBase),
            color: BaColorTokens.superficieFoglio,
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [lavaggio, BaColorTokens.superficieFoglio],
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.max,
            children: [
              if (inCorso != null) ...[
                BaPuntoInCorso(testo: inCorso!),
                const SizedBox(height: BaSpazioTokens.s),
              ],
              Text(
                nome,
                textScaler: TextScaler.linear(BaScalaTokens.titolo(context)),
                style: titolo.copyWith(color: BaColorTokens.testoPrimo),
              ),
              if (sagome.isNotEmpty) ...[
                const SizedBox(height: BaSpazioTokens.m),
                Wrap(
                  spacing: BaSpazioTokens.xxs,
                  runSpacing: BaSpazioTokens.xxs,
                  children: [
                    for (var i = 0; i < sagome.length; i++) BaSagoma(tinta: tinte[i % tinte.length], sagoma: sagome[i], lato: BaPresenzaTokens.pubblico),
                  ],
                ),
              ],
              if (informazioni.isNotEmpty) ...[
                const SizedBox(height: BaSpazioTokens.m),
                BaRigaInformazioni(informazioni: informazioni),
              ],
              if (frase != null) ...[
                const SizedBox(height: BaSpazioTokens.s),
                Text(frase!, style: BaTestoTokens.minore.copyWith(color: BaColorTokens.testoSecondo)),
              ],
              if (motivo != null) ...[
                const SizedBox(height: BaSpazioTokens.s),
                Text(motivo!, style: BaTestoTokens.minore.copyWith(color: BaColorTokens.testoSecondo)),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _Info extends StatelessWidget {
  const _Info({required this.info});
  final BaInfoScheda info;

  @override
  Widget build(BuildContext context) {
    final parola = info.parola;
    return Semantics(
      label: info.nome,
      excludeSemantics: true,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          BaIcona(tipo: info.icona, lato: latoIconaInfo(context), colore: BaColorTokens.testoSecondo),
          if (parola != null) ...[
            const SizedBox(width: BaSpazioTokens.xs),
            Flexible(child: Text(parola, style: BaTestoTokens.minore.copyWith(color: BaColorTokens.testoSecondo))),
          ],
        ],
      ),
    );
  }
}
