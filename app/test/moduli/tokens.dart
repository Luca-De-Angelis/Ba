import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ba/design_system/tokens.dart';

void main() {
  group('BaPresenzaTokens.diametro', () {
    test('segue la scala 208, 156, 130, 112, 88 da 1 a 8 persone', () {
      const attesi = {
        1: 208.0,
        2: 156.0,
        3: 130.0,
        4: 130.0,
        5: 112.0,
        6: 112.0,
        7: 88.0,
        8: 88.0,
      };
      attesi.forEach((persone, diametro) {
        expect(BaPresenzaTokens.diametro(persone, 360), diametro, reason: '$persone sul palco');
      });
    });

    test('non cresce mai al crescere delle persone', () {
      for (var n = 1; n < 8; n++) {
        expect(BaPresenzaTokens.diametro(n + 1, 360), lessThanOrEqualTo(BaPresenzaTokens.diametro(n, 360)));
      }
    });

    test('la distanza minima fra i centri è diametro + 17', () {
      expect(BaPresenzaTokens.distanzaMinima(88), 105);
    });

    test('distanzaMinima(d) == d + 17 per i cinque diametri della scala', () {
      for (final d in [
        BaPresenzaTokens.sola,
        BaPresenzaTokens.xl,
        BaPresenzaTokens.l,
        BaPresenzaTokens.m,
        BaPresenzaTokens.s,
      ]) {
        expect(BaPresenzaTokens.distanzaMinima(d), d + 17, reason: '$d');
      }
    });
  });

  group('respiro dell\'anello e limiter', () {
    test('quotaEscursione: 1 → 1, 2 → 0,56, 3 → 1,12/3', () {
      expect(BaPresenzaTokens.quotaEscursione(1), 1);
      expect(BaPresenzaTokens.quotaEscursione(2), closeTo(0.56, 1e-9));
      expect(BaPresenzaTokens.quotaEscursione(3), closeTo(1.12 / 3, 1e-9));
    });

    test('con due voci l\'escursione dà i valori del limiter a due voci', () {
      final quota = BaPresenzaTokens.quotaEscursione(2);
      final scala = BaPresenzaTokens.anelloScalaRiposo +
          (BaPresenzaTokens.anelloScalaPicco - BaPresenzaTokens.anelloScalaRiposo) * quota;
      final opacita = BaPresenzaTokens.anelloOpacitaRiposo +
          (BaPresenzaTokens.anelloOpacitaPicco - BaPresenzaTokens.anelloOpacitaRiposo) * quota;
      expect(scala, closeTo(BaPresenzaTokens.limiterDueScala, 0.001));
      expect(opacita, closeTo(BaPresenzaTokens.limiterDueOpacita, 0.01));
    });
  });

  group('stati della presenza e premuto', () {
    test('premutoScala vale 0,98', () {
      expect(BaControlloTokens.premutoScala, 0.98);
    });

    test('neutroBloccata ha due colori', () {
      expect(BaColorTokens.neutroBloccata, hasLength(2));
      expect(BaColorTokens.neutroBloccata[0], isNot(BaColorTokens.neutroBloccata[1]));
    });

    test('i due veli sulle immagini hanno alfa 0,34 e 0,66', () {
      expect(BaColorTokens.veloImmagine.a, closeTo(0.34, 0.005));
      expect(BaColorTokens.veloMutataImmagine.a, closeTo(0.66, 0.005));
    });

    test('la sagoma vuota dello scheletro respira fra un minimo e un massimo', () {
      expect(BaPresenzaTokens.scheletroOpacitaMin, lessThan(BaPresenzaTokens.scheletroOpacitaMax));
    });
  });

  group('layout per larghezza (D-020, D-027)', () {
    test('il tablet comincia a 600 dp', () {
      expect(BaLayoutTokens.tablet(599), isFalse);
      expect(BaLayoutTokens.tablet(600), isTrue);
      expect(BaLayoutTokens.tablet(744), isTrue);
    });

    test('larghezza del palco e della colonna', () {
      expect(BaLayoutTokens.larghezzaPalco(744), 680);
      expect(BaLayoutTokens.larghezzaColonna(744), 512);
      expect(BaLayoutTokens.larghezzaColonna(360), 320);
    });

    test('perRigaMax: 3 sul telefono, 4 sul tablet', () {
      expect(BaPresenzaTokens.perRigaMax(360), 3);
      expect(BaPresenzaTokens.perRigaMax(599), 3);
      expect(BaPresenzaTokens.perRigaMax(600), 4);
      expect(BaPresenzaTokens.perRigaMax(744), 4);
    });

    test('diametro(n, 744) è diametro(n, 360) × 1,5 per n da 1 a 8', () {
      for (var n = 1; n <= 8; n++) {
        expect(BaPresenzaTokens.diametro(n, 744), BaPresenzaTokens.diametro(n, 360) * 1.5, reason: '$n');
      }
    });
  });

  group('tipografia e raggi (D-026)', () {
    test('testo 16, 14, 12, 12', () {
      expect(BaTestoTokens.corpo.fontSize, 16);
      expect(BaTestoTokens.minore.fontSize, 14);
      expect(BaTestoTokens.marcatore.fontSize, 12);
      expect(BaTestoTokens.nota.fontSize, 12);
    });

    test('raggi: foglio 24, riquadro 16', () {
      expect(BaRaggioTokens.foglio, 24);
      expect(BaRaggioTokens.riquadro, 16);
    });
  });

  group('barra delle azioni (task 002, punto 12)', () {
    test('tre posti: un primario e due secondari', () {
      expect(BaBarraAzioniTokens.posti, 3);
    });

    test('visibili(n): n da 1 a 3, poi sempre 3', () {
      for (var n = 1; n <= 3; n++) {
        expect(BaBarraAzioniTokens.visibili(n), n, reason: '$n azioni');
      }
      for (var n = 4; n <= 8; n++) {
        expect(BaBarraAzioniTokens.visibili(n), 3, reason: '$n azioni');
      }
    });

    test('«Altro» raccoglie le azioni oltre i tre posti', () {
      expect(BaBarraAzioniTokens.inAltro(4), 1);
      expect(BaBarraAzioniTokens.inAltro(5), 2);
      expect(BaBarraAzioniTokens.conAltro(3), isFalse);
      expect(BaBarraAzioniTokens.conAltro(4), isTrue);
    });
  });

  group('suono (task 002)', () {
    test('un suono non è mai consentito a microfono acceso', () {
      expect(BaSuonoTokens.consentito(microfonoAcceso: true), isFalse);
      expect(BaSuonoTokens.consentito(microfonoAcceso: false), isTrue);
    });
  });

  group('vibrazione (task 002)', () {
    final pattern = <BaPatternApticoTokens>[
      BaApticaTokens.microfonoAcceso,
      BaApticaTokens.microfonoSpento,
      BaApticaTokens.salitaSulPalco,
      BaApticaTokens.parolaRicevuta,
      BaApticaTokens.parolaRevocata,
      BaApticaTokens.soloGruppo,
      BaApticaTokens.connessionePersa,
      BaApticaTokens.connessioneRipresa,
    ];

    /// Durate degli impulsi: gli elementi in posizione dispari di `ms`
    /// (la posizione 0 è la pausa iniziale). Niente ampiezza: con il telefono
    /// in tasca la forza non si legge.
    List<int> impulsi(BaPatternApticoTokens p) =>
        [for (var i = 1; i < p.ms.length; i += 2) p.ms[i]];

    test('ms e ampiezza hanno la stessa lunghezza, per ogni pattern', () {
      for (final p in pattern) {
        expect(p.ampiezza.length, p.ms.length, reason: p.nome);
      }
    });

    test('i sette segnali si distinguono per numero e durata degli impulsi', () {
      final segnali = <BaPatternApticoTokens>[
        BaApticaTokens.microfonoAcceso,
        BaApticaTokens.microfonoSpento,
        BaApticaTokens.salitaSulPalco,
        BaApticaTokens.parolaRicevuta,
        BaApticaTokens.parolaRevocata,
        BaApticaTokens.soloGruppo,
        BaApticaTokens.connessionePersa,
      ];
      for (var i = 0; i < segnali.length; i++) {
        for (var j = i + 1; j < segnali.length; j++) {
          expect(impulsi(segnali[i]), isNot(impulsi(segnali[j])),
              reason: '${segnali[i].nome} contro ${segnali[j].nome}');
        }
      }
    });

    test('connessioneRipresa è uguale a microfonoSpento, per progetto', () {
      expect(impulsi(BaApticaTokens.connessioneRipresa), impulsi(BaApticaTokens.microfonoSpento));
      expect(BaApticaTokens.connessioneRipresa.ms, BaApticaTokens.microfonoSpento.ms);
      expect(BaApticaTokens.connessioneRipresa.ampiezza, BaApticaTokens.microfonoSpento.ampiezza);
    });
  });

  group('disco del microfono spento (task 002)', () {
    test('badgeDiametro sta fra glifo e badgeMax per ogni diametro della scala', () {
      for (final d in [88.0, 112.0, 130.0, 156.0, 208.0]) {
        final b = BaPresenzaTokens.badgeDiametro(d);
        expect(b, greaterThanOrEqualTo(BaPresenzaTokens.glifo), reason: '$d');
        expect(b, lessThanOrEqualTo(BaPresenzaTokens.badgeMax), reason: '$d');
      }
    });

    test('a 312 (la presenza sola sul tablet) vale badgeMax', () {
      expect(BaPresenzaTokens.badgeDiametro(312), BaPresenzaTokens.badgeMax);
    });

    test('la cornice sporge di 8 dp dalla scatola del palco', () {
      expect(BaAscoltoTokens.corniceSporge, 8);
    });
  });

  group('accesso (task 013)', () {
    test('il codice ha sei caselle', () {
      expect(BaAccessoTokens.codiceCaselle, 6);
    });

    test('codice e campo sono alti quanto un controllo primario', () {
      expect(BaAccessoTokens.codiceAltezza, BaControlloTokens.primario);
      expect(BaAccessoTokens.campoAltezza, BaControlloTokens.primario);
    });

    test('le caselle distano 8 dp', () {
      expect(BaAccessoTokens.codiceGap, 8);
    });

    test('le caselle e il segno «ipotesi» hanno il raggio del riquadro', () {
      expect(BaAccessoTokens.codiceRaggio, BaRaggioTokens.riquadro);
      expect(BaAccessoTokens.segnoRaggio, BaRaggioTokens.riquadro);
    });

    test('bordi e tratti: casella 1 e attiva 2, linea del campo 2, segno 1', () {
      expect(BaAccessoTokens.codiceBordo, 1);
      expect(BaAccessoTokens.codiceBordoAttivo, 2);
      expect(BaAccessoTokens.campoLinea, 2);
      expect(BaAccessoTokens.segnoBordo, 1);
    });

    test('il segno «!» dell\'errore: cerchio da 22 con tratto da 2', () {
      expect(BaAccessoTokens.erroreSegnoLato, 22);
      expect(BaAccessoTokens.erroreSegnoTratto, 2);
    });

    test('dopo un nuovo invio il codice non si richiede per 30 secondi', () {
      expect(BaAccessoTokens.nuovoInvioAttesa, const Duration(seconds: 30));
    });

    test('il foglio «Sali sul palco» sta a 0,8 dello schermo sul telefono e a 0,62 sul tablet', () {
      expect(BaAccessoTokens.foglioAltezzaTelefono, 0.8);
      expect(BaAccessoTokens.foglioAltezzaTablet, 0.62);
    });

    // Sei caselle nella colonna, senza scendere sotto l'area toccabile minima:
    // (colonna − 5 gap) / 6 ≥ areaMinima.
    for (final larghezza in [360.0, 744.0]) {
      test('sei caselle stanno nella colonna a ${larghezza.toInt()} dp, mai sotto areaMinima', () {
        final colonna = BaLayoutTokens.larghezzaColonna(larghezza);
        final casella = (colonna -
                (BaAccessoTokens.codiceCaselle - 1) * BaAccessoTokens.codiceGap) /
            BaAccessoTokens.codiceCaselle;
        expect(casella, greaterThanOrEqualTo(BaControlloTokens.areaMinima));
      });
    }

    test('a 360 dp la colonna è larga 320 e ogni casella 46,7', () {
      expect(BaLayoutTokens.larghezzaColonna(360), 320);
      final casella = (320 - 5 * BaAccessoTokens.codiceGap) / BaAccessoTokens.codiceCaselle;
      expect(casella, closeTo(46.67, 0.01));
    });
  });

  group('creazione (task 014)', () {
    test('la scelta del tipo: altezza del controllo primario, raggio del riquadro', () {
      expect(BaCreazioneTokens.sceltaAltezza, BaControlloTokens.primario);
      expect(BaCreazioneTokens.sceltaRaggio, BaRaggioTokens.riquadro);
    });

    test('la scelta: bordo 1, bordo spesso 2 quando è scelta, segno come il «!» dell\'errore', () {
      expect(BaCreazioneTokens.sceltaBordo, 1);
      expect(BaCreazioneTokens.sceltaBordoScelta, 2);
      expect(BaCreazioneTokens.sceltaSegnoLato, BaAccessoTokens.erroreSegnoLato);
      expect(BaCreazioneTokens.sceltaSegnoLato, 22);
    });

    test('i chip: alti 48, distanti 8, a pillola', () {
      expect(BaCreazioneTokens.chipAltezza, 48);
      expect(BaCreazioneTokens.chipGap, 8);
      expect(BaCreazioneTokens.chipRaggio, BaRaggioTokens.pillola);
    });

    test('la descrizione sta in 96 dp', () {
      expect(BaCreazioneTokens.descrizioneAltezza, 96);
    });

    test('il punto di aggancio: alto 48, raggio del riquadro, bordo 1', () {
      expect(BaCreazioneTokens.aggancioAltezza, 48);
      expect(BaCreazioneTokens.aggancioRaggio, BaRaggioTokens.riquadro);
      expect(BaCreazioneTokens.aggancioBordo, 1);
    });

    test('l\'interruttore del «quando» spento: 44 × 26 con il pallino da 16', () {
      expect(BaCreazioneTokens.quandoInterruttoreLarghezza, 44);
      expect(BaCreazioneTokens.quandoInterruttoreAltezza, 26);
      expect(BaCreazioneTokens.quandoPallino, 16);
    });

    test('co-amministratori: uno nel Free, tre nel Pro', () {
      expect(BaCreazioneTokens.coAmministratoriFree, 1);
      expect(BaCreazioneTokens.coAmministratoriPro, 3);
    });

    // Tutto ciò che si tocca sta sopra l'area minima (44 × 44). L'interruttore
    // del «quando» (26 di altezza) è spento e non si può toccare: non è qui.
    test('la scelta, il chip e l\'aggancio non scendono sotto areaMinima', () {
      expect(BaCreazioneTokens.sceltaAltezza, greaterThanOrEqualTo(BaControlloTokens.areaMinima));
      expect(BaCreazioneTokens.chipAltezza, greaterThanOrEqualTo(BaControlloTokens.areaMinima));
      expect(BaCreazioneTokens.aggancioAltezza, greaterThanOrEqualTo(BaControlloTokens.areaMinima));
    });
  });

  group('«Altro» (task 015)', () {
    test('tre punti da 4 con 3 di spazio', () {
      expect(BaBarraAzioniTokens.altroPuntoLato, 4);
      expect(BaBarraAzioniTokens.altroPuntoGap, 3);
    });

    test('il filetto di «Altro» ha la trasparenza di a32, come il filetto dell\'ascolto di gruppo', () {
      expect(BaBarraAzioniTokens.altroBordo.a, closeTo(0.32, 0.005));
      expect(BaBarraAzioniTokens.altroBordo, BaColorTokens.ascoltoGruppoBordo);
    });
  });

  group('coda e attesa (task 015)', () {
    test('l\'interruttore ha la forma di quello del «quando»', () {
      expect(BaCodaTokens.interruttoreLarghezza, BaCreazioneTokens.quandoInterruttoreLarghezza);
      expect(BaCodaTokens.interruttoreAltezza, BaCreazioneTokens.quandoInterruttoreAltezza);
      expect(BaCodaTokens.interruttorePallino, BaCreazioneTokens.quandoPallino);
    });

    test('bordo 1, bordo acceso 2', () {
      expect(BaCodaTokens.interruttoreBordo, 1);
      expect(BaCodaTokens.interruttoreBordoAcceso, 2);
    });

    test('la riga e l\'uscita non scendono sotto areaMinima', () {
      expect(BaCodaTokens.rigaAltezza, greaterThanOrEqualTo(BaControlloTokens.areaMinima));
      expect(BaCodaTokens.uscitaAltezza, greaterThanOrEqualTo(BaControlloTokens.areaMinima));
    });

    test('il gruppo d\'attesa è di 8 al massimo', () {
      expect(BaCodaTokens.gruppoMax, 8);
    });

    test('durate: posto conservato 30 s (Free) e 3 min (Pro), permanenza 60 min, soglia 2 min', () {
      expect(BaCodaTokens.postoConservatoFree, const Duration(seconds: 30));
      expect(BaCodaTokens.postoConservatoPro, const Duration(minutes: 3));
      expect(BaCodaTokens.permanenzaMassima, const Duration(minutes: 60));
      expect(BaCodaTokens.sogliaMomento, const Duration(minutes: 2));
    });

    group('oraDelPosto', () {
      test('sotto la soglia non c\'è un\'ora: 30 secondi e 1 minuto 59', () {
        final persa = DateTime(2026, 11, 13, 21, 40, 50);
        expect(BaCodaTokens.oraDelPosto(persa, BaCodaTokens.postoConservatoFree), isNull);
        expect(BaCodaTokens.oraDelPosto(persa, const Duration(minutes: 1, seconds: 59)), isNull);
      });

      test('da due minuti in su: l\'ora di fine troncata al minuto', () {
        expect(
          BaCodaTokens.oraDelPosto(DateTime(2026, 11, 13, 21, 40, 50), const Duration(minutes: 3)),
          DateTime(2026, 11, 13, 21, 43),
        );
        expect(
          BaCodaTokens.oraDelPosto(DateTime(2026, 11, 13, 21, 40, 0), BaCodaTokens.sogliaMomento),
          DateTime(2026, 11, 13, 21, 42),
        );
        expect(
          BaCodaTokens.oraDelPosto(DateTime(2026, 11, 13, 21, 40, 50), const Duration(minutes: 5)),
          DateTime(2026, 11, 13, 21, 45),
        );
      });

      test('passa la mezzanotte: 23:59:30 + 3 min → 00:02 del giorno dopo', () {
        expect(
          BaCodaTokens.oraDelPosto(DateTime(2026, 11, 13, 23, 59, 30), const Duration(minutes: 3)),
          DateTime(2026, 11, 14, 0, 2),
        );
      });

      test('non promette mai più del reale: mai oltre persa + durata, e senza secondi', () {
        for (var secondo = 0; secondo < 60; secondo++) {
          for (var minuti = 2; minuti <= 60; minuti++) {
            final persa = DateTime(2026, 11, 13, 21, 40, secondo);
            final durata = Duration(minutes: minuti);
            final ora = BaCodaTokens.oraDelPosto(persa, durata)!;
            expect(ora.isAfter(persa.add(durata)), isFalse, reason: '$secondo s + $minuti min');
            expect(ora.second, 0);
            expect(ora.millisecond, 0);
            // E per difetto di meno di un minuto: non toglie più del dovuto.
            expect(persa.add(durata).difference(ora), lessThan(const Duration(minutes: 1)));
          }
        }
      });
    });
  });

  group('posto offerto (task 027, D-042)', () {
    test('la finestra è di 30 secondi e la permanenza massima resta 60 minuti', () {
      expect(BaCodaTokens.postoOffertoFinestra, const Duration(seconds: 30));
      expect(BaCodaTokens.permanenzaMassima, const Duration(minutes: 60));
    });
  });

  group('schermo bloccato (task 027, D-050)', () {
    test('il controllo non scende sotto areaMinima e cresce solo col testo', () {
      expect(BaSchermoBloccatoTokens.controlloAltezza, greaterThanOrEqualTo(BaControlloTokens.areaMinima));
    });

    test('distanza 8, pillola, bordo 1', () {
      expect(BaSchermoBloccatoTokens.controlloGap, 8);
      expect(BaSchermoBloccatoTokens.controlloRaggio, BaRaggioTokens.pillola);
      expect(BaSchermoBloccatoTokens.controlloBordo, 1);
    });
  });

  group('persone, inviti e richiamo (task 030, D-038, D-039, D-041, D-042)', () {
    test('la riga e il campo di ricerca sono alti almeno 56 (minimi: il testo li alza)', () {
      expect(BaPersoneTokens.rigaAltezza, 56);
      expect(BaPersoneTokens.ricercaAltezza, 56);
    });

    test('l\'azione non scende sotto areaMinima, ha il raggio 24 e il bordo sottile', () {
      expect(BaPersoneTokens.azioneAltezza, greaterThanOrEqualTo(BaControlloTokens.areaMinima));
      // Task 032c: 24 (rounded3xl), come le altre azioni testuali; prima era il riquadro (16).
      expect(BaPersoneTokens.azioneRaggio, 24);
      expect(BaPersoneTokens.azioneRaggio, BaRaggioTokens.foglio);
      expect(BaPersoneTokens.azioneBordo, 1);
    });

    test('la sagoma ha il lato di quella del gruppo d\'attesa', () {
      expect(BaPersoneTokens.sagomaLato, BaCodaTokens.gruppoPresenzaLato);
    });

    test('la ricerca filtra da due caratteri (ipotesi)', () {
      expect(BaPersoneTokens.ricercaCaratteriMin, 2);
    });

    test('l\'interruttore del richiamo ha la forma di quello della coda', () {
      expect(BaPersoneTokens.consensoInterruttoreLarghezza, BaCodaTokens.interruttoreLarghezza);
      expect(BaPersoneTokens.consensoInterruttoreAltezza, BaCodaTokens.interruttoreAltezza);
    });

    test('l\'invito scade dopo 7 giorni (ipotesi: l\'interfaccia non mostra il numero)', () {
      expect(BaPersoneTokens.invitoScadenza, const Duration(days: 7));
    });
  });

  group('consolidamento del design (task 032)', () {
    test('titoloSchermata è 28/600, tracking −0,26, e non è la stanza (22)', () {
      expect(BaPrimitiveTokens.text28, 28);
      expect(BaTestoTokens.titoloSchermata.fontSize, 28);
      expect(BaTestoTokens.titoloSchermata.fontWeight, FontWeight.w600);
      expect(BaTestoTokens.titoloSchermata.letterSpacing, -0.26);
      expect(BaTestoTokens.titoloSchermata.height, BaTestoTokens.foglio.height, reason: 'leading tight');
      expect(BaTestoTokens.stanza.fontSize, 22, reason: 'la stanza non cambia');
    });

    test('campo è 20/400 e cifra è 22/400: non sono titoli', () {
      expect(BaTestoTokens.campo.fontSize, 20);
      expect(BaTestoTokens.campo.fontWeight, isNull, reason: '400, il peso normale');
      expect(BaTestoTokens.cifra.fontSize, 22);
      expect(BaTestoTokens.cifra.fontWeight, isNull);
      expect(BaTestoTokens.foglio.fontWeight, FontWeight.w600, reason: 'foglio resta dei titoli');
    });

    test('curvaFoglio è la curva del foglio senza rimbalzo: cubic-bezier(.34,1,.64,1)', () {
      expect(BaMovimentoTokens.curvaFoglio, const Cubic(0.34, 1.0, 0.64, 1.0));
      expect(BaMovimentoTokens.curvaScheda.b, 1.2, reason: 'curvaScheda ha il suo rimbalzo');
      for (var t = 0.0; t <= 1.0; t += 0.01) {
        expect(BaMovimentoTokens.curvaFoglio.transform(t), lessThanOrEqualTo(1.0 + 1e-9), reason: 't=$t');
      }
    });

    test('la scelta, il tratteggio e l\'interruttore hanno i loro token', () {
      expect(BaCreazioneTokens.sceltaPuntoLato, 10);
      expect(BaCreazioneTokens.tratteggioTratto, 6);
      expect(BaCreazioneTokens.tratteggioVuoto, 4);
      expect(BaCreazioneTokens.tratteggioColore, BaColorTokens.ascoltoGruppoBordo);
      // sabbia300 a16: il fondo dell'interruttore acceso, un colore piatto.
      expect(BaCodaTokens.interruttoreFondoAcceso.a, closeTo(0x29 / 255, 0.001));
      expect(BaCodaTokens.interruttoreFondoAcceso.toARGB32() & 0x00FFFFFF, 0xD9CFA8); // 050: resta sabbia300; l'azione chiara è ora il giallo, e l'interruttore non è nella proposta
      expect(BaCodaTokens.interruttorePallinoSpentoOpacita, 0.5);
    });

    test('Sipario (050): un solo giallo, il focus avorio, il lavaggio del DEN e i titoli di Bricolage', () {
      int rgb(Color c) => c.toARGB32() & 0x00FFFFFF;
      expect(rgb(BaColorTokens.azioneChiara), 0xFCD34D);
      expect(BaColorTokens.azioneChiara.a, 1.0);
      expect(BaColorTokens.azioneChiaraPiena.map(rgb), [0xFCD34D, 0xFCD34D]);
      expect(rgb(BaColorTokens.azioneChiaraOmbra), 0xFCD34D);
      expect(BaColorTokens.azioneChiaraOmbra.a, closeTo(0.28, 0.01));
      expect(rgb(BaColorTokens.focusAnello), 0xF4EFE8);
      expect(BaColorTokens.focusAnello.a, 1.0);
      expect(BaLavaggioTokens.opacitaMin, 0.06);
      expect(BaLavaggioTokens.opacitaMax, 0.34);
      final tinta = BaTintaTokens.mazzo.first;
      expect(BaLavaggioTokens.colore(tinta, 0).a, closeTo(0.06, 0.005));
      expect(BaLavaggioTokens.colore(tinta, 1).a, closeTo(0.34, 0.005));
      expect(BaTestoTokens.famigliaTitoli, 'Bricolage Grotesque');
      expect(
        [BaTestoTokens.titoloHome, BaTestoTokens.titoloStanza, BaTestoTokens.titoloHero, BaTestoTokens.titoloScheda, BaTestoTokens.titoloSchedaPiccola].map((t) => t.fontSize),
        [40, 36, 34, 24, 22],
      );
      expect(BaTestoTokens.titoloHome.fontWeight, FontWeight.w700);
      // Gli altri titoli restano Instrument Sans.
      expect(BaTestoTokens.stanza.fontFamily, BaTestoTokens.famiglia);
      expect(BaTestoTokens.titoloSchermata.fontFamily, BaTestoTokens.famiglia);
      // L'ambra #FFC247 non esiste più.
      expect(File('lib/design_system/tokens.dart').readAsStringSync().toUpperCase().contains('FFC247'), isFalse);
    });

    test('azioneSottoDa vale 1,3: da lì le righe di una lista hanno tutte la stessa disposizione (task 036)', () {
      expect(BaPersoneTokens.azioneSottoDa, 1.3);
      expect(BaPersoneTokens.azioneSottoDa, lessThan(BaScalaTokens.maxTesto));
      expect(BaPersoneTokens.azioneSottoDa, greaterThan(1.0), reason: 'a 1,0 niente cambia');
    });
  });

  group('scoperta (task 031, D-038, D-042, D-055)', () {
    test('il segno di «Disponibile» è un punto di 10, quanto sp2_5; sempre accanto alla parola', () {
      expect(BaScopertaTokens.disponibileSegnoLato, 10);
      expect(BaScopertaTokens.disponibileSegnoLato, BaCreazioneTokens.sceltaPuntoLato, reason: 'sp2_5, come il punto interno della scelta');
    });

    test('il punto di aggancio della home: altezza minima 56, raggio 16', () {
      expect(BaScopertaTokens.aggancioAltezzaMin, 56);
      expect(BaScopertaTokens.aggancioRaggio, 16);
      expect(BaScopertaTokens.aggancioAltezzaMin, BaPersoneTokens.rigaAltezza, reason: 'sp14, la stessa minima di una riga di persona');
    });

    test('bordo, tratto e vuoto del punto di aggancio sono quelli del tratteggio esistente', () {
      expect(BaScopertaTokens.aggancioBordo, BaCreazioneTokens.aggancioBordo);
      expect(BaScopertaTokens.aggancioTratto, BaCreazioneTokens.tratteggioTratto);
      expect(BaScopertaTokens.aggancioVuoto, BaCreazioneTokens.tratteggioVuoto);
      expect(BaScopertaTokens.aggancioRaggio, BaCreazioneTokens.aggancioRaggio);
    });

    test('la disponibilità si spegne da sola quando si entra in un DEN (ipotesi, D-055; nessun timer)', () {
      expect(BaScopertaTokens.disponibileSiSpegneAdIngresso, isTrue);
    });

    test('l\'altezza minima della home (56) non è quella del componente di oggi (48): resta da decidere', () {
      expect(BaScopertaTokens.aggancioAltezzaMin, greaterThan(BaCreazioneTokens.aggancioAltezza));
    });
  });

  group('autorizzazione a parlare (task 037, D-056, D-058)', () {
    test('la revoca ha un solo passo di conferma: revocare è facile quanto dare il consenso (ipotesi, legale)', () {
      expect(BaAutorizzazioniTokens.revocaPassiDiConferma, 1);
    });

    test('la revoca da dentro un DEN lascia in ascolto (variante A); la B fa uscire (ipotesi: decide Andrea)', () {
      expect(BaAutorizzazioniTokens.revocaDaDentroRestaInAscolto, isTrue);
    });

    test('la revoca non si agevola: l\'azione ha sempre il filetto, mai la pillola chiara', () {
      expect(BaAutorizzazioniTokens.revocaConFiletto, isTrue);
    });
  });
}
