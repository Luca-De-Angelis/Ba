// BaPalco: il palco come widget (C1, C6). Riceve una SCATOLA, non una
// dimensione: ne ricava diametro e centri con `disponiPalco` (la funzione pura
// di palco/disposizione.dart) e mette una BaPresenza per persona. È l'unico
// punto dell'app dove un layout decide una misura.
//
// L'ASSESTAMENTO (task 055c, A151, T8 di 050): quando qualcuno sale o scende (cambia
// l'elenco degli id), chi c'era si sposta e cambia diametro dalla disposizione di
// prima a quella nuova in 320 ms (`BaMovimentoTokens.assestamento`, curva
// `curvaAssestamento`), a durata 0 con «riduci movimento» (D-066). Un solo
// `AnimationController`, nessun `Timer`. Chi arriva compare SUBITO, già alla sua
// posizione e al suo diametro finali, senza nessun effetto: mentre gli altri si
// muovono possono sovrapporsi per un attimo, ed è voluto. Chi esce sparisce subito.
// Si interpola solo tra due disposizioni calcolate sulla STESSA scatola: se nello
// stesso momento cambia la scatola (rotazione, testo, larghezza) scatta senza
// animare, e così con un foglio aperto (`dietro`) e con lo scheletro. Se ne parte
// un secondo mentre il primo è in volo, riparte dal punto in cui si trova (T8).
// Non cambia nessuna misura di arrivo: a fine corsa il disegno è quello di
// `disponiPalco`. Non ci sono le attese di 4 s e 6 s (`attesaIngresso`,
// `attesaUscita`): servirebbero un `Timer`, e le decide chi produce l'elenco.
// Il ricompattamento a 200 ms non è fatto qui.
//
// Chi è sul palco è a schermo: nessuna presenza viene tolta, nemmeno quando la
// scatola è troppo piccola (`sfora`); il palco non scorre mai.
//
// Il palco NON conosce le traduzioni: i testi gli arrivano dal chiamante
// (`semanticsLabel`, `invitoTitolo`, `invitoTesto`).
//
// Le voci insieme: il palco conta chi parla e passa a tutte le presenze lo
// stesso `voci` (il limiter), anche a chi parla: una presenza più piccola delle
// altre si leggerebbe come rango.
//
// L'ORDINE DELLA LISTA DECIDE CHI STA A QUALE CENTRO: la persona i sta nel
// centro i, e `disponiPalco` ordina i centri dall'alto in basso e da sinistra a
// destra, che è anche l'ordine di lettura per lo screen reader. Lo stabilisce
// il chiamante: se qualcuno esce, chi segue scala di un posto.
// ECCEZIONE ALLA REGOLA "in design_system/ solo widgets.dart" (approvata nel
// task 011): questo file importa anche `package:flutter/semantics.dart`, e solo
// per `OrdinalSortKey`, che widgets.dart non esporta. Serve a fissare l'ordine di
// lettura (= ordine dei centri): quello geometrico di Flutter, con le righe
// sfalsate, può leggere le presenze nell'ordine sbagliato.
//
// ECCEZIONE ALLA REGOLA "in design_system/ solo widgets.dart" (approvata nel
// task 021b): questo file importa anche `dart:ui` e solo `ImageFilter`, che
// widgets.dart non esporta. Serve alla sfocatura delle presenze quando un foglio
// è aperto (`dietro`): senza `ImageFilter` non c'è modo di sfocare un sottoalbero.
import 'dart:ui' show ImageFilter;

import 'package:flutter/semantics.dart' show OrdinalSortKey;
import 'package:flutter/widgets.dart';

import 'palco/disposizione.dart';
import 'presenza.dart';
import 'tokens.dart';

/// Una persona sul palco, come arriva dall'evento di ingresso e dalla stanza.
@immutable
class BaPersonaPalco {
  const BaPersonaPalco({
    required this.id,
    required this.indiceTinta,
    required this.indiceSagoma,
    required this.semanticsLabel,
    this.semanticsLabelParla,
    this.iniziali,
    this.immagine,
    this.parla = false,
    this.ampiezza = 0,
    this.persa = false,
    this.mutata = false,
    this.bloccata = false,
    this.microfonoSpento = false,
    this.haLaParola = false,
    this.io = false,
    this.onTap,
  });

  /// Identità stabile della persona sul palco: tiene vivo lo stato dell'anello
  /// quando altre persone entrano o escono. Unico fra le persone del palco.
  final String id;

  /// Indici nel mazzo di tinte e di sagome, assegnati dalla stanza.
  final int indiceTinta;
  final int indiceSagoma;

  final String? iniziali;
  final ImageProvider? immagine;

  /// Canale veloce dell'anello: c'è una voce.
  final bool parla;

  /// Canale lento: ampiezza 0–1 campionata ogni `campionamentoAmpiezza`.
  final double ampiezza;

  /// Linea persa per questa persona: scala di grigi, nessun anello.
  final bool persa;

  /// Voce mutata da me: sagoma sbiadita e altoparlante barrato nel disco; senza
  /// anello anche se parla (il glifo si accende).
  final bool mutata;

  /// Persona bloccata: neutra, cerchio barrato nel disco, mai l'anello.
  final bool bloccata;

  /// Microfono spento: microfono barrato nel disco.
  final bool microfonoSpento;

  /// Ha la parola nel sotto-DEN: la tacca sotto la sagoma.
  final bool haLaParola;

  /// È la mia presenza: il disco del microfono spento è chiaro.
  final bool io;

  /// Etichette per lo screen reader, già composte in lingua dal chiamante.
  final String semanticsLabel;
  final String? semanticsLabelParla;

  final VoidCallback? onTap;
}

/// Lo stato del palco.
sealed class BaStatoPalco {
  const BaStatoPalco();

  /// Le persone ci sono e si vedono. Con 0 persone: il palco vuoto.
  const factory BaStatoPalco.vivo() = _BaPalcoVivo;

  /// Sto entrando: [conteggio] sagome vuote che respirano, con la
  /// disposizione di [conteggio] persone. Le `persone` si ignorano.
  const factory BaStatoPalco.scheletro(int conteggio) = _BaPalcoScheletro;

  /// La linea è persa: tutte le presenze in stato persa, la disposizione non
  /// cambia. Quanto dura il posto conservato è logica di un task successivo.
  const factory BaStatoPalco.congelato() = _BaPalcoCongelato;
}

class _BaPalcoVivo extends BaStatoPalco {
  const _BaPalcoVivo();
}

class _BaPalcoScheletro extends BaStatoPalco {
  const _BaPalcoScheletro(this.conteggio);
  final int conteggio;
}

class _BaPalcoCongelato extends BaStatoPalco {
  const _BaPalcoCongelato();
}

class BaPalco extends StatefulWidget {
  const BaPalco({
    super.key,
    required this.persone,
    required this.larghezzaSchermo,
    required this.semanticsLabel,
    this.stato = const BaStatoPalco.vivo(),
    this.invitoTitolo,
    this.invitoTesto,
    this.dietro = false,
  });

  /// Da 0 a 8; oltre è un errore (`ArgumentError`). In ordine: vedi sopra.
  final List<BaPersonaPalco> persone;

  /// La larghezza dello SCHERMO, non della scatola: decide telefono o tablet
  /// (D-027). Un tablet da 600 dp ha una scatola di 536 e non è un telefono.
  final double larghezzaSchermo;

  /// Etichetta del palco per lo screen reader (es. «Palco, 3 persone»),
  /// composta dal chiamante.
  final String semanticsLabel;

  final BaStatoPalco stato;

  /// I due testi del palco vuoto, mostrati SOLO in `vivo` con 0 persone. Non
  /// mettono pressione: nessun conto alla rovescia, nessun «tocca a te».
  final String? invitoTitolo;
  final String? invitoTesto;

  /// Un foglio è aperto sopra la stanza (task 021b): le presenze, **tutte
  /// insieme**, si riducono a `dietroOpacita` (0,22) con una sfocatura di
  /// `dietroSfocatura` (1,5). Il velo da solo non basta. **Subito, senza
  /// dissolvenza**: T8 vieta due movimenti sopra i 140 ms nello stesso momento
  /// e il foglio sale già in 240; il palco non ha movimento di comparsa. Non
  /// cambia la disposizione, l'anello né gli stati: il palco non sa chi apre il
  /// foglio, lo accende chi lo usa.
  final bool dietro;

  @override
  State<BaPalco> createState() => _BaPalcoState();
}

class _BaPalcoState extends State<BaPalco> with SingleTickerProviderStateMixin {
  bool _sfora = false;

  /// Il controllo dell'assestamento: un solo, 0 → 1.
  late final AnimationController _assestamento = AnimationController(vsync: this);

  /// Dov'erano (centro e diametro) le presenze nell'ultimo disegno, per id.
  Map<String, (Offset, double)> _mostrata = const {};
  Size? _scatolaMostrata;

  /// Da dove parte l'assestamento in corso: la disposizione mostrata quando è cambiato l'elenco.
  Map<String, (Offset, double)> _da = const {};
  Size? _scatolaDa;
  bool _animando = false;

  @override
  void dispose() {
    _assestamento.dispose();
    super.dispose();
  }

  List<String>? _ids(BaPalco w) =>
      w.stato is _BaPalcoScheletro ? null : [for (final p in w.persone) p.id];

  @override
  void didUpdateWidget(covariant BaPalco vecchio) {
    super.didUpdateWidget(vecchio);
    final prima = _ids(vecchio);
    final dopo = _ids(widget);
    final cambia = prima != null && dopo != null && !_stessaLista(prima, dopo);
    final durata = BaMovimentoTokens.durata(context, BaMovimentoTokens.assestamento);
    if (cambia && !widget.dietro && durata > Duration.zero && _mostrata.isNotEmpty) {
      // Riparte da dove si trova, anche se il precedente era in volo.
      _da = _mostrata;
      _scatolaDa = _scatolaMostrata;
      _animando = true;
      _assestamento.duration = durata;
      _assestamento.forward(from: 0);
    } else if (cambia || widget.dietro != vecchio.dietro || (dopo == null) != (prima == null)) {
      _assestamento.stop();
      _animando = false;
    }
  }

  static bool _stessaLista(List<String> a, List<String> b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }

  int get _conteggio => switch (widget.stato) {
        _BaPalcoScheletro(:final conteggio) => conteggio,
        _ => widget.persone.length,
      };

  /// Una voce per ogni persona che parla CON UN ANELLO: non ha perso la linea,
  /// non è mutata e non è bloccata (quelle non hanno anello). Nessuna o una: 1
  /// (nessun limiter).
  int get _voci {
    if (widget.stato is! _BaPalcoVivo) return 1;
    final parlano = widget.persone
        .where((p) => p.parla && !p.persa && !p.mutata && !p.bloccata)
        .length;
    return parlano < 1 ? 1 : parlano;
  }

  /// Solo in debug, e solo quando cambia.
  void _avvisaSfora(bool sfora, Size scatola, double d) {
    assert(() {
      if (sfora != _sfora) {
        _sfora = sfora;
        if (sfora) {
          debugPrint(
            'BaPalco: la scatola $scatola è troppo piccola per $_conteggio '
            'presenze a $d dp: nessuna viene tolta, il palco esce dai margini.',
          );
        }
      }
      return true;
    }());
  }

  @override
  Widget build(BuildContext context) {
    assert(() {
      if (widget.stato is _BaPalcoScheletro) return true;
      final visti = <String>{};
      for (final p in widget.persone) {
        if (!visti.add(p.id)) {
          throw FlutterError(
            'BaPalco: due persone hanno lo stesso id («${p.id}»). '
            "L'id identifica la persona sul palco ed è unico.",
          );
        }
      }
      return true;
    }());

    return LayoutBuilder(
      builder: (context, vincoli) {
        assert(
          vincoli.hasBoundedWidth && vincoli.hasBoundedHeight,
          'BaPalco riceve una scatola: larghezza e altezza devono essere limitate '
          '(per esempio dentro un Expanded).',
        );
        final scatola = vincoli.biggest;
        final n = _conteggio;
        final disposizione = disponiPalco(
          persone: n,
          scatola: scatola,
          larghezzaSchermo: widget.larghezzaSchermo,
        );
        _avvisaSfora(disposizione.sfora, scatola, disposizione.diametro);

        final d = disposizione.diametro;

        return SizedBox.fromSize(
          size: scatola,
          child: Semantics(
            container: true,
            label: widget.semanticsLabel,
            // Dietro un foglio (`dietro`): un solo gruppo per tutte le presenze,
            // sfocatura prima e opacità dopo (come `filter` e `opacity` in CSS).
            // I due widget ci sono SEMPRE, con opacità 1 e filtro spento quando
            // `dietro` è falso: l'albero non cambia, quindi lo stato delle
            // presenze (anello, ampiezza, scheletro) non si perde, e a riposo
            // non si apre nessun livello.
            child: Opacity(
              opacity: widget.dietro ? BaPresenzaTokens.dietroOpacita : 1,
              child: ImageFiltered(
                enabled: widget.dietro,
                imageFilter: ImageFilter.blur(
                  sigmaX: BaPresenzaTokens.dietroSfocatura,
                  sigmaY: BaPresenzaTokens.dietroSfocatura,
                ),
                child: AnimatedBuilder(
                  animation: _assestamento,
                  builder: (context, _) {
                    // Quanto manca all'arrivo (0 = dove erano, 1 = disposizione nuova).
                    final u = _animando && _scatolaDa == scatola && !BaMovimentoTokens.statico(context)
                        ? BaMovimentoTokens.curvaAssestamento.transform(_assestamento.value)
                        : 1.0;
                    final mostrata = <String, (Offset, double)>{};
                    final posti = <Widget>[];
                    for (var i = 0; i < n; i++) {
                      var centro = disposizione.centri[i];
                      var di = d;
                      final id = _idDi(i);
                      final da = u < 1 ? _da[id] : null;
                      // Chi c'era si muove; chi arriva sta già al suo posto e al suo diametro.
                      if (da != null) {
                        centro = Offset.lerp(da.$1, centro, u)!;
                        di = da.$2 + (d - da.$2) * u;
                      }
                      mostrata[id] = (centro, di);
                      final lato = BaPresenza.ingombro(di);
                      posti.add(
                        Positioned(
                          key: _chiave(i),
                          left: centro.dx - lato / 2,
                          top: centro.dy - lato / 2,
                          width: lato,
                          height: lato,
                          child: BaDiametro(
                            diametro: di,
                            child: Semantics(
                              container: true,
                              sortKey: OrdinalSortKey(i.toDouble()),
                              child: _presenza(i),
                            ),
                          ),
                        ),
                      );
                    }
                    // Quello che si vede ora: da qui riparte un assestamento interrotto.
                    _mostrata = widget.stato is _BaPalcoScheletro ? const {} : mostrata;
                    _scatolaMostrata = scatola;
                    return Stack(
                      clipBehavior: Clip.none,
                      children: [
                        if (n == 0) _invito(),
                        ...posti,
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  String _idDi(int i) => switch (widget.stato) {
        _BaPalcoScheletro() => 'scheletro-$i',
        _ => widget.persone[i].id,
      };

  Key _chiave(int i) => switch (widget.stato) {
        _BaPalcoScheletro() => ValueKey('scheletro-$i'),
        _ => ValueKey(widget.persone[i].id),
      };

  Widget _presenza(int i) {
    switch (widget.stato) {
      case _BaPalcoScheletro():
        // Sagome vuote: la stanza non ha ancora dato né tinta né forma, quindi
        // tutte uguali; fuori dalla semantica (ingresso morbido).
        return const ExcludeSemantics(
          child: BaPresenza(
            semanticsLabel: '',
            indiceTinta: 0,
            indiceSagoma: 0,
            scheletro: true,
          ),
        );
      case _BaPalcoVivo():
      case _BaPalcoCongelato():
        final congelato = widget.stato is _BaPalcoCongelato;
        final p = widget.persone[i];
        return BaPresenza(
          semanticsLabel: p.semanticsLabel,
          semanticsLabelParla: p.semanticsLabelParla,
          indiceTinta: p.indiceTinta,
          indiceSagoma: p.indiceSagoma,
          iniziali: p.iniziali,
          immagine: p.immagine,
          parla: p.parla,
          ampiezza: p.ampiezza,
          voci: _voci,
          persa: p.persa || congelato,
          mutata: p.mutata,
          bloccata: p.bloccata,
          microfonoSpento: p.microfonoSpento,
          haLaParola: p.haLaParola,
          io: p.io,
          onTap: p.onTap,
        );
    }
  }

  /// Il palco vuoto: solo in `vivo`, e solo se il chiamante ha dato i testi.
  Widget _invito() {
    final titolo = widget.invitoTitolo;
    final testo = widget.invitoTesto;
    if (widget.stato is! _BaPalcoVivo || (titolo == null && testo == null)) {
      return const SizedBox.shrink();
    }
    return Positioned.fill(
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (titolo != null)
              Text(
                titolo,
                textAlign: TextAlign.center,
                style: BaTestoTokens.corpo.copyWith(color: BaColorTokens.testoPrimo),
              ),
            if (titolo != null && testo != null) const SizedBox(height: BaSpazioTokens.xs),
            if (testo != null)
              Text(
                testo,
                textAlign: TextAlign.center,
                style: BaTestoTokens.minore.copyWith(color: BaColorTokens.testoSecondo),
              ),
          ],
        ),
      ),
    );
  }
}
