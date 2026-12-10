// La galleria delle autorizzazioni (task 039e, prototipo 037, D-056, D-058): `BaPaginaAutorizzazioni` (con e senza
// autorizzazione) e `BaConfermaRevoca` (come pagina e come foglio, con una frase di prova per la variante A e una
// per la B), su una schermata finta a 360 e a 744 dp, a testo 1,0 / 1,4 / 2,0.
// Strumento di sviluppo: testi fissi in italiano, presi dal 037 e dal prototipo, niente l10n (D-030). Solo token per
// colori, misure e durate.
//
// **La variante A o B della revoca da dentro un DEN è una decisione aperta** (A38, Andrea con lo sviluppo): il
// componente non sceglie, la frase la passa chi lo usa; qui ce ne sono due di prova. Nessun testo promette la
// cancellazione dei dati (testo da validare con il legale). I pulsanti non fanno altro che scrivere «Ultimo tocco».
import 'package:flutter/widgets.dart';

import '../design_system/conferma_revoca.dart';
import '../design_system/pagina_autorizzazioni.dart';
import '../design_system/tokens.dart';
import 'comuni.dart';

const double _telefono = 360;
const double _tablet = 744;
const double _testoNormale = 1.0;
const double _testoIntermedio = 1.4;
const double _testoGrande = BaScalaTokens.maxTesto;

/// L'altezza di una schermata finta: un telefono alto.
const double _altezzaSchermata = 640;

const _fraseA = 'Se stai parlando, scendi dal palco: la voce si ferma. Resti in ascolto.';
const _fraseB = 'Uscirai da questo DEN.';

class GalleriaAutorizzazioni extends StatefulWidget {
  const GalleriaAutorizzazioni({super.key});

  @override
  State<GalleriaAutorizzazioni> createState() => _GalleriaAutorizzazioniState();
}

class _GalleriaAutorizzazioniState extends State<GalleriaAutorizzazioni> {
  double _larghezza = _telefono;
  double _testo = _testoNormale;
  bool _riduciMovimento = false;
  bool _conAutorizzazione = true;
  bool _dopoRevoca = false;

  /// Che cosa ha toccato chi prova.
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
                Text('Autorizzazioni', style: BaTestoTokens.stanza),
                const SizedBox(height: BaSpazioTokens.s),
                Text(
                  'La pagina «Autorizzazioni» (V2, V3) e la conferma della revoca (R1, D1, D3), su schermate finte. Senza '
                  'autorizzazione: una frase e nessun tasto. La conferma ha un solo passo, con «Non ora» chiara e '
                  '«Revoca l\'autorizzazione» spenta (gerarchia invertita). La frase da dentro un DEN la passa chi usa il componente: A o B è una decisione '
                  'aperta (A38), qui ce n\'è una di prova ciascuna. Strumento di sviluppo: non fa parte dell\'app.',
                  style: BaTestoTokens.minore.copyWith(color: BaColorTokens.testoSecondo),
                ),
                const SizedBox(height: BaSpazioTokens.xxl),
                _comandi(),
                const SizedBox(height: BaSpazioTokens.xxl),
                _cornice(
                  'La pagina «Autorizzazioni» (${_conAutorizzazione ? 'V2, con' : 'V3, senza'} autorizzazione)',
                  base,
                  (_) => _pagina(),
                ),
                _cornice('La conferma come pagina (R1)', base, (_) => _confermaPagina()),
                _cornice('La conferma come foglio, da dentro un DEN: frase di prova A (D1)', base, (_) => _confermaFoglio(_fraseA),
                    altezza: 480),
                _cornice('La conferma come foglio, da dentro un DEN: frase di prova B (D3)', base, (_) => _confermaFoglio(_fraseB),
                    altezza: 480),
                Text('Ultimo tocco: $_ultimo', style: BaTestoTokens.minore.copyWith(color: BaColorTokens.testoTerzo)),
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
        galleriaInterruttore(
          'Con autorizzazione',
          _conAutorizzazione,
          () => setState(() => _conAutorizzazione = !_conAutorizzazione),
        ),
        galleriaInterruttore(
          'Dopo la revoca',
          _dopoRevoca,
          () => setState(() => _dopoRevoca = !_dopoRevoca),
        ),
      ],
    );
  }

  // ------------------------------------------------------------ le schermate

  Widget _cornice(String titolo, MediaQueryData base, WidgetBuilder figlio, {double altezza = _altezzaSchermata}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: BaSpazioTokens.xxl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          galleriaTitolo(titolo),
          Container(
            width: _larghezza,
            height: altezza,
            decoration: BoxDecoration(
              color: BaColorTokens.fondoApp,
              border: Border.all(color: BaColorTokens.filettoBase),
            ),
            child: MediaQuery(
              data: base.copyWith(
                size: Size(_larghezza, altezza),
                textScaler: TextScaler.linear(_testo),
                disableAnimations: _riduciMovimento,
              ),
              child: Builder(builder: figlio),
            ),
          ),
        ],
      ),
    );
  }

  Widget _titolo(String testo) => Text(testo, style: BaTestoTokens.stanza.copyWith(color: BaColorTokens.testoPrimo));

  Widget _pagina() {
    final dopo = _dopoRevoca ? 'Hai revocato l\'autorizzazione.' : null;
    final indietro = galleriaInterruttore('Indietro', false, () => setState(() => _ultimo = 'Indietro'));
    return _conAutorizzazione
        ? BaPaginaAutorizzazioni.con(
            titolo: _titolo('Autorizzazioni'),
            marcatore: 'Impostazioni · Privacy',
            rigaTitolo: 'Autorizzazione a parlare',
            riepilogo: 'Concessa il 12 novembre 2026, con il numero +39 ••• ••• 0000.',
            fraseAscolto: 'Se ascolti soltanto, non registriamo niente.',
            fraseRegistrazione: 'La registrazione e la trascrizione esistono solo quando parli.',
            revocaTesto: 'Revoca',
            onRevoca: () => setState(() => _ultimo = 'Revoca'),
            fraseDopoRevoca: dopo,
            azioniInPiu: [indietro],
          )
        : BaPaginaAutorizzazioni.senza(
            titolo: _titolo('Autorizzazioni'),
            marcatore: 'Impostazioni · Privacy',
            rigaTitolo: 'Autorizzazione a parlare',
            riepilogo: 'Non l\'hai data. La dai quando vuoi parlare.',
            fraseAscolto: 'Se ascolti soltanto, non registriamo niente.',
            fraseDopoRevoca: dopo,
            azioniInPiu: [indietro],
          );
  }

  Widget _confermaPagina() => BaConfermaRevoca.pagina(
        titolo: _titolo('Revocare l\'autorizzazione?'),
        paragrafi: const [
          'Non potrai più parlare finché non dai di nuovo l\'autorizzazione.',
          'Quello che hai già detto resta fino a quando è stato elaborato per la moderazione, poi si cancella.',
        ],
        paragrafiMinori: const ['Per riaverla rifai il passaggio completo: numero, codice e consenso.'],
        revocaTesto: 'Revoca l\'autorizzazione',
        nonOraTesto: 'Non ora',
        onRevoca: () => setState(() => _ultimo = 'Revoca l\'autorizzazione (pagina)'),
        onNonOra: () => setState(() => _ultimo = 'Non ora (pagina)'),
      );

  Widget _confermaFoglio(String fraseDaDentro) => Align(
        alignment: Alignment.bottomCenter,
        child: BaConfermaRevoca.foglio(
          titoloFoglio: 'Revocare l\'autorizzazione?',
          paragrafi: const ['Non potrai più parlare finché non dai di nuovo l\'autorizzazione.'],
          fraseDaDentro: fraseDaDentro,
          paragrafiMinori: const [
            'Quello che hai già detto resta fino a quando è stato elaborato per la moderazione, poi si cancella.',
          ],
          revocaTesto: 'Revoca l\'autorizzazione',
          nonOraTesto: 'Non ora',
          onRevoca: () => setState(() => _ultimo = 'Revoca l\'autorizzazione (foglio)'),
          onNonOra: () => setState(() => _ultimo = 'Non ora (foglio)'),
        ),
      );
}
