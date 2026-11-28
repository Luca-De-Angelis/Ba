// Le pagine della scoperta (task 024d, prototipo 031): «Temi» e «Lingue dei DEN», due pagine con la
// stessa forma (una frase e una scelta di chip), che decidono che cosa compare in «Proposti per te».
// Titolo a 22 (sono flussi), «Indietro» ancorato. Scegliere o togliere un chip cambia subito le proposte.
//
// Le liste sono **di prova** (proposta di Luca, D-055): Cucina, Musica, Notte, Sport; italiano, inglese,
// tedesco. La pagina «Lingue dei DEN» non è disegnata nel 031 (nota per il design in `aperte.md`); si
// chiama così e non «Lingue» perché nelle impostazioni c'è già «Lingua», quella dell'app.
import 'package:flutter/widgets.dart';

import '../design_system/chip_scelta.dart';
import '../design_system/pillola.dart';
import '../design_system/tokens.dart';
import 'pagina_base.dart';
import 'stato.dart';
import 'testi.dart';
import 'util.dart';

/// «Italiano», «Inglese»: la lingua di un DEN con la maiuscola.
String conMaiuscola(String s) => s.isEmpty ? s : s[0].toUpperCase() + s.substring(1);

class PaginaScelta extends StatelessWidget {
  const PaginaScelta({super.key, required this.lingue});

  /// Vero: «Lingue dei DEN»; falso: «Temi».
  final bool lingue;

  @override
  Widget build(BuildContext context) {
    final stato = ProtoScope.of(context);
    final voci = lingue ? T.lingueScelta : T.temiScelta;
    final scelti = lingue ? stato.lingue : stato.temi;
    return PaginaProto(
      nome: lingue ? T.lingueTitolo : T.temiTitolo,
      titolo: lingue ? T.lingueTitolo : T.temiTitolo,
      corpo: [
        Frase(lingue ? T.lingueFrase : T.temiFrase),
        Wrap(
          spacing: BaControlloTokens.gapCoppia,
          runSpacing: BaControlloTokens.gapCoppia,
          children: [
            for (final v in voci)
              BaChipScelta(
                testo: lingue ? conMaiuscola(v) : v,
                scelto: scelti.contains(v),
                onTap: () => lingue ? stato.scegliLingua(v) : stato.scegliTema(v),
              ),
          ],
        ),
      ],
      azioni: [pillola(T.indietro, stato.indietro, variante: BaVariantePillola.spenta)],
    );
  }
}
