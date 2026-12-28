// Galleria di sviluppo (task 009, D-030): una pagina per vedere i componenti
// del design system in Chrome. Il web serve solo a questo e non è una
// piattaforma di prodotto. Non fa parte dell'app e non importa l10n: i testi
// sono fissi.
//
// Da app/:
//   flutter run -d chrome -t lib/galleria/main_galleria.dart
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import '../design_system/tokens.dart';
import '../l10n/app_localizations.dart';
import 'comuni.dart';
import 'galleria_accesso.dart';
import 'galleria_controlli.dart';
import 'galleria_fogli.dart';
import 'galleria_fogli_contenuto.dart';
import 'galleria_fogli_creazione.dart';
import 'galleria_stanza_elenco.dart';
import 'galleria_palco.dart';
import 'galleria_persone_inviti.dart';
import 'galleria_autorizzazioni.dart';
import 'galleria_code_attesa.dart';
import 'galleria_scoperta.dart';
import 'galleria_sipario.dart';
import 'galleria_presenza.dart';
import 'galleria_touchable.dart';

void main() => runApp(const GalleriaApp());

class GalleriaApp extends StatelessWidget {
  const GalleriaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return WidgetsApp(
      color: BaColorTokens.fondoApp,
      // I testi del palco si compongono con le chiavi ARB (cinque lingue).
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      textStyle: BaTestoTokens.corpo.copyWith(color: BaColorTokens.testoPrimo),
      pageRouteBuilder: <T>(settings, builder) => PageRouteBuilder<T>(
        settings: settings,
        pageBuilder: (context, _, _) => builder(context),
      ),
      home: const _Galleria(),
    );
  }
}

/// Le pagine della galleria, una per componente (o gruppo di componenti).
enum _Pagina { touchable, presenza, palco, controlli, fogli, accesso, fogliContenuto, fogliCreazione, stanzaElenco, personeInviti, scoperta, codeAttesa, autorizzazioni, sipario }

class _Galleria extends StatefulWidget {
  const _Galleria();

  @override
  State<_Galleria> createState() => _GalleriaState();
}

class _GalleriaState extends State<_Galleria> {
  _Pagina _pagina = _Pagina.touchable;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: BaColorTokens.fondoApp,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(BaSpazioTokens.l),
            child: Align(
              alignment: Alignment.centerLeft,
              // Menu: i comandi sono BaTouchable, come nel resto della galleria.
              // Una riga sola che scorre: con undici pagine il menu a capo si mangiava l'altezza delle pagine.
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                spacing: BaControlloTokens.gapCoppia,
                children: [
                  galleriaInterruttore(
                    'BaTouchable',
                    _pagina == _Pagina.touchable,
                    () => setState(() => _pagina = _Pagina.touchable),
                  ),
                  galleriaInterruttore(
                    'BaPresenza',
                    _pagina == _Pagina.presenza,
                    () => setState(() => _pagina = _Pagina.presenza),
                  ),
                  galleriaInterruttore(
                    'BaPalco',
                    _pagina == _Pagina.palco,
                    () => setState(() => _pagina = _Pagina.palco),
                  ),
                  galleriaInterruttore(
                    'Controlli',
                    _pagina == _Pagina.controlli,
                    () => setState(() => _pagina = _Pagina.controlli),
                  ),
                  galleriaInterruttore(
                    'Fogli e messaggi',
                    _pagina == _Pagina.fogli,
                    () => setState(() => _pagina = _Pagina.fogli),
                  ),
                  galleriaInterruttore(
                    'Accesso, creazione e coda',
                    _pagina == _Pagina.accesso,
                    () => setState(() => _pagina = _Pagina.accesso),
                  ),
                  galleriaInterruttore(
                    'Fogli di contenuto',
                    _pagina == _Pagina.fogliContenuto,
                    () => setState(() => _pagina = _Pagina.fogliContenuto),
                  ),
                  galleriaInterruttore(
                    'Fogli di creazione e gestione',
                    _pagina == _Pagina.fogliCreazione,
                    () => setState(() => _pagina = _Pagina.fogliCreazione),
                  ),
                  galleriaInterruttore(
                    'Stanza ed elenco',
                    _pagina == _Pagina.stanzaElenco,
                    () => setState(() => _pagina = _Pagina.stanzaElenco),
                  ),
                  galleriaInterruttore(
                    'Persone e inviti',
                    _pagina == _Pagina.personeInviti,
                    () => setState(() => _pagina = _Pagina.personeInviti),
                  ),
                  galleriaInterruttore(
                    'Scoperta',
                    _pagina == _Pagina.scoperta,
                    () => setState(() => _pagina = _Pagina.scoperta),
                  ),
                  galleriaInterruttore(
                    'Code e attese',
                    _pagina == _Pagina.codeAttesa,
                    () => setState(() => _pagina = _Pagina.codeAttesa),
                  ),
                  galleriaInterruttore(
                    'Autorizzazioni',
                    _pagina == _Pagina.autorizzazioni,
                    () => setState(() => _pagina = _Pagina.autorizzazioni),
                  ),
                  galleriaInterruttore(
                    'Sipario',
                    _pagina == _Pagina.sipario,
                    () => setState(() => _pagina = _Pagina.sipario),
                  ),
                ],
                ),
              ),
            ),
          ),
          Expanded(
            child: switch (_pagina) {
              _Pagina.touchable => const GalleriaTouchable(),
              _Pagina.presenza => const GalleriaPresenza(),
              _Pagina.palco => const GalleriaPalco(),
              _Pagina.controlli => const GalleriaControlli(),
              _Pagina.fogli => const GalleriaFogli(),
              _Pagina.accesso => const GalleriaAccesso(),
              _Pagina.fogliContenuto => const GalleriaFogliContenuto(),
              _Pagina.fogliCreazione => const GalleriaFogliCreazione(),
              _Pagina.stanzaElenco => const GalleriaStanzaElenco(),
              _Pagina.personeInviti => const GalleriaPersoneInviti(),
              _Pagina.scoperta => const GalleriaScoperta(),
              _Pagina.codeAttesa => const GalleriaCodeAttesa(),
              _Pagina.autorizzazioni => const GalleriaAutorizzazioni(),
              _Pagina.sipario => const GalleriaSipario(),
            },
          ),
        ],
      ),
    );
  }
}
