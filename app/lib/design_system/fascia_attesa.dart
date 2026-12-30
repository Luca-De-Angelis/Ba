// BaFasciaAttesa: il sotto-DEN d'attesa (Inventario C4, W2): un gruppo di chi
// aspetta nella stessa coda, fino a 8, che NON è il palco. Presenze piccole, una
// frase («Ti sente il gruppo. Il palco non ti sente.», 058: dice chi ti sente) e, solo per
// chi ha la capacità, «Lascia il gruppo».
//
// **Le presenze non portano numeri né segni:** sono sagome, senza iniziali, e per
// lo screen reader non esistono (la frase dice a chi parlo). Non si conta chi
// c'è e non si mostra il conteggio.
//
// **«Lascia il gruppo» c'è solo se c'è `onLascia`.** Senza, la riga non esiste:
// nessuna etichetta, nessuno spazio vuoto, nessuna traccia — chi non ha la
// capacità non sa che esiste.
//
// Bordo e raggio sono quelli della fascia «chi mi sente» (`BaAscoltoTokens`:
// «parlo al mio gruppo»). Le sagome si disegnano qui, in un widget privato,
// come fa BaPubblico (non si tocca BaPubblico); la duplicazione si può
// unificare in un task di rifinitura (segnalata nel report del task 022).
//
// Importa solo widgets.dart: nessuna eccezione.
import 'package:flutter/widgets.dart';

import 'sagoma.dart';
import 'tokens.dart';
import 'touchable.dart';

// A169, decisione 057 (D-072): a telefono basso, con la fascia e il testo grande, la stanza non regge un titolo a due
// righe. Le due soglie sono **costanti locali, non token**: Design propone `BaScalaTokens.titoloUnaRigaConFasciaDa`
// (aperte.md). Il 1,8 coincide con `BaScalaTokens.iconaInfoGrandeDa` ma è un'altra decisione.
const double _altezzaSottoCuiUnaRiga = 700; // A169, decisione 057: altezza dell'area dell'app, in dp
const double _scalaDaCuiUnaRiga = 1.8; // A169, decisione 057: scala del testo

/// Vero se la stanza con la fascia «chi mi sente» visibile sta stretta (A169, decisione 057): altezza dell'area
/// dell'app (`MediaQuery.sizeOf(context).height`) **sotto 700 dp** e testo **da 1,8**. Allora il titolo del DEN va su
/// **una riga con i puntini** (`BaIntestazione.unaRiga`; lo screen reader legge il nome intero). **Il margine di 4 dp**
/// fra la fascia e le azioni **è stato tolto dal 058** (restano 8, `BaSpazioTokens.s`). Senza fascia, sopra 700 dp o
/// sotto 1,8 non cambia niente.
bool titoloUnaRigaConFascia(BuildContext context, {required bool fascia}) =>
    fascia &&
    MediaQuery.sizeOf(context).height < _altezzaSottoCuiUnaRiga &&
    BaScalaTokens.testo(context) >= _scalaDaCuiUnaRiga;

class BaFasciaAttesa extends StatelessWidget {
  const BaFasciaAttesa({
    super.key,
    required this.conteggio,
    required this.tinte,
    required this.sagome,
    required this.frase,
    this.lasciaTesto,
    this.onLascia,
    this.lasciaSemanticsLabel,
    this.fraseBreve,
    this.etichetta,
  })  : assert(conteggio >= 1 && conteggio <= BaCodaTokens.gruppoMax,
            'il gruppo d\'attesa è di 1–8 persone'),
        assert((lasciaTesto == null) == (onLascia == null),
            '«Lascia il gruppo» vuole il testo e la callback insieme, o nessuno dei due');

  /// Quante persone ci sono (da 1 a `BaCodaTokens.gruppoMax`, 8). Disegna
  /// altrettante sagome; non si mostra mai come numero.
  final int conteggio;

  /// Indici nel mazzo di `BaTintaTokens` e di `BaSagomaTokens`, uno per
  /// sagoma, dal chiamante (si ricomincia da capo se sono meno).
  final List<int> tinte;
  final List<int> sagome;

  /// La frase, già tradotta.
  final String frase;

  /// «Lascia il gruppo»: testo e callback, o nessuno dei due. Senza, la riga non
  /// c'è.
  final String? lasciaTesto;
  final VoidCallback? onLascia;

  /// Se manca: [lasciaTesto].
  final String? lasciaSemanticsLabel;

  /// La fascia **compatta** (054c, stanza da testo 1,3): una sola riga di parole, a taglia azione, alta quanto il minimo
  /// (`BaAscoltoTokens.altezzaMinima`, 72); senza sagome. Il testo è la prima riga della frase; la seconda **cede al nome
  /// per lo screen reader**, che resta la [frase] intera. Nulla = la fascia di sempre.
  final String? fraseBreve;

  /// Il nome per lo screen reader della fascia **compatta** (058): la frase intera, con la seconda frase («Ti sente il
  /// gruppo di chi aspetta. Il palco non ti sente.»). Se manca, è [frase].
  final String? etichetta;

  @override
  Widget build(BuildContext context) {
    final n = conteggio.clamp(1, BaCodaTokens.gruppoMax);
    final breve = fraseBreve;
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(BaAscoltoTokens.raggio),
        border: Border.all(
          color: BaColorTokens.ascoltoGruppoBordo,
          width: BaAscoltoTokens.spessore,
        ),
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          minHeight: BaAscoltoTokens.altezzaMinima,
          minWidth: double.infinity,
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: BaSpazioTokens.md,
            vertical: BaSpazioTokens.m,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              if (breve != null)
                // Compatta: una riga di parole; la frase intera è il nome per lo screen reader.
                Semantics(
                  label: etichetta ?? frase,
                  excludeSemantics: true,
                  child: Text(breve, style: BaTestoTokens.azione.copyWith(color: BaColorTokens.testoPrimo)),
                )
              else ...[
                // Le persone non si leggono: la frase dice a chi parlo.
                ExcludeSemantics(
                  child: Wrap(
                    spacing: BaCodaTokens.gruppoPresenzaGap,
                    runSpacing: BaCodaTokens.gruppoPresenzaGap,
                    children: [
                      for (var i = 0; i < n; i++)
                        BaSagoma(tinta: tinte[i % tinte.length], sagoma: sagome[i % sagome.length], lato: BaCodaTokens.gruppoPresenzaLato),
                    ],
                  ),
                ),
                const SizedBox(height: BaSpazioTokens.s),
                Text(frase, style: BaTestoTokens.minore.copyWith(color: BaColorTokens.testoPrimo)),
              ],
              if (onLascia != null)
                Align(
                  alignment: Alignment.centerLeft,
                  child: BaTouchable(
                    semanticsLabel: lasciaSemanticsLabel ?? lasciaTesto!,
                    onTap: onLascia,
                    raggio: BaRaggioTokens.pillola,
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(minHeight: BaControlloTokens.areaMinima),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        widthFactor: 1,
                        child: Text(
                          lasciaTesto!,
                          style: BaTestoTokens.azione.copyWith(color: BaColorTokens.testoSecondo),
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
