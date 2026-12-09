# Le coppie di azioni dei fogli, nel codice (041d, 042c)

Le 54 coppie classificate dal design nel 041 (`design/handoff/041/changelog.md`, «Le 54 coppie dei fogli»; `docs/GLOSSARY.md`, «Coppie di azioni»), controllate nel codice e provate da un test. **Alla pari** = `attiva` + `attiva`. **Principale + servizio** = la principale (`chiara` o `attiva`) e la seconda `spenta` («Non ora», «Chiudi»: non è una scelta). Il 041d ha allineato **solo la seconda azione**; il 042 ha deciso la principale di 014 G2 bis (a filetto: vale il codice) e «Ho capito» (042c). I consensi (legale) non si toccano.

Esiti: **ok** (il codice è come il design) · **cambiata** (la seconda era `attiva`, ora `spenta`) · **legale** (consenso/revoca, ipotesi da validare: non si tocca) · **non nel codice** (stato non costruito). Dal 042 nessuna coppia diverge.

«Dove» = il componente (`lib/design_system/`) e il chiamante (`lib/prototipo/`). «Prova» = il test che legge le due varianti (`moduli/` = test del componente; `prototipo_*` = test del prototipo).

## Alla pari (13) — provate dalla 041c

| Coppia | Dove | Oggi (prima · seconda) | Atteso | Esito |
|---|---|---|---|---|
| 015 K6; 031 H4, N8 | `BaFoglioPassaDiQua`; `fogli_coda.dart` | attiva · attiva | alla pari | ok (moduli/fogli_coda) |
| 015 W1; 039 M1 | `BaFoglioAspettaConAltri`; `fogli_coda.dart` | attiva · attiva | alla pari | ok (moduli/fogli_coda, prototipo_b) |
| 030 I2 | `BaFoglioInvito.valido`; `fogli_invito.dart` | attiva · attiva | alla pari | ok (moduli/foglio_invito) |
| 030 R1 | `pagine_persone.dart` (`BaFoglio.richiesta`, permesso rubrica) | attiva · attiva | alla pari | ok, legale (prototipo_c) |
| 031 N1, Z1 | `BaRichiestaPermesso`; `fogli_avvisi.dart` | attiva · attiva (imposte) | alla pari | ok, legale (moduli/richiesta_permesso) |
| 037 G1 | `pagine_autorizzazioni.dart` (fine registrazione) | attiva · attiva | alla pari | ok (prototipo_f) |
| 037 R1, D1, D3 | `BaConfermaRevoca` (pagina e foglio) | attiva · attiva | alla pari | ok, legale (moduli/conferma_revoca) |

## Principale chiara + servizio (21)

| Coppia | Dove | Oggi (prima · seconda) | Atteso | Esito |
|---|---|---|---|---|
| 013 P1–P4 | `BaFoglioPassi` (passi al volo); `fogli_partecipante.dart` | chiara · spenta | chiara · spenta | ok (moduli/passi_partecipante). P4 (consenso): legale |
| 014 C1, C1 bis, C2, C2 bis, C2 ter, C3, C4, C5 | `BaPassiCreazione`; `fogli_creazione.dart` | chiara · spenta | chiara · spenta | ok (moduli/passi_creazione) |
| 014 R1, R2 | `BaFoglioPassi` (passi al volo); `fogli_partecipante.dart` | chiara · spenta | chiara · spenta | ok (moduli/passi_partecipante). R2 (consenso): legale |
| 014 S2 | `BaPassiCreazione.nonCreato` («Riprova»); `fogli_creazione.dart` | chiara · spenta | chiara · spenta | ok (moduli/passi_creazione) |
| 014 G5 | `BaFoglioGestisci.descrizione` («Salva»); `fogli_gestisci.dart` | chiara · spenta | chiara · spenta | ok (moduli/foglio_gestisci) |
| 014 D1 | `BaFoglioSottoDen`; `fogli_creazione.dart` | chiara · spenta | chiara · spenta | ok (moduli/foglio_gestisci) |
| 030 S1, S2 | `BaPassiCreazione.invitati` + `BaSelettorePersone`; `fogli_creazione.dart` | chiara · spenta | chiara · spenta | ok (moduli/passi_creazione) |
| 037 R3 | `BaFoglioPassi` (rientro con il flusso completo); `fogli_partecipante.dart` | chiara · spenta | chiara · spenta | ok (moduli/passi_partecipante) |
| 037 G2 | `BaFoglioPassi` (consenso «Acconsento e continuo»); `fogli_partecipante.dart` | chiara · spenta | chiara · spenta | ok, legale (moduli/passi_partecipante) |

## Principale a filetto + servizio (20)

| Coppia | Dove | Oggi (prima · seconda) | Atteso | Esito |
|---|---|---|---|---|
| 015 K2, K2 bis, K2 ter | `BaFoglioMettitiInCoda`; `fogli_coda.dart` | attiva · spenta | attiva · spenta | ok (moduli/fogli_coda) |
| 039 A2 | `BaFoglioMettitiInAttesa`; `fogli_coda.dart` | attiva · spenta | attiva · spenta | ok (moduli/fogli_coda) |
| 039 K1 ter | `BaFoglioTettoCode`; `fogli_coda.dart` | attiva · spenta («Chiudi») | attiva · spenta | ok (moduli/fogli_coda) |
| 039 T1 | `BaFoglioTurnoScaduto`; `fogli_coda.dart` | attiva · spenta («Chiudi») | attiva · spenta | ok (moduli/fogli_coda) |
| 031 D2 | `BaFoglio.richiesta` («Accendi» · «Non ora»); `fogli_scoperta.dart` | attiva · **spenta** (era attiva · attiva) | attiva · spenta | **cambiata** (prototipo_d) |
| 031 L2 | `BaFoglio.richiesta` («Invita» · «Non ora»); `fogli_scoperta.dart` | attiva · **spenta** (era attiva · attiva) | attiva · spenta | **cambiata** (prototipo_d) |
| 031 L2 bis | `BaFoglio.richiesta` («Crea un DEN» · «Non ora»); `fogli_scoperta.dart` | attiva · **spenta** (era attiva · attiva) | attiva · spenta | **cambiata** (prototipo_d) |
| 031 N2 | `BaRichiestaPermesso.dopoIlRifiuto`; `fogli_avvisi.dart` | attiva · spenta («Chiudi») | attiva · spenta | ok (moduli/richiesta_permesso, prototipo_e) |
| 030 C4 | `BaFoglio.richiesta` («Avvisa Marta» · «Non ora»); `pagine_richiamo.dart` | attiva · spenta | attiva · spenta | ok (prototipo_c) |
| 030 V2 | pagina «Chi può trovarmi» («Salva» · «Non ora»); `pagine_richiamo.dart` | attiva · spenta | attiva · spenta | ok (prototipo_c) |
| 014 G2 bis | `BaFoglioGestisci.coAmministratoriAlLimite`; `fogli_gestisci.dart` | attiva · spenta («Chiudi») | attiva · spenta | ok (042: a filetto, un'azione inattiva non è chiara; moduli/foglio_gestisci) |
| 014 G3 bis, G4 | `BaFoglioGestisci.conferma`; `fogli_gestisci.dart` | attiva · spenta | attiva · spenta | ok (moduli/foglio_gestisci) |
| 014 G2 | `BaFoglioGestisci.coAmministratori`; `fogli_gestisci.dart` | attiva · spenta («Chiudi») | attiva · spenta | ok (moduli/foglio_gestisci) |
| 030 P3, P4, P6, S3 | pagine «Aggiungi persone» (`pagine_persone.dart`: «Invita con un link», «Riprova»; footer «Chiudi»); S3 = `BaFoglioGestisci.coAmministratori` | attiva · spenta | attiva · spenta | ok (prototipo_c; P4 e P6 provate, P3 e S3 coperte dallo stesso footer e da G2) |

## Azione sola: «Ho capito» (042, A126)

Regola (`BaRegole` 1): **a filetto (`attiva`) se il foglio si chiude anche toccando fuori; chiara solo dove la pagina non si supera senza il gesto.**

| Dove | Componente e file | Oggi | Atteso | Motivo e esito |
|---|---|---|---|---|
| 013 A3 (onboarding) | pagina «Ho capito» (`pagine_accesso.dart`) | chiara | chiara | pagina senza velo: l'unica uscita è il gesto. ok |
| 014 S1 (limite di DEN attivi) | **non nel codice** | — | a filetto (è un foglio, 043) | stato futuro del Pro (D-042): non si costruisce, nessuna traccia nel codice né nel prototipo. Per il 043 è un foglio sopra il percorso, si chiude toccando fuori, «Ho capito» a filetto (A134 chiusa) |
| 015 S1 (coda piena) | `BaFoglioCodaPiena`; `fogli_coda.dart` | attiva | a filetto | si chiude toccando fuori (test, 040c). ok |
| 030 I3 (invito scaduto) | `BaFoglioInvito.scaduto`; `fogli_invito.dart` | **attiva** (era chiara) | a filetto | si chiude toccando fuori (test, 042c). **cambiata** |
| 030 I3 bis (invito annullato) | `BaFoglioInvito.annullato`; `fogli_invito.dart` | **attiva** (era chiara) | a filetto | si chiude toccando fuori (test, 042c). **cambiata** |

## Dove il design tace

- **Quali sono «fogli».** Il design conta tra le coppie dei fogli anche pagine a due azioni (030 P3, P4, P6, V2; 037 R3): qui sono trattate come i fogli.
- **I passi hanno tre azioni** (principale · «Indietro» · «Non ora»). La coppia è principale · «Non ora»; «Indietro» è `spenta` come «Non ora».
- **Id senza una schermata propria nel prototipo.** 030 P3 (persona aggiunta) e S3 (co-amministratore) condividono azioni con altre schermate: la riga dice quale.
- **«Chiudi» da solo** (K1 «Le tue code», pagine con la sola «Indietro») non è una coppia e non è in tabella.
- **La principale.** Il design la classifica ma la regola è sulla seconda azione. 014 G2 bis: il 041 la dava chiara, il 042 la corregge (a filetto: vale il codice, A130 chiusa).
- **014 S1.** Il 043 lo dichiara un **foglio** (il prototipo del design lo mostra sopra l'elenco, con il velo); nel codice non esiste e non si costruisce (D-042): la riga resta «non nel codice» (A134 chiusa).
