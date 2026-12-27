// Tiene allineata la documentazione di handoff (task 025) al codice.
//
//   1. Ogni file di lib/design_system/ che definisce un componente compare in
//      docs/handoff/componenti.md, e ogni widget pubblico `Ba…` vi è nominato.
//   2. Ogni link relativo dei file di docs/handoff/ punta a un file che esiste.
//   3. L'indice di docs/handoff/README.md elenca tutti i file della cartella.
//
// Se aggiungi un componente senza aggiornare componenti.md, il test fallisce con
// il nome del file. Se un file di design_system/ non è un componente, va
// elencato fra gli esenti qui sotto, con il motivo.
//
// I test girano da app/ (come in CI): la documentazione sta in ../docs/handoff.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

final Directory _handoff = Directory('../docs/handoff');
final Directory _designSystem = Directory('lib/design_system');

/// I file di docs/handoff/ che devono esserci, nell'ordine dell'indice.
const List<String> _attesi = [
  'README.md',
  'avvio.md',
  'prototipo.md',
  'architettura.md',
  'componenti.md',
  'schermate.md',
  'regole.md',
  'aperte.md',
  'coppie-fogli.md',
  'produzione.md',
];

/// I file di lib/design_system/ che NON sono componenti, con il motivo.
/// Vale il percorso relativo a lib/design_system/.
const Map<String, String> _esenti = {
  'tokens.dart': 'i valori di design (e BaOra, BaPayloadStanza, BaRegole): non è un widget',
  'forma.dart': 'una funzione di geometria (ingrandisci): non è un widget',
  'palco/disposizione.dart': 'la funzione pura disponiPalco: diametro e centri, senza widget',
  'movimento_sipario.dart': 'BaMovimentoSipario: durate e curve della tabella di movimento del 050 (provvisorie, fuori da tokens.dart): non è un widget',
  'passi_creazione.dart': 'BaPassiCreazione: funzioni statiche che compongono i passi di «Crea un DEN» (valori BaPassoFoglio per BaFoglioPassi): nessun widget pubblico',
};

/// Un componente è una classe pubblica `Ba…` che estende un widget, oppure la
/// funzione che apre un foglio (`showBa…`).
final RegExp _classeWidget = RegExp(
  r'^class\s+(Ba\w+)\s+extends\s+(?:StatelessWidget|StatefulWidget|InheritedWidget|'
  r'SingleChildRenderObjectWidget|LeafRenderObjectWidget)',
  multiLine: true,
);
final RegExp _funzioneApri = RegExp(r'^Future<[^>]*>\s+(showBa\w+)\s*(?:<[^>]*>)?\(', multiLine: true);

/// Tutti i file .dart sotto lib/design_system/, con il percorso relativo.
Map<String, String> _sorgenti() {
  final radice = _designSystem.absolute.path.replaceAll('\\', '/');
  return {
    for (final f in _designSystem.listSync(recursive: true).whereType<File>())
      if (f.path.endsWith('.dart'))
        f.absolute.path.replaceAll('\\', '/').substring(radice.length + 1): f.readAsStringSync(),
  };
}

/// I nomi dei componenti definiti in un sorgente.
List<String> _componenti(String sorgente) => [
      for (final m in _classeWidget.allMatches(sorgente)) m.group(1)!,
      for (final m in _funzioneApri.allMatches(sorgente)) m.group(1)!,
    ];

/// I link relativi `](percorso)` di un file Markdown, fuori dai blocchi di codice.
List<String> _link(String markdown) {
  final fuoriDalCodice = StringBuffer();
  var dentro = false;
  for (final riga in markdown.split('\n')) {
    if (riga.trimLeft().startsWith('```')) {
      dentro = !dentro;
      continue;
    }
    if (!dentro) fuoriDalCodice.writeln(riga);
  }
  return [
    for (final m in RegExp(r'\]\(([^)\s]+)\)').allMatches(fuoriDalCodice.toString())) m.group(1)!,
  ];
}

bool _relativo(String link) =>
    !link.startsWith('http://') &&
    !link.startsWith('https://') &&
    !link.startsWith('mailto:') &&
    !link.startsWith('#');

void main() {
  test('la cartella docs/handoff/ c\'è, con i dieci file, e nessuno è vuoto', () {
    expect(
      _handoff.existsSync(),
      isTrue,
      reason: 'docs/handoff/ non si trova: i test vanno lanciati da app/ (come in CI)',
    );
    for (final nome in _attesi) {
      expect(File('${_handoff.path}/$nome').existsSync(), isTrue, reason: 'manca docs/handoff/$nome');
      expect(File('${_handoff.path}/$nome').lengthSync(), greaterThan(0), reason: 'docs/handoff/$nome è vuoto');
    }
  });

  group('componenti', () {
    late final String doc;
    late final Map<String, String> sorgenti;

    setUpAll(() {
      doc = File('${_handoff.path}/componenti.md').readAsStringSync();
      sorgenti = _sorgenti();
    });

    test('ogni file di design_system/ è un componente o un esente dichiarato', () {
      final mancanti = <String>[];
      for (final MapEntry(key: file, value: sorgente) in sorgenti.entries) {
        final eComponente = _componenti(sorgente).isNotEmpty;
        if (!eComponente && !_esenti.containsKey(file)) mancanti.add(file);
      }
      expect(
        mancanti,
        isEmpty,
        reason: 'questi file di lib/design_system/ non definiscono un componente e non sono '
            'elencati fra gli esenti di questo test (con il motivo): $mancanti',
      );
    });

    test('gli esenti esistono e non sono componenti (l\'esenzione non nasconde niente)', () {
      for (final MapEntry(key: file, value: motivo) in _esenti.entries) {
        expect(sorgenti.containsKey(file), isTrue, reason: '$file è esente ($motivo) ma non esiste più');
        expect(_componenti(sorgenti[file]!), isEmpty, reason: '$file definisce un componente: non è esente');
      }
    });

    test('ogni file che definisce un componente compare in componenti.md', () {
      final assenti = <String>[
        for (final MapEntry(key: file, value: sorgente) in sorgenti.entries)
          if (_componenti(sorgente).isNotEmpty && !doc.contains(file)) file,
      ];
      expect(
        assenti,
        isEmpty,
        reason: 'aggiungi una riga in docs/handoff/componenti.md per: $assenti',
      );
    });

    test('ogni widget pubblico Ba… è nominato in componenti.md', () {
      final assenti = <String>[
        for (final sorgente in sorgenti.values)
          for (final nome in _componenti(sorgente))
            if (!doc.contains(nome)) nome,
      ];
      expect(assenti, isEmpty, reason: 'nominali in docs/handoff/componenti.md: $assenti');
    });

    test('il criterio trova i componenti che conosciamo (il test non è vuoto)', () {
      final trovati = {for (final s in sorgenti.values) ..._componenti(s)};
      expect(trovati, containsAll(['BaTouchable', 'BaPresenza', 'BaPalco', 'BaFoglio', 'showBaFoglio']));
      expect(trovati.length, greaterThanOrEqualTo(13));
    });
  });

  group('link', () {
    test('ogni link relativo dei file di docs/handoff/ punta a un file che esiste', () {
      final rotti = <String>[];
      var controllati = 0;
      for (final f in _handoff.listSync(recursive: true).whereType<File>()) {
        if (!f.path.endsWith('.md')) continue;
        for (final link in _link(f.readAsStringSync())) {
          if (!_relativo(link)) continue;
          final senzaAncora = link.split('#').first.split('?').first;
          if (senzaAncora.isEmpty) continue;
          controllati++;
          final destinazione = f.parent.absolute.uri.resolve(senzaAncora).toFilePath();
          if (FileSystemEntity.typeSync(destinazione) == FileSystemEntityType.notFound) {
            rotti.add('${f.uri.pathSegments.last} → $link');
          }
        }
      }
      expect(rotti, isEmpty, reason: 'link rotti: $rotti');
      expect(controllati, greaterThan(0), reason: 'nessun link controllato: il test non vede i file');
    });
  });

  group('percorsi di prototipo.md', () {
    // Le righe che aprono un percorso: «12. **…**», fuori dai blocchi di codice.
    final apertura = RegExp(r'^(\d+)\.\s+\*\*');
    // Un numero di percorso a metà riga («(task 034).8. **Le impostazioni**»): due percorsi fusi sulla stessa riga.
    final fuso = RegExp(r'[^\s\d]\s*\d{1,3}\.\s+\*\*');

    late final List<String> righe;

    setUpAll(() {
      var dentro = false;
      righe = [];
      for (final riga in File('${_handoff.path}/prototipo.md').readAsLinesSync()) {
        if (riga.trimLeft().startsWith('```')) {
          dentro = !dentro;
          continue;
        }
        if (!dentro) righe.add(riga);
      }
    });

    test('i percorsi sono numerati 1, 2, 3… senza salti, senza doppioni e senza numeri fusi', () {
      final numeri = [
        for (final r in righe)
          if (apertura.firstMatch(r) case final m?) int.parse(m.group(1)!),
      ];
      expect(numeri, isNotEmpty, reason: 'nessun percorso numerato in prototipo.md: il test non vede il file');
      expect(numeri, [for (var i = 1; i <= numeri.length; i++) i], reason: 'i percorsi devono essere consecutivi da 1: $numeri');
      expect(numeri.length, greaterThanOrEqualTo(42), reason: 'i percorsi 1–42 (fino al 037c) non possono diminuire');
    });

    test('nessuna riga contiene due percorsi: un numero «N. **» sta solo all\'inizio', () {
      final fuse = [
        for (final r in righe)
          if (fuso.hasMatch(r.replaceFirst(apertura, ''))) r.substring(0, r.length < 80 ? r.length : 80),
      ];
      expect(fuse, isEmpty, reason: 'percorsi fusi sulla stessa riga: $fuse');
    });
  });

  group('indice', () {
    test('il README di docs/handoff/ elenca tutti i file della cartella', () {
      final indice = File('${_handoff.path}/README.md').readAsStringSync();
      final link = _link(indice).where(_relativo).map((l) => l.split('#').first).toSet();
      final presenti = [
        for (final f in _handoff.listSync().whereType<File>())
          if (f.path.endsWith('.md')) f.uri.pathSegments.last,
      ];
      for (final nome in presenti) {
        if (nome == 'README.md') continue;
        expect(link, contains(nome), reason: 'l\'indice del README non elenca $nome');
      }
    });

    test('i file indicizzati sono quelli attesi, e non ce ne sono di più', () {
      final presenti = [
        for (final f in _handoff.listSync().whereType<File>())
          if (f.path.endsWith('.md')) f.uri.pathSegments.last,
      ]..sort();
      expect(presenti, [..._attesi]..sort());
    });
  });

  group('test dei moduli', () {
    // I file di test/moduli/ non girano da soli: li lancia un gruppo_*_test.dart.
    final moduli = Directory('test/moduli');
    final gruppi = [
      for (final f in Directory('test').listSync().whereType<File>())
        if (RegExp(r'gruppo_\w+_test\.dart$').hasMatch(f.path)) f,
    ];
    final importRe = RegExp(r"import 'moduli/(\w+)\.dart' as (\w+);");

    test('ogni file di test/moduli/ è importato da un solo gruppo_*_test.dart', () {
      final nomi = [
        for (final f in moduli.listSync().whereType<File>())
          if (f.path.endsWith('.dart')) f.uri.pathSegments.last.replaceAll('.dart', ''),
      ];
      for (final nome in nomi) {
        final dove = [
          for (final g in gruppi)
            if (importRe.allMatches(g.readAsStringSync()).any((m) => m.group(1) == nome)) g.uri.pathSegments.last,
        ];
        expect(dove, hasLength(1), reason: 'moduli/$nome.dart deve stare in un solo gruppo (import + group), trovato in: $dove');
      }
    });

    test('ogni import di un gruppo ha il suo group(\'<nome>_test\', ...)', () {
      for (final g in gruppi) {
        final testo = g.readAsStringSync();
        for (final m in importRe.allMatches(testo)) {
          expect(testo, contains("group('${m.group(1)}_test', ${m.group(2)}.main)"),
              reason: '${g.uri.pathSegments.last}: manca group(\'${m.group(1)}_test\', ${m.group(2)}.main)');
        }
      }
    });

    test('i file importati dai gruppi sono 66', () {
      final importati = {
        for (final g in gruppi)
          for (final m in importRe.allMatches(g.readAsStringSync())) m.group(1),
      };
      expect(importati, hasLength(66), reason: 'se aggiungi un modulo, aggiorna questo numero e regole.md');
    });

    // Task 040d, regola del 039d: un tocco che non arriva si corregge (`toccaIlBersaglio`, un'asserzione senza tocco, `tapAt`),
    // non si tace. Controlla `test/` e `lib/`.
    test('nessun test tace l\'avviso del tocco con warnIfMissed a falso', () {
      final tacitati = RegExp(r'warnIfMissed:\s*false');
      final trovati = <String>[
        for (final cartella in ['test', 'lib'])
          for (final f in Directory(cartella).listSync(recursive: true).whereType<File>())
            if (f.path.endsWith('.dart'))
              for (final (i, riga) in f.readAsLinesSync().indexed)
                if (tacitati.hasMatch(riga)) '${f.path}:${i + 1}',
      ];
      expect(trovati, isEmpty, reason: 'usa toccaIlBersaglio, un\'asserzione senza tocco o tapAt: $trovati');
    });
  });
}
