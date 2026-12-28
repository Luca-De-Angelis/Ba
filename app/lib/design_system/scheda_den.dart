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
                // Tutte le informazioni sulla stessa linea di centro, a 1,0, a 2,0 e quando vanno a capo: con il testo
                // grande il numero è più alto dell'icona e senza il centro l'icona sola (il lucchetto) resterebbe in alto.
                Wrap(
                  spacing: BaSpazioTokens.l,
                  runSpacing: BaSpazioTokens.s,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [for (final i in informazioni) _Info(info: i)],
                ),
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
          BaIcona(tipo: info.icona, lato: BaSpazioTokens.xl, colore: BaColorTokens.testoSecondo),
          if (parola != null) ...[
            const SizedBox(width: BaSpazioTokens.xs),
            Flexible(child: Text(parola, style: BaTestoTokens.minore.copyWith(color: BaColorTokens.testoSecondo))),
          ],
        ],
      ),
    );
  }
}
