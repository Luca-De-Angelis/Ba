// BaRigaBloccata: una persona bloccata da te, nella schermata «Persone bloccate»
// (task 029, Inventario C4): la sagoma neutra, il nome, una data approssimativa in
// sans 14 smorzato («in aprile», «stasera»: mai un timestamp, mai «bloccato in…»)
// e «Sblocca». Stati: *bloccata*, *sblocco in corso* e *sbloccata*. Gli stati beta
// («ricevuto», «rimosso») non ci sono.
//
// **I due stati dello sblocco (task 040, punto 7; 041, A121).** Al posto della
// pillola «Sblocca» ci sono due parole **senza contorno**, in testo secondo:
//   - *sblocco in corso*: «Sblocco in corso» (il testo lo dà il chiamante, anche
//     nelle altre lingue): una frase ferma, nessuno spinner animato, nessun conto,
//     nessun timer;
//   - *sbloccata*: «✓ Sblocco fatto» (un fatto, non «Sbloccata», che segue il
//     genere): la riga **resta visibile finché si lascia la pagina**; nessun timer
//     la fa sparire. Il componente non conosce la pagina: **la riga la toglie il
//     chiamante**, quando la pagina si lascia (alla riapertura non c'è più e, se
//     era l'ultima, la pagina dice «Non hai bloccato nessuno.»). Senza
//     [sbloccoFattoTesto] la riga non si disegna e non lascia spazio.
//
// **La data (041, A124)** è un'etichetta, non un numero da confrontare: sans 14,
// colore smorzato, come l'alias delle altre righe di persona (`BaRigaPersona`).
// **Layout:** la voce (l'azione o la parola) sta **a destra fino a testo 1,2 e
// sotto il nome da 1,3** (`BaPersoneTokens.azioneSottoDa`, come le altre righe di
// persona); nome e data vanno a capo dentro la loro colonna, mai troncati.
//
// La sagoma è una `BaPresenza` bloccata (tinta che scompare, l'identità no) dentro
// un `BaDiametro` di `BaPresenzaTokens.minimo` (32): il prototipo 001 ha 44, ma il
// diametro di una presenza viene dalla scala, e 32 è il suo fondo. **Differenza
// segnalata nel report del task 029.** Per lo screen reader la riga ha due
// elementi: il nome (con la data) e il bottone.
//
// Valori che i token non hanno: l'altezza minima della riga (72 nel prototipo: uso
// `BaControlloTokens.primario`, 56).
//
// Importa solo widgets.dart: nessuna eccezione.
import 'package:flutter/widgets.dart';

import 'pillola.dart';
import 'presenza.dart';
import 'tokens.dart';

enum BaStatoRigaBloccata { bloccata, sbloccoInCorso, sbloccata }

class BaRigaBloccata extends StatelessWidget {
  const BaRigaBloccata({
    super.key,
    required this.nome,
    this.iniziali,
    this.tinta = 0,
    this.sagoma = 0,
    this.data,
    this.stato = BaStatoRigaBloccata.bloccata,
    required this.sbloccaTesto,
    this.sbloccoInCorsoTesto,
    this.sbloccoFattoTesto,
    this.onSblocca,
    this.sbloccaSemanticsLabel,
  });

  final String nome;

  /// Le iniziali nella sagoma; senza, la sagoma è nuda.
  final String? iniziali;

  /// Gli indici della tinta e della sagoma, dal chiamante.
  final int tinta;
  final int sagoma;

  /// Una data approssimativa («in aprile», «stasera»), già composta dal chiamante: mai un timestamp.
  final String? data;

  final BaStatoRigaBloccata stato;

  /// «Sblocca».
  final String sbloccaTesto;

  /// Lo stato mentre lo sblocco è in corso («Sblocco in corso»), senza contorno.
  /// Se manca, resta [sbloccaTesto].
  final String? sbloccoInCorsoTesto;

  /// Lo stato a sblocco fatto, già con il segno («✓ Sblocco fatto»), senza contorno.
  /// Se manca, la riga sbloccata non si disegna.
  final String? sbloccoFattoTesto;

  /// Nullo = l'azione è inattiva. Solo la riga bloccata ha l'azione.
  final VoidCallback? onSblocca;

  /// Se manca: [sbloccaTesto].
  final String? sbloccaSemanticsLabel;

  @override
  Widget build(BuildContext context) {
    if (stato == BaStatoRigaBloccata.sbloccata && sbloccoFattoTesto == null) return const SizedBox.shrink();
    final parola = switch (stato) {
      BaStatoRigaBloccata.bloccata => null,
      BaStatoRigaBloccata.sbloccoInCorso => sbloccoInCorsoTesto ?? sbloccaTesto,
      BaStatoRigaBloccata.sbloccata => sbloccoFattoTesto,
    };
    // Da `azioneSottoDa` (1,3) la voce sta sotto il nome in ogni riga; fino a 1,2 sta a destra.
    final sotto = BaScalaTokens.testo(context) >= BaPersoneTokens.azioneSottoDa;
    final identita = Row(
      children: [
        // La sagoma non ha semantica propria: la riga dice già il nome.
        ExcludeSemantics(
          child: BaDiametro(
            diametro: BaPresenzaTokens.minimo,
            child: BaPresenza(
              semanticsLabel: nome,
              indiceTinta: tinta,
              indiceSagoma: sagoma,
              iniziali: iniziali,
              bloccata: true,
            ),
          ),
        ),
        const SizedBox(width: BaSpazioTokens.m),
        Expanded(
          child: Semantics(
            container: true,
            label: [nome, ?data].join('. '),
            excludeSemantics: true,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(nome, style: BaTestoTokens.corpo.copyWith(color: BaColorTokens.testoPrimo)),
                if (data != null) ...[
                  const SizedBox(height: BaSpazioTokens.xxs),
                  Text(data!, style: BaTestoTokens.minore.copyWith(color: BaColorTokens.testoSecondo)),
                ],
              ],
            ),
          ),
        ),
      ],
    );
    final Widget voce = parola == null
        // container: l'azione è un nodo suo, anche se inattiva.
        ? Semantics(
            container: true,
            child: IntrinsicWidth(
              child: BaPillola(
                testo: sbloccaTesto,
                semanticsLabel: sbloccaSemanticsLabel ?? sbloccaTesto,
                variante: BaVariantePillola.spenta,
                onTap: onSblocca,
                allarga: false,
                altezzaMinima: BaControlloTokens.areaMinima,
              ),
            ),
          )
        // Una parola sola, senza contorno: lo stato di chi usa l'app (lo sblocco che ha chiesto), letto dallo
        // screen reader come testo.
        : Semantics(
            container: true,
            label: parola,
            excludeSemantics: true,
            child: Text(parola, style: BaTestoTokens.minore.copyWith(color: BaColorTokens.testoSecondo)),
          );
    return Container(
      constraints: const BoxConstraints(
        minHeight: BaControlloTokens.primario,
        minWidth: double.infinity,
      ),
      padding: const EdgeInsets.symmetric(vertical: BaSpazioTokens.m),
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: BaColorTokens.filettoDivisorio)),
      ),
      child: sotto
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [identita, const SizedBox(height: BaSpazioTokens.s), voce],
            )
          : Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [Expanded(child: identita), const SizedBox(width: BaSpazioTokens.m), voce],
            ),
    );
  }
}
