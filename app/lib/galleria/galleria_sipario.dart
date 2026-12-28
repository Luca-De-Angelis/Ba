// La galleria di Sipario (task 051c, D-064): i sei componenti del 050c: la barra in basso, le icone, il
// logo, la scheda di un DEN, il punto «in corso» e l'arrivo di un avviso. Strumento di sviluppo: testi fissi
// in italiano, niente l10n (D-030). Solo token per colori, misure e durate; 360 e 744 sono i dispositivi di
// riferimento (D-022, D-027) e 1,0 e 2,0 i testi di sistema da provare.
//
// Il logo è provvisorio (ricostruito dal PDF, A149). Con «Riduci movimento» (D-066) il punto «in corso» sta
// fermo e l'avviso compare subito, senza spostamento.
import 'package:flutter/widgets.dart';

import '../design_system/barra_navigazione.dart';
import '../design_system/icone.dart';
import '../design_system/logo.dart';
import '../design_system/movimento_sipario.dart';
import '../design_system/punto_in_corso.dart';
import '../design_system/scheda_den.dart';
import '../design_system/splash.dart';
import '../design_system/tokens.dart';
import 'comuni.dart';

const double _telefono = 360;
const double _tablet = 744;
const double _testoNormale = 1.0;
const double _testoGrande = BaScalaTokens.maxTesto;

class GalleriaSipario extends StatefulWidget {
  const GalleriaSipario({super.key});

  @override
  State<GalleriaSipario> createState() => _GalleriaSiparioState();
}

class _GalleriaSiparioState extends State<GalleriaSipario> {
  double _larghezza = _telefono;
  double _testo = _testoNormale;
  bool _ridotto = false;
  int _attiva = 0;
  int _avvisi = 0;
  int _splash = 0;

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context).copyWith(
      textScaler: TextScaler.linear(_testo),
      disableAnimations: _ridotto,
    );
    return SingleChildScrollView(
      padding: const EdgeInsets.all(BaSpazioTokens.l),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Sipario', style: BaTestoTokens.stanza.copyWith(color: BaColorTokens.testoPrimo)),
          const SizedBox(height: BaSpazioTokens.m),
          Wrap(
            spacing: BaControlloTokens.gapCoppia,
            runSpacing: BaControlloTokens.gapCoppia,
            children: [
              galleriaInterruttore('360 dp', _larghezza == _telefono, () => setState(() => _larghezza = _telefono)),
              galleriaInterruttore('744 dp', _larghezza == _tablet, () => setState(() => _larghezza = _tablet)),
              galleriaInterruttore('Testo 1,0', _testo == _testoNormale, () => setState(() => _testo = _testoNormale)),
              galleriaInterruttore('Testo 2,0', _testo == _testoGrande, () => setState(() => _testo = _testoGrande)),
              galleriaInterruttore('Riduci movimento', _ridotto, () => setState(() => _ridotto = !_ridotto)),
            ],
          ),
          const SizedBox(height: BaSpazioTokens.xl),
          MediaQuery(
            data: media,
            child: SizedBox(
              width: _larghezza,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  galleriaTitolo('BaBarraNavigazione'),
                  BaBarraNavigazione(
                    voci: [
                      BaVoceNavigazione(icona: BaTipoIcona.casa, nome: 'Home', onTap: () => setState(() => _attiva = 0)),
                      const BaVoceNavigazione(icona: BaTipoIcona.lente, nome: 'Cerca, non disponibile'),
                      const BaVoceNavigazione(icona: BaTipoIcona.piu, nome: 'Crea un DEN', centrale: true),
                      BaVoceNavigazione(icona: BaTipoIcona.persone, nome: 'Persone', onTap: () => setState(() => _attiva = 3)),
                      BaVoceNavigazione(icona: BaTipoIcona.io, nome: 'Io', onTap: () => setState(() => _attiva = 4)),
                    ],
                    attiva: _attiva,
                  ),
                  const SizedBox(height: BaSpazioTokens.xxl),
                  galleriaTitolo('BaIcona · barra, lucchetti A (aperto e chiuso) e gli otto temi'),
                  Wrap(
                    spacing: BaSpazioTokens.l,
                    runSpacing: BaSpazioTokens.l,
                    children: [
                      for (final tipo in BaTipoIcona.values) ...[
                        BaIcona(tipo: tipo, lato: BaSpazioTokens.xxl, colore: BaColorTokens.testoPrimo),
                        BaIcona(tipo: tipo, lato: BaSpazioTokens.xxxl, colore: BaColorTokens.azioneChiara),
                      ],
                    ],
                  ),
                  const SizedBox(height: BaSpazioTokens.xxl),
                  galleriaTitolo('BaLogo (provvisorio)'),
                  Row(
                    spacing: BaSpazioTokens.xl,
                    children: const [
                      BaLogo(lato: BaSpazioTokens.xxxl, semanticsLabel: 'BA'),
                      BaLogo(lato: BaControlloTokens.areaMinima, semanticsLabel: 'BA'),
                    ],
                  ),
                  const SizedBox(height: BaSpazioTokens.xxl),
                  galleriaTitolo('BaSchedaDen'),
                  BaSchedaDen(
                    nome: 'Cucina di notte',
                    semanticsLabel: 'Cucina di notte, aperto, 5 sul palco',
                    tinta: 2,
                    tinte: const [2, 5, 7, 9, 1],
                    sagome: const [0, 1, 2, 3, 4],
                    intensita: 0.6,
                    inCorso: 'in corso',
                    informazioni: const [
                      BaInfoScheda(icona: BaTipoIcona.lucchettoAperto, nome: 'Aperto: entra chiunque'),
                      BaInfoScheda(icona: BaTipoIcona.segnaposto, nome: 'Vicino', parola: 'Vicino'),
                      BaInfoScheda(icona: BaTipoIcona.persone, nome: '5 sul palco', parola: '5'),
                      BaInfoScheda(icona: BaTipoIcona.cucina, nome: 'Cucina'),
                    ],
                    onTap: () {},
                  ),
                  const SizedBox(height: BaSpazioTokens.l),
                  BaSchedaDen(
                    nome: 'Tavolo lungo',
                    semanticsLabel: 'Tavolo lungo, su invito, vuoto',
                    tinta: 4,
                    tinte: const [4],
                    sagome: const [],
                    grande: true,
                    frase: 'Nessuno sul palco: puoi salire per primo.',
                    informazioni: const [BaInfoScheda(icona: BaTipoIcona.lucchettoChiuso, nome: 'Su invito')],
                    onTap: () {},
                  ),
                  const SizedBox(height: BaSpazioTokens.xxl),
                  galleriaTitolo('Una riga di lato: schede della stessa altezza'),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: IntrinsicHeight(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        spacing: BaSpazioTokens.m,
                        children: [
                          BaSchedaDen(
                            nome: 'Cena senza fretta',
                            semanticsLabel: 'Cena senza fretta, aperto, 8 sul palco',
                            tinta: 6,
                            tinte: const [6, 3, 8],
                            sagome: const [0, 1, 2, 3, 4, 0, 1, 2],
                            larghezza: 240,
                            informazioni: const [
                              BaInfoScheda(icona: BaTipoIcona.lucchettoAperto, nome: 'Aperto: entra chiunque'),
                              BaInfoScheda(icona: BaTipoIcona.persone, nome: '8 sul palco', parola: '8'),
                              BaInfoScheda(icona: BaTipoIcona.cucina, nome: 'Cucina'),
                            ],
                            motivo: 'Perché: in italiano',
                            onTap: () {},
                          ),
                          BaSchedaDen(
                            nome: 'Radio',
                            semanticsLabel: 'Radio, su invito, vuoto',
                            tinta: 1,
                            tinte: const [1],
                            sagome: const [],
                            larghezza: 240,
                            informazioni: const [BaInfoScheda(icona: BaTipoIcona.lucchettoChiuso, nome: 'Su invito')],
                            onTap: () {},
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: BaSpazioTokens.xxl),
                  galleriaTitolo('Le icone delle informazioni crescono con il testo: 1,0 · 1,5 · 2,0 (20 · 24 · 28 dp)'),
                  for (final scala in const [1.0, 1.5, 2.0]) ...[
                    MediaQuery(
                      data: media.copyWith(textScaler: TextScaler.linear(scala)),
                      child: BaSchedaDen(
                        nome: 'Cucina di notte',
                        semanticsLabel: 'Cucina di notte, aperto, 5 sul palco, Cucina, testo $scala',
                        tinta: 2,
                        tinte: const [2, 5, 7],
                        sagome: const [0, 1, 2],
                        intensita: 0.4,
                        larghezza: 320,
                        informazioni: const [
                          BaInfoScheda(icona: BaTipoIcona.lucchettoAperto, nome: 'Aperto: entra chiunque'),
                          BaInfoScheda(icona: BaTipoIcona.segnaposto, nome: 'Vicino', parola: 'Vicino'),
                          BaInfoScheda(icona: BaTipoIcona.persone, nome: '5 sul palco', parola: '5'),
                          BaInfoScheda(icona: BaTipoIcona.cucina, nome: 'Cucina'),
                        ],
                        onTap: () {},
                      ),
                    ),
                    const SizedBox(height: BaSpazioTokens.l),
                  ],
                  const SizedBox(height: BaSpazioTokens.xxl),
                  galleriaTitolo('BaPuntoInCorso'),
                  const BaPuntoInCorso(testo: 'in corso'),
                  const SizedBox(height: BaSpazioTokens.xxl),
                  galleriaTitolo('BaArrivoAvviso'),
                  galleriaInterruttore('Fai arrivare l\'avviso', false, () => setState(() => _avvisi++)),
                  const SizedBox(height: BaSpazioTokens.m),
                  BaArrivoAvviso(
                    key: ValueKey(_avvisi),
                    child: Text(
                      'È il tuo turno: puoi salire sul palco.',
                      style: BaTestoTokens.titoloSchedaPiccola.copyWith(color: BaColorTokens.testoPrimo),
                    ),
                  ),
                  const SizedBox(height: BaSpazioTokens.xxl),
                  galleriaTitolo('BaSplash · la splash all\'avvio (con «Riduci movimento» niente onda e barra a quattro scatti)'),
                  galleriaInterruttore('Ripeti la splash', false, () => setState(() => _splash++)),
                  const SizedBox(height: BaSpazioTokens.m),
                  SizedBox(
                    height: 480,
                    child: BaSplash(
                      key: ValueKey(_splash),
                      nome: 'BA',
                      valoreAvvio: 'Sto aprendo BA',
                      valoreMeta: 'A metà',
                      valorePronto: 'Quasi pronto',
                      dopo: (_) => Center(child: Text('Qui comincia il login', style: BaTestoTokens.corpo.copyWith(color: BaColorTokens.testoPrimo))),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
