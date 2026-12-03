// i fogli, i passi, i controlli e la barra.
//
// Un gruppo di file di test eseguito come un file solo (task 038d): ogni file dentro `moduli/` è un
// test come gli altri (stesso nome, stessi `expect`), ma la suite lo carica una volta sola con i suoi vicini,
// perché il costo di avvio e compilazione di ogni file (circa 1 s, in serie) pesava più dei test.
// Un file nuovo con il suffisso `_test.dart` resta un file a sé; per metterlo in un gruppo si porta in `moduli/`
// (senza il suffisso) e si aggiunge qui.
import 'package:flutter_test/flutter_test.dart';

import 'moduli/barra_azioni.dart' as barra_azioni;
import 'moduli/barra_azioni_in_altro.dart' as barra_azioni_in_altro;
import 'moduli/campo_codice.dart' as campo_codice;
import 'moduli/campo_testo.dart' as campo_testo;
import 'moduli/chip_scelta.dart' as chip_scelta;
import 'moduli/conferma_revoca.dart' as conferma_revoca;
import 'moduli/fogli_coda.dart' as fogli_coda;
import 'moduli/foglio.dart' as foglio;
import 'moduli/foglio_gestisci.dart' as foglio_gestisci;
import 'moduli/foglio_invito.dart' as foglio_invito;
import 'moduli/foglio_passi.dart' as foglio_passi;
import 'moduli/galleria_autorizzazioni.dart' as galleria_autorizzazioni;
import 'moduli/pagina_autorizzazioni.dart' as pagina_autorizzazioni;
import 'moduli/passi_creazione.dart' as passi_creazione;
import 'moduli/passi_partecipante.dart' as passi_partecipante;
import 'moduli/pillola.dart' as pillola;
import 'moduli/richiesta_permesso.dart' as richiesta_permesso;
import 'moduli/touchable.dart' as touchable;

void main() {
  group('barra_azioni_test', barra_azioni.main);
  group('barra_azioni_in_altro_test', barra_azioni_in_altro.main);
  group('campo_codice_test', campo_codice.main);
  group('campo_testo_test', campo_testo.main);
  group('chip_scelta_test', chip_scelta.main);
  group('conferma_revoca_test', conferma_revoca.main);
  group('fogli_coda_test', fogli_coda.main);
  group('foglio_test', foglio.main);
  group('foglio_gestisci_test', foglio_gestisci.main);
  group('foglio_invito_test', foglio_invito.main);
  group('foglio_passi_test', foglio_passi.main);
  group('galleria_autorizzazioni_test', galleria_autorizzazioni.main);
  group('pagina_autorizzazioni_test', pagina_autorizzazioni.main);
  group('passi_creazione_test', passi_creazione.main);
  group('passi_partecipante_test', passi_partecipante.main);
  group('pillola_test', pillola.main);
  group('richiesta_permesso_test', richiesta_permesso.main);
  group('touchable_test', touchable.main);
}
