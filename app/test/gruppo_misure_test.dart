// I token, le traduzioni, il movimento e lo strumento del prototipo.
//
// Un gruppo di file di test eseguito come un file solo (task 038d): ogni file dentro `moduli/` è un
// test come gli altri (stesso nome, stessi `expect`), ma la suite lo carica una volta sola con i suoi vicini,
// perché il costo di avvio e compilazione di ogni file (circa 1 s, in serie) pesava più dei test.
// Un file nuovo con il suffisso `_test.dart` resta un file a sé; per metterlo in un gruppo si porta in `moduli/`
// (senza il suffisso) e si aggiunge qui.
import 'package:flutter_test/flutter_test.dart';

import 'moduli/genere.dart' as genere;
import 'moduli/movimento.dart' as movimento;
import 'moduli/prototipo_strumento.dart' as prototipo_strumento;
import 'moduli/revisione_traduzioni.dart' as revisione_traduzioni;
import 'moduli/tokens.dart' as tokens;

void main() {
  group('genere_test', genere.main);
  group('movimento_test', movimento.main);
  group('prototipo_strumento_test', prototipo_strumento.main);
  group('revisione_traduzioni_test', revisione_traduzioni.main);
  group('tokens_test', tokens.main);
}
