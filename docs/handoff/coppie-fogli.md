# Le coppie di azioni dei fogli, nel codice (041d)

Le 54 coppie classificate dal design nel 041 (`design/handoff/041/changelog.md`, «Le 54 coppie dei fogli»; `docs/GLOSSARY.md`, «Coppie di azioni»), controllate nel codice e provate da un test. **Alla pari** = `attiva` + `attiva`. **Principale + servizio** = la principale (`chiara` o `attiva`) e la seconda `spenta` («Non ora», «Chiudi»: non è una scelta). Il 041d allinea **solo la seconda azione**; la variante della principale, i consensi e «Ho capito» si elencano, non si cambiano.

Esiti: **ok** (il codice è come il design) · **cambiata** (la seconda era `attiva`, ora `spenta`) · **diverge: principale** (la principale non è come il design; non cambiata, **A130**) · **legale** (consenso/revoca, ipotesi da validare: non si tocca) · **A126** («Ho capito»: domanda aperta).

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

## Principale chiara + servizio (22)

| Coppia | Dove | Oggi (prima · seconda) | Atteso | Esito |
|---|---|---|---|---|
| 013 P1–P4 | `BaFoglioPassi` (passi al volo); `fogli_partecipante.dart` | chiara · spenta | chiara · spenta | ok (moduli/passi_partecipante). P4 (consenso): legale |
| 014 C1, C1 bis, C2, C2 bis, C2 ter, C3, C4, C5 | `BaPassiCreazione`; `fogli_creazione.dart` | chiara · spenta | chiara · spenta | ok (moduli/passi_creazione) |
| 014 R1, R2 | `BaFoglioPassi` (passi al volo); `fogli_partecipante.dart` | chiara · spenta | chiara · spenta | ok (moduli/passi_partecipante). R2 (consenso): legale |
| 014 S2 | `BaPassiCreazione.nonCreato` («Riprova»); `fogli_creazione.dart` | chiara · spenta | chiara · spenta | ok (moduli/passi_creazione) |
| 014 G5 | `BaFoglioGestisci.descrizione` («Salva»); `fogli_gestisci.dart` | chiara · spenta | chiara · spenta | ok (moduli/foglio_gestisci) |
| 014 D1 | `BaFoglioSottoDen`; `fogli_creazione.dart` | chiara · spenta | chiara · spenta | ok (moduli/foglio_gestisci) |
| 014 G2 bis | `BaFoglioGestisci.coAmministratoriAlLimite`; `fogli_gestisci.dart` | **attiva** · spenta | chiara · spenta | **diverge: principale** (A130); la seconda è ok (moduli/foglio_gestisci) |
| 030 S1, S2 | `BaPassiCreazione.invitati` + `BaSelettorePersone`; `fogli_creazione.dart` | chiara · spenta | chiara · spenta | ok (moduli/passi_creazione) |
| 037 R3 | `BaFoglioPassi` (rientro con il flusso completo); `fogli_partecipante.dart` | chiara · spenta | chiara · spenta | ok (moduli/passi_partecipante) |
| 037 G2 | `BaFoglioPassi` (consenso «Acconsento e continuo»); `fogli_partecipante.dart` | chiara · spenta | chiara · spenta | ok, legale (moduli/passi_partecipante) |

## Principale a filetto + servizio (19)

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
| 014 G3 bis, G4 | `BaFoglioGestisci.conferma`; `fogli_gestisci.dart` | attiva · spenta | attiva · spenta | ok (moduli/foglio_gestisci) |
| 014 G2 | `BaFoglioGestisci.coAmministratori`; `fogli_gestisci.dart` | attiva · spenta («Chiudi») | attiva · spenta | ok (moduli/foglio_gestisci) |
| 030 P3, P4, P6, S3 | pagine «Aggiungi persone» (`pagine_persone.dart`: «Invita con un link», «Riprova»; footer «Chiudi»); S3 = `BaFoglioGestisci.coAmministratori` | attiva · spenta | attiva · spenta | ok (prototipo_c; P4 e P6 provate, P3 e S3 coperte dallo stesso footer e da G2) |

## Azione sola

| Coppia | Dove | Oggi | Atteso | Esito |
|---|---|---|---|---|
| «Ho capito» (013, 015 S1, 030 I3, I3 bis) | `BaFoglioCodaPiena` (attiva); `BaFoglioInvito.scaduto`/`.annullato` (chiara) | attiva (015) / chiara (030) | a filetto | **A126** (aperta: non si cambia) |

## Dove il design tace

- **Quali sono «fogli».** Il design conta tra le coppie dei fogli anche pagine a due azioni (030 P3, P4, P6, V2; 037 R3): qui sono trattate come i fogli.
- **I passi hanno tre azioni** (principale · «Indietro» · «Non ora»). La coppia è principale · «Non ora»; «Indietro» è `spenta` come «Non ora».
- **Id senza una schermata propria nel prototipo.** 030 P3 (persona aggiunta) e S3 (co-amministratore) condividono azioni con altre schermate: la riga dice quale.
- **«Chiudi» da solo** (K1 «Le tue code», pagine con la sola «Indietro») non è una coppia e non è in tabella.
- **La principale.** Il design la classifica ma non ne fa una regola: dove diverge (G2 bis) si elenca (A130).
