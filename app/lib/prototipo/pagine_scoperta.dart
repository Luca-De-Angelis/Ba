// Le pagine della scoperta (task 024d, prototipo 031): «Temi» e «Lingue dei DEN», due pagine con la
// stessa forma (una frase e una scelta di chip), che decidono che cosa compare in «Proposti per te».
// Nello stile Sipario di «Io» (060c): righe a tutta larghezza al posto dei chip, titolo 24, «Chiudi» a filetto. Scegliere o togliere un chip cambia subito le proposte.
//
// Le liste sono **di prova** (proposta di Luca, D-055): Cucina, Musica, Notte, Sport; italiano, inglese,
// tedesco. La pagina «Lingue dei DEN» non è disegnata nel 031 (nota per il design in `aperte.md`); si
// chiama così e non «Lingue» perché nelle impostazioni c'è già «Lingua», quella dell'app.
import 'package:flutter/widgets.dart';

import '../design_system/campo_testo.dart';
import 'icone_temi.dart';
import 'pagina_ingresso.dart';
import 'pagina_io.dart';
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
    return PaginaIo(
      nome: lingue ? T.lingueTitolo : T.temiTitolo,
      titolo: lingue ? T.lingueTitolo : T.temiTitolo,
      corpo: [
        Frase(lingue ? T.lingueFrase060 : T.temiFrase),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final v in voci)
              RigaSceltaIo(
                testo: lingue ? conMaiuscola(v) : v,
                icona: lingue ? null : iconaDelTema(v),
                scelto: scelti.contains(v),
                parolaScelto: T.scelto,
                onTap: () => lingue ? stato.scegliLingua(v) : stato.scegliTema(v),
              ),
          ],
        ),
        const Frase(T.scelteValgonoSubito, piccola: true),
      ],
      azioni: [SecondarioIngresso(testo: T.chiudi, semanticsLabel: T.chiudi, onTap: stato.indietro)],
    );
  }
}

/// «Zona abituale» (task 024e, 031 Z4): una zona, a livello di città o quartiere, mai un indirizzo. Una ricerca e tre
/// zone di prova (Milano nord, Milano sud, Monza), a scelta singola (bordo spesso e cerchio pieno, non solo il
/// colore). Come «Temi», la scelta vale subito, e lo dice una frase (038: nessun «Salva» né «Non ora»); «Chiudi» ancorato.
class PaginaZona extends StatefulWidget {
  const PaginaZona({super.key});

  @override
  State<PaginaZona> createState() => _PaginaZonaState();
}

class _PaginaZonaState extends State<PaginaZona> {
  final TextEditingController _ricerca = TextEditingController();

  @override
  void dispose() {
    _ricerca.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final stato = ProtoScope.of(context);
    final cerca = _ricerca.text.trim().toLowerCase();
    final zone = [for (final z in T.zoneScelta) if (cerca.isEmpty || z.toLowerCase().contains(cerca)) z];
    return PaginaIo(
      nome: T.zonaAbituale,
      titolo: T.zonaAbituale,
      corpo: [
        BaCampoTesto(
          controller: _ricerca,
          etichetta: T.cerca,
          segnaposto: T.zonaSegnaposto,
          onChanged: (_) => setState(() {}),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final z in zone)
              RigaSceltaIo(testo: z, scelto: stato.zona == z, parolaScelto: T.scelto, onTap: () => stato.scegliZona(z)),
          ],
        ),
        const Frase(T.zonaFrase, piccola: true),
      ],
      azioni: [SecondarioIngresso(testo: T.chiudi, semanticsLabel: T.chiudi, onTap: stato.indietro)],
    );
  }
}
