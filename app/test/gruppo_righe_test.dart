// le righe: persone, DEN, impostazioni, consenso, scheda e aggancio.
//
// Un gruppo di file di test eseguito come un file solo (task 038d): ogni file dentro `moduli/` è un
// test come gli altri (stesso nome, stessi `expect`), ma la suite lo carica una volta sola con i suoi vicini,
// perché il costo di avvio e compilazione di ogni file (circa 1 s, in serie) pesava più dei test.
// Un file nuovo con il suffisso `_test.dart` resta un file a sé; per metterlo in un gruppo si porta in `moduli/`
// (senza il suffisso) e si aggiunge qui.
import 'package:flutter_test/flutter_test.dart';

import 'moduli/interruttore_riga.dart' as interruttore_riga;
import 'moduli/punto_aggancio.dart' as punto_aggancio;
import 'moduli/ricerca_persone.dart' as ricerca_persone;
import 'moduli/riga_bloccata.dart' as riga_bloccata;
import 'moduli/riga_coda.dart' as riga_coda;
import 'moduli/riga_consenso.dart' as riga_consenso;
import 'moduli/riga_den.dart' as riga_den;
import 'moduli/riga_impostazione.dart' as riga_impostazione;
import 'moduli/riga_persona.dart' as riga_persona;
import 'moduli/riga_persona_persone.dart' as riga_persona_persone;
import 'moduli/riga_stato.dart' as riga_stato;
import 'moduli/riga_valore.dart' as riga_valore;
import 'moduli/scelta_den.dart' as scelta_den;
import 'moduli/scheda_persona.dart' as scheda_persona;
import 'moduli/schermata_copertura.dart' as schermata_copertura;
import 'moduli/scoperta.dart' as scoperta;
import 'moduli/selettore_persone.dart' as selettore_persone;

void main() {
  group('interruttore_riga_test', interruttore_riga.main);
  group('punto_aggancio_test', punto_aggancio.main);
  group('ricerca_persone_test', ricerca_persone.main);
  group('riga_bloccata_test', riga_bloccata.main);
  group('riga_coda_test', riga_coda.main);
  group('riga_consenso_test', riga_consenso.main);
  group('riga_den_test', riga_den.main);
  group('riga_impostazione_test', riga_impostazione.main);
  group('riga_persona_test', riga_persona.main);
  group('riga_persona_persone_test', riga_persona_persone.main);
  group('riga_stato_test', riga_stato.main);
  group('riga_valore_test', riga_valore.main);
  group('scelta_den_test', scelta_den.main);
  group('scheda_persona_test', scheda_persona.main);
  group('schermata_copertura_test', schermata_copertura.main);
  group('scoperta_test', scoperta.main);
  group('selettore_persone_test', selettore_persone.main);
}
