// La galleria di BaPalco (task 011): una stanza finta, con intestazione, il
// palco in un Expanded e una riga sotto. Strumento di sviluppo: i comandi e le
// scritte della stanza sono fissi; i testi del palco (invito, etichette) si
// compongono con le chiavi ARB, così si vedono nelle cinque lingue.
//
// Con 1 persona e testo normale si vede la stanza vuota con una persona a 208 dp.
import 'package:flutter/widgets.dart';

import '../design_system/barra_azioni.dart';
import '../design_system/fascia_attesa.dart';
import '../design_system/foglio.dart';
import '../design_system/icone.dart';
import '../design_system/intestazione.dart';
import '../design_system/palco.dart';
import '../design_system/palco/disposizione.dart';
import '../design_system/pillola.dart';
import '../design_system/pubblico.dart';
import '../design_system/scheda_den.dart';
import '../design_system/scheda_persona.dart';
import '../design_system/tokens.dart';
import '../l10n/app_localizations.dart';
import 'comuni.dart';
import 'galleria_navigator.dart';

/// I due dispositivi di riferimento (D-022, D-027).
const double _telefono = 360;
const double _tablet = 744;

/// Le altezze della stanza finta, dalla più alta: per far cedere il palco
/// senza ridimensionare la finestra. Dati di prova, non misure di design.
/// Scelte per il caso del testo 2,0 con otto persone: intestazione, indicatore,
/// pubblico e barra delle azioni (task 020) prendono circa 700 dp (nei test, con
/// il font di prova, più largo di quello vero: con quello vero il palco ha più
/// spazio) e il diametro scende per gradi senza mai sfiorare (88, 81, 70, 59 nei
/// test). Task 032: con le secondarie a 14 la barra è più bassa e le altezze di
/// prima (1060 … 910) non facevano più scendere il palco per gradi: ora sono
/// 960 … 860, poi 940 … 840 (task 040c: il titolo si ferma a 1,6 e l'intestazione è più bassa a 2,0). Più in basso il palco avrebbe meno dei 150 dp che servono a otto
/// presenze al minimo e uscirebbe sull'intestazione (`sfora`).
///
/// Dal 055c, da testo 1,3 la stanza finta è **compatta** come quella vera (054c, D-068:
/// `stanzaCompatta`): titolo senza marcatore, una riga di informazioni al posto del
/// pubblico, fascia «chi mi sente» in una riga. A 2,0 la compatta sta anche nei due
/// telefoni bassi, in coda alla lista: 667 (375 × 667) e 640 (360 × 640), con 8
/// persone e con o senza fascia. Le quattro altezze di prima non cambiano.
const List<double> _altezze = [940, 900, 870, 840, 667, 640];

/// I due testi del testo di sistema da provare (C6: oltre 2,0 non si scala).
const double _testoNormale = 1.0;
const double _testoGrande = BaScalaTokens.maxTesto;

const List<String> _nomi = [
  'Marta B.', 'Luca D.', 'Giulia T.', 'Anna V.', 'Sara P.', 'Elena C.', 'Dario N.', 'Fabio M.', //
];

const List<Locale> _lingue = [
  Locale('it'), Locale('en'), Locale('fr'), Locale('es'), Locale('de'), //
];

/// Le azioni oltre la terza della barra: finiscono in «Altro». Testi neutri.
const List<String> _azioniInAltro = ['Azione 4', 'Azione 5'];

/// Quante persone ascoltano nella stanza finta: più di tre, quindi il pubblico
/// mostra il campione e il contatore.
const int _ascoltano = 12;

/// Quante persone possono parlare insieme nella prova: 0–3.
const int _parlanoMax = 3;

/// Gli stati con glifo che si possono dare alla prima persona (task 012).
const List<String> _statiPrimo = [
  'nessuno',
  'mutata',
  'mutata che parla',
  'bloccata',
  'microfono spento',
  'microfono spento (io)',
  'ha la parola',
];

/// Quello che l'indicatore mostra: diametro, scatola del palco e sfora.
typedef _Misura = (double, Size, bool);

class GalleriaPalco extends StatefulWidget {
  const GalleriaPalco({super.key});

  @override
  State<GalleriaPalco> createState() => _GalleriaPalcoState();
}

class _GalleriaPalcoState extends State<GalleriaPalco> {
  int _persone = 1;
  int _parlano = 0;
  bool _persa = false;
  bool _scheletro = false;
  bool _congelato = false;
  double _larghezza = _telefono;
  int _altezza = 0; // indice in _altezze
  double _testo = _testoNormale;
  bool _riduciMovimento = false;
  bool _fascia = false; // la fascia «chi mi sente» sotto il palco (054c)
  bool _dietro = false; // un foglio è aperto: le presenze vanno dietro
  int _lingua = 0;
  int _primo = 0; // indice in _statiPrimo
  final ValueNotifier<_Misura?> _misura = ValueNotifier(null);

  @override
  void dispose() {
    _misura.dispose();
    super.dispose();
  }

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
                Text('BaPalco', style: BaTestoTokens.stanza),
                const SizedBox(height: BaSpazioTokens.s),
                Text(
                  'Il palco riceve una scatola e ne ricava diametro e posizioni. '
                  'Provalo con più persone, con il testo grande e a 744: cede il '
                  "palco, nessuna presenza sparisce. Strumento di sviluppo: non fa parte dell'app.",
                  style: BaTestoTokens.minore.copyWith(color: BaColorTokens.testoSecondo),
                ),
                const SizedBox(height: BaSpazioTokens.xxl),
                _controlli(),
                const SizedBox(height: BaSpazioTokens.xxl),
                // La lingua vale solo per la stanza: i comandi restano fissi.
                Localizations.override(
                  context: context,
                  locale: _lingue[_lingua],
                  child: Builder(builder: (context) => _stanza(context, base)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ------------------------------------------------------------- controlli

  Widget _controlli() {
    return Wrap(
      spacing: BaControlloTokens.gapCoppia,
      runSpacing: BaControlloTokens.gapCoppia,
      children: [
        galleriaInterruttore(
          'Persone −',
          false,
          () => setState(() => _persone = _persone > 0 ? _persone - 1 : 0),
        ),
        galleriaInterruttore('Persone: $_persone', true, () {}),
        galleriaInterruttore(
          'Persone +',
          false,
          () => setState(() => _persone = _persone < 8 ? _persone + 1 : 8),
        ),
        galleriaInterruttore(
          'Parlano: $_parlano',
          _parlano > 0,
          () => setState(() => _parlano = (_parlano + 1) % (_parlanoMax + 1)),
        ),
        galleriaInterruttore('Persa', _persa, () => setState(() => _persa = !_persa)),
        galleriaInterruttore(
          'Scheletro',
          _scheletro,
          () => setState(() {
            _scheletro = !_scheletro;
            if (_scheletro) _congelato = false;
          }),
        ),
        galleriaInterruttore(
          'Congelato',
          _congelato,
          () => setState(() {
            _congelato = !_congelato;
            if (_congelato) _scheletro = false;
          }),
        ),
        galleriaInterruttore(
          'Larghezza ${_larghezza.toInt()}',
          _larghezza == _tablet,
          () => setState(() => _larghezza = _larghezza == _telefono ? _tablet : _telefono),
        ),
        galleriaInterruttore(
          'Altezza: ${_altezze[_altezza].toInt()}',
          _altezza != 0,
          () => setState(() => _altezza = (_altezza + 1) % _altezze.length),
        ),
        galleriaInterruttore(
          'Testo ${_testo == _testoNormale ? '1,0' : '2,0'}',
          _testo == _testoGrande,
          () => setState(() => _testo = _testo == _testoNormale ? _testoGrande : _testoNormale),
        ),
        galleriaInterruttore('Fascia', _fascia, () => setState(() => _fascia = !_fascia)),
        galleriaInterruttore(
          'Riduci movimento',
          _riduciMovimento,
          () => setState(() => _riduciMovimento = !_riduciMovimento),
        ),
        galleriaInterruttore(
          'Prima persona: ${_statiPrimo[_primo]}',
          _primo != 0,
          () => setState(() => _primo = (_primo + 1) % _statiPrimo.length),
        ),
        galleriaInterruttore(
          'Lingua: ${_lingue[_lingua].languageCode.toUpperCase()}',
          _lingua != 0,
          () => setState(() => _lingua = (_lingua + 1) % _lingue.length),
        ),
      ],
    );
  }

  // ---------------------------------------------------------------- stanza

  /// La prima persona porta lo stato scelto con «Prima persona»; le etichette si
  /// compongono con una sola chiave per stato (la combinazione la compone chi
  /// costruisce la riga di palco).
  List<BaPersonaPalco> _gente(AppLocalizations l, BuildContext contesto) => [
        for (var i = 0; i < _persone; i++)
          _persona(l, contesto, i),
      ];

  BaPersonaPalco _persona(AppLocalizations l, BuildContext contesto, int i) {
    final nome = _nomi[i];
    final primo = i == 0 ? _primo : 0;
    final etichetta = switch (primo) {
      1 || 2 => l.presenzaMutata(nome),
      3 => l.presenzaBloccata(nome),
      4 || 5 => l.presenzaMicSpento(nome),
      6 => l.presenzaHaLaParola(nome),
      _ => nome,
    };
    return BaPersonaPalco(
      id: 'p$i',
      indiceTinta: i,
      indiceSagoma: i % BaSagomaTokens.mazzo.length,
      iniziali: nome.substring(0, 1) + nome.split(' ').last.substring(0, 1),
      semanticsLabel: etichetta,
      semanticsLabelParla: primo == 0 ? l.presenzaParla(nome) : etichetta,
      parla: i < _parlano || primo == 2,
      ampiezza: 1,
      persa: _persa && i == 0,
      mutata: primo == 1 || primo == 2,
      bloccata: primo == 3,
      microfonoSpento: primo == 4 || primo == 5,
      io: primo == 5,
      haLaParola: primo == 6,
      onTap: () => _apriScheda(contesto, i),
    );
  }

  BaStatoPalco get _stato => _congelato
      ? const BaStatoPalco.congelato()
      : _scheletro
          ? BaStatoPalco.scheletro(_persone)
          : const BaStatoPalco.vivo();

  Widget _stanza(BuildContext context, MediaQueryData base) {
    final l = AppLocalizations.of(context)!;
    final altezza = _altezze[_altezza];
    final margine = BaLayoutTokens.margine(_larghezza);

    return Container(
      width: _larghezza,
      height: altezza,
      decoration: BoxDecoration(
        color: BaColorTokens.fondoApp,
        border: Border.all(color: BaColorTokens.filettoBase),
      ),
      // Il testo di sistema e "riduci movimento" passano da MediaQuery, come li
      // leggono i widget; la larghezza è quella dello schermo (D-027).
      child: MediaQuery(
        data: base.copyWith(
          size: Size(_larghezza, altezza),
          textScaler: TextScaler.linear(_testo),
          disableAnimations: _riduciMovimento,
        ),
        // La stanza ha il suo Navigator: i fogli (la scheda, «Altro») coprono
        // la stanza e leggono gli stessi override di larghezza e testo.
        child: GalleriaNavigator(
          child: Builder(
            builder: (contesto) => Column(
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(margine, BaSpazioTokens.l, margine, 0),
              // Titolo sopra e marcatore sotto (task 029: BaIntestazione e
              // BaMarcatore al posto del testo provvisorio): a testo grande
              // crescono in altezza, e il palco cede.
              child: Align(
                alignment: Alignment.centerLeft,
                child: BaIntestazione(
                  nome: 'Serata sul balcone',
                  grande: true, // come la stanza vera (050c): Bricolage a 36, da 1,6 a 24 → 38,4
                  marcatore: '$_persone sul palco',
                  // Compatta da 1,3: il marcatore non si vede (resta nel nome accessibile).
                  marcatoreVisibile: !stanzaCompatta(contesto),
                  unaRiga: titoloUnaRigaConFascia(contesto, fascia: _fascia), // A169, decisione 057
                ),
              ),
            ),
            // L'indicatore sta nel flusso, sopra il palco, a altezza naturale e senza
            // scalare col testo: non può sovrapporsi alle presenze né falsare la
            // misura di quanto cede il palco.
            Padding(
              padding: EdgeInsets.fromLTRB(margine, BaSpazioTokens.s, margine, 0),
              child: Align(
                alignment: Alignment.centerLeft,
                child: MediaQuery(
                  data: base.copyWith(
                    size: Size(_larghezza, altezza),
                    textScaler: TextScaler.noScaling,
                  ),
                  child: ValueListenableBuilder<_Misura?>(
                    valueListenable: _misura,
                    builder: (context, m, _) => _indicatore(m),
                  ),
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: margine),
                child: _palco(l, contesto),
              ),
            ),
            // In fondo, ancorati: il pubblico e la barra delle azioni veri (task
            // 020). A testo grande crescono loro e il palco, sopra, cede.
            ..._sottoIlPalco(contesto, margine),
            Padding(
              padding: EdgeInsets.fromLTRB(margine, BaSpazioTokens.s, margine, BaSpazioTokens.l),
              child: _barra(contesto),
            ),
          ],
            ),
          ),
        ),
      ),
    );
  }

  // ----------------------------------------------------------------- fogli

  /// Gli stati della persona, in parole fisse (la galleria è esente da l10n).
  String _statoDi(int i) {
    final primo = i == 0 ? _primo : 0;
    return switch (primo) {
      1 || 2 => 'Voce mutata',
      3 => 'Bloccata',
      4 || 5 => 'Microfono spento',
      6 => 'Ha la parola',
      _ => i < _parlano ? 'Parla' : 'Sul palco',
    };
  }

  /// Un foglio è aperto sopra la stanza: le presenze dietro si attenuano e si
  /// sfocano (`dietro` di BaPalco) finché non si chiude. Lo accende chi apre il
  /// foglio: il palco non sa niente dei fogli.
  Future<void> _conFoglio(Future<void> Function() apri) async {
    setState(() => _dietro = true);
    await apri();
    if (mounted) setState(() => _dietro = false);
  }

  /// Il tocco su una presenza: la scheda della persona, con le tre fisse e,
  /// sotto, due azioni nuove di prova (testi neutri: il punto di aggancio).
  void _apriScheda(BuildContext contesto, int i) {
    final primo = i == 0 ? _primo : 0;
    final parla = i < _parlano || primo == 2;
    _conFoglio(() => showBaFoglio<void>(
      contesto,
      etichettaVelo: 'Chiudi',
      builder: (foglio) => BaFoglio.scheda(
        semanticsLabel: _nomi[i],
        corpo: BaSchedaPersona(
          nome: _nomi[i],
          stato: _statoDi(i),
          parla: parla,
          mutaTesto: 'Muta questa voce',
          mutaNonDisponibile: 'Si può mutare solo mentre parla',
          bloccaTesto: 'Blocca',
          segnalaTesto: 'Segnala',
          onMuta: () => Navigator.of(foglio).pop(),
          onBlocca: () => Navigator.of(foglio).pop(),
          onSegnala: () => Navigator.of(foglio).pop(),
          nuove: [
            BaAzioneScheda(
              titolo: 'Azione nuova 1',
              spiegazione: 'Una conseguenza, scritta sotto',
              onTap: () => Navigator.of(foglio).pop(),
            ),
            BaAzioneScheda(titolo: 'Azione nuova 2', onTap: () => Navigator.of(foglio).pop()),
          ],
        ),
        chiudi: BaAzioneFoglio(
          testo: 'Chiudi',
          semanticsLabel: 'Chiudi',
          onTap: () => Navigator.of(foglio).pop(),
        ),
      ),
    ));
  }

  /// «Altro»: le azioni oltre la terza, come righe.
  void _apriAltro(BuildContext contesto) {
    _conFoglio(() => showBaFoglio<void>(
      contesto,
      etichettaVelo: 'Chiudi',
      builder: (foglio) => BaFoglio(
        semanticsLabel: 'Altro',
        corpo: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: BaSpazioTokens.m),
              child: Text('Altro', style: BaTestoTokens.titoloSchedaPiccola.copyWith(color: BaColorTokens.testoPrimo)),
            ),
            for (final t in _azioniInAltro)
              BaRigaAzione(titolo: t, onTap: () => Navigator.of(foglio).pop()),
          ],
        ),
        azioni: [
          BaPillola(
            testo: 'Chiudi',
            semanticsLabel: 'Chiudi',
            variante: BaVariantePillola.spenta,
            onTap: () => Navigator.of(foglio).pop(),
          ),
        ],
      ),
    ));
  }

  /// Le azioni della stanza finta: il microfono (attiva: «Spegni il microfono»
  /// non è un gesto senza cui l'app non prosegue), «Esci» e «Scendi dal palco»
  /// fra le prime tre, e due azioni in «Altro».
  Widget _barra(BuildContext contesto) {
    return BaBarraAzioni(
      azioni: [
        BaAzioneBarra(
          ruolo: BaRuoloAzione.primaria,
          testo: 'Microfono',
          semanticsLabel: 'Spegni il microfono',
          fissa: true,
          onTap: () {},
        ),
        BaAzioneBarra(
          ruolo: BaRuoloAzione.secondaria,
          testo: 'Scendi dal palco',
          semanticsLabel: 'Scendi dal palco',
          fissa: true,
          onTap: () {},
        ),
        // L'ultima secondaria sta accanto a «Altro»: la breve, così se la riga
        // va in colonna (testo grande) la parola ci entra.
        BaAzioneBarra(
          ruolo: BaRuoloAzione.secondaria,
          testo: 'Esci',
          semanticsLabel: 'Esci',
          fissa: true,
          onTap: () {},
        ),
        // Dalla quarta azione in poi sta in «Altro»: testi neutri, nessuna
        // funzione suggerita.
        for (final t in _azioniInAltro)
          BaAzioneBarra(
            ruolo: BaRuoloAzione.secondaria,
            testo: t,
            semanticsLabel: t,
            onTap: () {},
          ),
      ],
      onAltro: () => _apriAltro(contesto),
      semanticsLabelAltro: 'Altro',
    );
  }

  /// Sotto il palco: fino a 1,29 il pubblico vero (con le sue tre sagome); da 1,3 la
  /// stanza è compatta (054c, D-068) e al suo posto sta la riga delle informazioni
  /// (lucchetto · persone · cuffie, senza parole). La fascia «chi mi sente», se
  /// accesa, ha la frase breve quando la stanza è compatta.
  List<Widget> _sottoIlPalco(BuildContext contesto, double margine) {
    final compatta = stanzaCompatta(contesto);
    return [
      if (compatta)
        Padding(
          padding: EdgeInsets.fromLTRB(margine, BaSpazioTokens.s, margine, 0),
          child: Align(
            alignment: Alignment.center,
            child: BaRigaInformazioni(informazioni: [
              const BaInfoScheda(icona: BaTipoIcona.lucchettoAperto, nome: 'Aperto: entra chiunque'),
              BaInfoScheda(icona: BaTipoIcona.persone, nome: '$_persone sul palco', parola: '$_persone'),
              const BaInfoScheda(icona: BaTipoIcona.cuffie, nome: '$_ascoltano in ascolto', parola: '$_ascoltano'),
            ]),
          ),
        )
      else
        BaPubblico(
          conteggio: _ascoltano,
          testo: '$_ascoltano in ascolto',
          tinte: const [0, 1, 2],
          sagome: const [0, 1, 2],
        ),
      if (_fascia)
        Padding(
          padding: EdgeInsets.fromLTRB(margine, BaSpazioTokens.s, margine, 0),
          child: BaFasciaAttesa(
            conteggio: 3,
            tinte: const [3, 4, 5],
            sagome: const [1, 2, 3],
            frase: 'Ti sente il gruppo. Il palco non ti sente.',
            fraseBreve: compatta ? 'Ti sente il gruppo' : null,
            etichetta: compatta ? 'Ti sente il gruppo di chi aspetta. Il palco non ti sente.' : null,
          ),
        ),
    ];
  }

  Widget _indicatore(_Misura? m) {
    if (m == null) return const SizedBox.shrink();
    final (diametro, scatola, sfora) = m;
    return Text(
      'd = ${diametro.toStringAsFixed(0)} dp · '
      'scatola ${scatola.width.toStringAsFixed(0)} × ${scatola.height.toStringAsFixed(0)} · '
      'sfora: ${sfora ? 'sì' : 'no'}',
      style: BaTestoTokens.nota.copyWith(
        color: sfora ? BaColorTokens.erroreTesto : BaColorTokens.testoTerzo,
      ),
    );
  }

  Widget _palco(AppLocalizations l, BuildContext contesto) {
    return LayoutBuilder(
      builder: (context, vincoli) {
        final scatola = vincoli.biggest;
        final n = _persone;
        final disposizione = disponiPalco(
          persone: n,
          scatola: scatola,
          larghezzaSchermo: _larghezza,
        );
        // L'indicatore sta fuori dal palco: si aggiorna dopo il frame, solo se cambia.
        final misura = (disposizione.diametro, scatola, disposizione.sfora);
        if (_misura.value != misura) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) _misura.value = misura;
          });
        }
        return BaPalco(
          persone: _gente(l, contesto),
          larghezzaSchermo: _larghezza,
          stato: _stato,
          semanticsLabel: l.palcoEtichetta(n),
          dietro: _dietro,
          invitoTitolo: l.palcoLibero,
          invitoTesto: l.palcoInvito,
        );
      },
    );
  }
}
