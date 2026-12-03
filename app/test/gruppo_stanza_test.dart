// la stanza: palco, presenze, glifi, intestazione e le forme.
//
// Un gruppo di file di test eseguito come un file solo (task 038d): ogni file dentro `moduli/` è un
// test come gli altri (stesso nome, stessi `expect`), ma la suite lo carica una volta sola con i suoi vicini,
// perché il costo di avvio e compilazione di ogni file (circa 1 s, in serie) pesava più dei test.
// Un file nuovo con il suffisso `_test.dart` resta un file a sé; per metterlo in un gruppo si porta in `moduli/`
// (senza il suffisso) e si aggiunge qui.
import 'package:flutter_test/flutter_test.dart';

import 'moduli/alone.dart' as alone;
import 'moduli/anello.dart' as anello;
import 'moduli/anteprima_disposizioni.dart' as anteprima_disposizioni;
import 'moduli/avviso_turno.dart' as avviso_turno;
import 'moduli/azioni_in_coppia.dart' as azioni_in_coppia;
import 'moduli/banda_posto.dart' as banda_posto;
import 'moduli/code_attesa.dart' as code_attesa;
import 'moduli/fascia_attesa.dart' as fascia_attesa;
import 'moduli/fascia_coda.dart' as fascia_coda;
import 'moduli/glifo.dart' as glifo;
import 'moduli/glifo_livello.dart' as glifo_livello;
import 'moduli/intestazione.dart' as intestazione;
import 'moduli/l10n_palco.dart' as l10n_palco;
import 'moduli/marcatore.dart' as marcatore;
import 'moduli/messaggio.dart' as messaggio;
import 'moduli/palco.dart' as palco;
import 'moduli/presenza.dart' as presenza;
import 'moduli/presenza_glifi.dart' as presenza_glifi;
import 'moduli/pubblico.dart' as pubblico;
import 'moduli/ritratto.dart' as ritratto;
import 'moduli/sagoma.dart' as sagoma;
import 'moduli/segno_errore.dart' as segno_errore;
import 'moduli/tratteggio.dart' as tratteggio;

void main() {
  group('alone_test', alone.main);
  group('anello_test', anello.main);
  group('anteprima_disposizioni_test', anteprima_disposizioni.main);
  group('avviso_turno_test', avviso_turno.main);
  group('azioni_in_coppia_test', azioni_in_coppia.main);
  group('banda_posto_test', banda_posto.main);
  group('code_attesa_test', code_attesa.main);
  group('fascia_attesa_test', fascia_attesa.main);
  group('fascia_coda_test', fascia_coda.main);
  group('glifo_test', glifo.main);
  group('glifo_livello_test', glifo_livello.main);
  group('intestazione_test', intestazione.main);
  group('l10n_palco_test', l10n_palco.main);
  group('marcatore_test', marcatore.main);
  group('messaggio_test', messaggio.main);
  group('palco_test', palco.main);
  group('presenza_test', presenza.main);
  group('presenza_glifi_test', presenza_glifi.main);
  group('pubblico_test', pubblico.main);
  group('ritratto_test', ritratto.main);
  group('sagoma_test', sagoma.main);
  group('segno_errore_test', segno_errore.main);
  group('tratteggio_test', tratteggio.main);
}
