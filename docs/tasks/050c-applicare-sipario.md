# 050c · Applicare la direzione Sipario (per Claude Code)

**Data:** 27/12/2026 · **Da:** Luca · **Branch:** `task/050c-sipario` · **Prima il piano, poi il mio OK**

## Cosa si fa
Portare nel prototipo e nel design system la direzione **A «Sipario»** (consegna `BA-050b.zip`, da mettere in `Import/`, che non si committa). Non cambiano flussi, testi dei pulsanti né decisioni (D-061…D-063). Cambiano aspetto, home, movimento e tono. Il brief vince sul design (D-001).

## Eccezione sui token (decisione di Luca)
Per **questo task** puoi applicare la proposta di `copie-di-lettura-md-050/proposta-token-050.md` a `tokens.dart`, e **solo quella**: `azione/chiara` e `azione/chiara-piena` → `#FCD34D`, scala titoli T5, nuovi `den/lavaggio` e `azione/chiara-ombra`. Tieni **identiche** la copia di design e quella dell'app. Nel report dai il **nuovo sha256**: lo porto a Design. Registra l'eccezione in `docs/DECISIONS.md` (decisione nuova, dopo D-063).

## Cosa copiare, cosa fare nel codice
1. **Documenti di design:** copia da `BA-050b` solo ciò che cambia, per hash (`handoff/050/`, copie md). Un commit.
2. **Colore:** il giallo `#FCD34D` è l'unica chiara e il logo. L'ambra `#FFC247` non esiste più. Testo scuro `#100F0E` sulla chiara.
3. **Tipografia:** titoli Bricolage Grotesque 700 (home 40, stanza 36, hero 34, schede 24–22), corpo Instrument Sans, marcatori IBM Plex Mono. **Controlla** i font già nel progetto e la licenza: Design non l'ha verificata.
4. **Home (031 H1):** logo C22 a sinistra senza titolo «DEN», filtri a pillole, «In primo piano», righe orizzontali (Temi, Vicino a te, **Di chi segui**), «Aperti ora». Barra in basso **solo icone**: Home, Cerca, «Crea un DEN» (la chiara), Persone, Io, con nomi per screen reader. Il logo è ricostruito dal PDF: usalo e segnalo come provvisorio.
5. **Stanza, palco, avviso espanso:** lavaggio con le tinte delle presenze, titoli, informazioni con icona e parola (lucchetto «Aperto», segnaposto «Vicino», «N sul palco»), giallo nell'avviso; i testi dell'avviso non cambiano. Etichetta **«Torna in stanza»** confermata.
6. **«Di chi segui»:** dentro il prototipo **con dati finti**, come ipotesi di Luca. Segnala in `aperte.md` che è una **decisione di prodotto aperta** (esiste «seguire»? chi può vedere che sei sul palco?), non chiusa.
7. **Movimento:** durate e curve della tabella 050; con «riduci animazioni» solo dissolvenza, il punto «in corso» fermo.
8. **Docs:** `docs/handoff/prototipo.md`, `avvio.md`, `regole.md`, `GLOSSARY`, `aperte.md`.

## Nel piano dimmi
- Dove **Cerca**, **Persone** e **Io** non hanno una destinazione già pronta: non inventare flussi, proponi.
- Quali test cambiano per la nuova home e come mantieni i `expect` per file (non devono diminuire).
- Come gestisci i font e dove stanno i due `tokens.dart`.

## Regole di sempre
Un commit per punto, nessun push. Suite ≤65 s (2ª/3ª run), 1244 + 1 skipped, **0** «would not hit test», 66 moduli, nessun nuovo `_test.dart`, mai `warnIfMissed: false`. `analyze` pulito. «La linea è caduta» non esiste nel codice: non crearla. Alla fine: elenco-file, `docs/reports/050c.md`, `codice.diff`, ultimo commit solo `avvio.md`.
