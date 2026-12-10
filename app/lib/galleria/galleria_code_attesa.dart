// La galleria di code e attese (task 039c, prototipo 039, D-060): lo stato «In coda» / «In attesa» nella
// stanza, «Le tue code e attese» e l'avviso «tocca a te» / «c'è qualcuno».
// Strumento di sviluppo: testi fissi in italiano, presi dal prototipo, niente l10n (D-030). Solo token per
// colori, misure e durate; 360 e 744 sono i dispositivi di riferimento (D-022, D-027) e 1,0, 1,4 e 2,0 i
// testi di sistema da provare.
//
// **L'avviso (N1–N5) è una superficie di sistema.** L'isola dinamica iOS, la notifica espansa Android e
// l'attività iOS a schermo bloccato non le crea l'app Flutter, e il prototipo non manda notifiche vere:
// qui si vede soltanto la struttura (`BaAvvisoTurno`: icona, titolo, frase, «Entra» chiara e l'uscita spenta), nei
// due casi, coda e attesa. I raggi delle superfici sono dell'OS. «Entra» è chiara solo dove l'interfaccia è nostra
// (046): dove l'OS disegna i pulsanti (Android, azioni standard) non si può.
//
// Nessun nome di persona, nessuna posizione («2°»), nessun conteggio di posti («8/11»), nessun numero
// massimo di code, nessun conto alla rovescia (D-059, D-060).
import 'package:flutter/widgets.dart';

import '../design_system/avviso_turno.dart';
import '../design_system/fascia_coda.dart';
import '../design_system/riga_coda.dart';
import '../design_system/tokens.dart';
import 'comuni.dart';

const double _telefono = 360;
const double _tablet = 744;
const double _testoNormale = 1.0;
const double _testoIntermedio = 1.4;
const double _testoGrande = BaScalaTokens.maxTesto;

/// L'altezza della schermata finta: un telefono alto.
const double _altezzaSchermata = 760;

class GalleriaCodeAttesa extends StatefulWidget {
  const GalleriaCodeAttesa({super.key});

  @override
  State<GalleriaCodeAttesa> createState() => _GalleriaCodeAttesaState();
}

class _GalleriaCodeAttesaState extends State<GalleriaCodeAttesa> {
  double _larghezza = _telefono;
  double _testo = _testoNormale;
  bool _riduciMovimento = false;

  /// Che cosa ha toccato chi prova: i pulsanti non fanno altro che dirlo.
  String _ultimo = 'Nessun tocco';

  String get _etichettaTesto => switch (_testo) {
        _testoNormale => '1,0',
        _testoIntermedio => '1,4',
        _ => '2,0',
      };

  @override
  Widget build(BuildContext context) {
    final base = MediaQuery.of(context);
    return ColoredBox(
      color: BaColorTokens.fondoApp,
      child: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(BaSpazioTokens.l),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Code e attese', style: BaTestoTokens.stanza),
                const SizedBox(height: BaSpazioTokens.s),
                Text(
                  'Lo stato di chi aspetta, «Le tue code e attese» e l\'avviso, su una schermata finta. «In coda» è per un DEN '
                  'pieno, «In attesa» per un DEN vuoto. L\'avviso è una superficie di sistema (isola, notifica, attività '
                  'bloccata): qui c\'è solo la sua struttura. Nessun nome, nessuna posizione, nessun conteggio. Strumento di '
                  'sviluppo: non fa parte dell\'app.',
                  style: BaTestoTokens.minore.copyWith(color: BaColorTokens.testoSecondo),
                ),
                const SizedBox(height: BaSpazioTokens.xxl),
                _comandi(),
                const SizedBox(height: BaSpazioTokens.xxl),
                Container(
                  width: _larghezza,
                  height: _altezzaSchermata,
                  decoration: BoxDecoration(
                    color: BaColorTokens.fondoApp,
                    border: Border.all(color: BaColorTokens.filettoBase),
                  ),
                  child: MediaQuery(
                    data: base.copyWith(
                      size: Size(_larghezza, _altezzaSchermata),
                      textScaler: TextScaler.linear(_testo),
                      disableAnimations: _riduciMovimento,
                    ),
                    child: Builder(builder: _schermata),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _comandi() {
    return Wrap(
      spacing: BaControlloTokens.gapCoppia,
      runSpacing: BaControlloTokens.gapCoppia,
      children: [
        galleriaInterruttore(
          'Larghezza ${_larghezza.toInt()}',
          _larghezza == _tablet,
          () => setState(() => _larghezza = _larghezza == _telefono ? _tablet : _telefono),
        ),
        galleriaInterruttore(
          'Testo $_etichettaTesto',
          _testo != _testoNormale,
          () => setState(() => _testo = switch (_testo) {
                _testoNormale => _testoIntermedio,
                _testoIntermedio => _testoGrande,
                _ => _testoNormale,
              }),
        ),
        galleriaInterruttore(
          'Riduci movimento',
          _riduciMovimento,
          () => setState(() => _riduciMovimento = !_riduciMovimento),
        ),
      ],
    );
  }

  // ------------------------------------------------------------ la schermata

  Widget _schermata(BuildContext contesto) {
    final margine = BaLayoutTokens.margine(_larghezza);
    const gap = BaSpazioTokens.l;
    return SingleChildScrollView(
      padding: EdgeInsets.all(margine),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          galleriaTitolo('Lo stato nella stanza (A3)'),
          _etichetta('un DEN vuoto: «In attesa»'),
          const BaFasciaCoda(stato: 'In attesa', frase: 'Ti avvisiamo quando arriva qualcuno.'),
          _etichetta('un DEN pieno: «In coda»'),
          const BaFasciaCoda(stato: 'In coda', frase: 'Ti avvisiamo quando tocca a te. Intanto puoi fare altro.'),
          const SizedBox(height: gap),
          galleriaTitolo('Le tue code e attese (K1)'),
          BaRigaCoda(
            nome: 'Tavolo lungo',
            stato: 'In coda · entri a microfono spento',
            uscitaTesto: 'Esci dalla coda',
            uscitaSemanticsLabel: 'Esci dalla coda, Tavolo lungo',
            onEsci: () => setState(() => _ultimo = 'Esci dalla coda, Tavolo lungo'),
          ),
          BaRigaCoda(
            nome: 'Radio insonni',
            stato: 'In attesa · ti avvisiamo quando arriva qualcuno',
            uscitaTesto: 'Esci dall’attesa',
            uscitaSemanticsLabel: 'Esci dall’attesa, Radio insonni',
            onEsci: () => setState(() => _ultimo = 'Esci dall’attesa, Radio insonni'),
          ),
          const SizedBox(height: gap),
          galleriaTitolo('L\'avviso: tocca a te (N1, N3, N5)'),
          _etichetta('coda: un posto si è liberato, il tempo è una frase ferma'),
          BaAvvisoTurno(
            etichetta: 'BA · in coda',
            titolo: 'Tavolo lungo',
            frase: 'Si è liberato un posto in Tavolo lungo',
            tempo: 'Hai pochi secondi per entrare.',
            entraTesto: 'Entra',
            onEntra: () => setState(() => _ultimo = 'Entra (coda)'),
            uscitaTesto: 'Esci dalla coda',
            onEsci: () => setState(() => _ultimo = 'Esci dalla coda (avviso)'),
          ),
          const SizedBox(height: gap),
          galleriaTitolo('L\'avviso: c\'è qualcuno (N2, N4)'),
          _etichetta('attesa: nessuna finestra e nessun turno'),
          BaAvvisoTurno(
            etichetta: 'BA · in attesa',
            titolo: 'Radio insonni',
            frase: 'C’è qualcuno in Radio insonni',
            entraTesto: 'Entra',
            onEntra: () => setState(() => _ultimo = 'Entra (attesa)'),
            uscitaTesto: 'Esci dall’attesa',
            onEsci: () => setState(() => _ultimo = 'Esci dall’attesa (avviso)'),
          ),
          const SizedBox(height: gap),
          _etichetta('Entri a microfono spento. Nessun nome e nessuna posizione.'),
          _etichetta('Ultimo tocco: $_ultimo'),
        ],
      ),
    );
  }

  Widget _etichetta(String testo) => Padding(
        padding: const EdgeInsets.only(bottom: BaSpazioTokens.xs, top: BaSpazioTokens.s),
        child: Text(testo, style: BaTestoTokens.minore.copyWith(color: BaColorTokens.testoTerzo)),
      );
}
