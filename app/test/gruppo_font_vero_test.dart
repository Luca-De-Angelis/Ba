// Le prove con il font vero (Instrument Sans caricato con `FontLoader`).
//
// Un gruppo a parte (task 038d): il font caricato resta nel processo per tutti i test che girano dopo,
// e i test che misurano con il carattere di prova (che non va a capo come quello vero) non devono
// vederlo. I gruppi degli altri file non lo caricano. Come gli altri gruppi, ogni file sta in `moduli/`.
import 'package:flutter_test/flutter_test.dart';

import 'moduli/galleria_stato_font_vero.dart' as galleria_stato_font_vero;
import 'moduli/misure_font_vero.dart' as misure_font_vero;
import 'moduli/riga_impostazione_stato.dart' as riga_impostazione_stato;

void main() {
  group('galleria_stato_font_vero_test', galleria_stato_font_vero.main);
  group('misure_font_vero_test', misure_font_vero.main);
  group('riga_impostazione_stato_test', riga_impostazione_stato.main);
}
