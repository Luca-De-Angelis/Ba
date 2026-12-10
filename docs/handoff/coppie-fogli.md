# Le coppie di azioni dei fogli, nel codice (041d, 042c, 047c)

Le 54 coppie classificate dal design nel 041 (`design/handoff/041/changelog.md`, «Le 54 coppie dei fogli»), **riclassificate dal 047** con T9 ter (`design/handoff/047/changelog.md`; `docs/GLOSSARY.md`, «Coppie di azioni» e «La principale chiara nei fogli»), controllate nel codice e provate da un test. **In un foglio con due azioni la principale è `chiara`**; la seconda è `spenta` (**principale + servizio**: «Non ora», «Chiudi», non è una scelta) o `attiva` (**alla pari**: una scelta vera; dal 047 «alla pari» vuol dire principale chiara + seconda attiva, non più «stessa variante»). **Eccezioni** che non cambiano: la revoca (gerarchia invertita), i gesti distruttivi (014 G3 bis, G4), l'azione inattiva (014 G2 bis), le azioni sole, le voci di riga e la barra della stanza. «Entra» dell'avviso di turno (046) è un caso della stessa regola (non è fra le 54).

Esiti: **ok** (il codice è come il design) · **cambiata dal 047c** (la principale era `attiva`, ora `chiara`) · **legale** (consenso/revoca, ipotesi da validare: non si tocca di più) · **non nel codice** (stato non costruito). Dal 047c nessuna coppia diverge.

«Dove» = il componente (`lib/design_system/`) e il chiamante (`lib/prototipo/`). «Prova» = il test che legge le due varianti (`moduli/` = test del componente; `prototipo_*` = test del prototipo). **Pagina con un piede**, non foglio: 030 P4, P6 e V2 (`pagine_persone.dart`, `pagine_richiamo.dart`); il design le conta fra i fogli e qui seguono la stessa regola.

## Alla pari (10): principale chiara + seconda attiva

| Coppia | Dove | Oggi (prima · seconda) | Atteso | Esito |
|---|---|---|---|---|
| 015 K6; 031 H4, N8 | `BaFoglioPassaDiQua`; `fogli_coda.dart` | **chiara** · attiva (era attiva · attiva) | chiara · attiva | cambiata (moduli/fogli_coda, prototipo_e) |
| 015 W1; 039 M1 | `BaFoglioAspettaConAltri`; `fogli_coda.dart` | **chiara** · attiva | chiara · attiva | cambiata (moduli/fogli_coda, prototipo_b) |
| 030 I2 | `BaFoglioInvito.valido`; `fogli_invito.dart` | **chiara** · attiva | chiara · attiva | cambiata (moduli/foglio_invito) |
| 030 R1 | `pagine_persone.dart` (`BaFoglio.richiesta`, permesso rubrica) | **chiara** · attiva | chiara · attiva | cambiata, legale (prototipo_c) |
| 031 N1, Z1 | `BaRichiestaPermesso`; `fogli_avvisi.dart` | **chiara** · attiva (imposte) | chiara · attiva | cambiata, legale (moduli/richiesta_permesso, prototipo_e) |
| 037 G1 | `pagine_autorizzazioni.dart` (fine registrazione) | **chiara** · attiva | chiara · attiva | cambiata (prototipo_f, prototipo_test) |

## Revoca (3): gerarchia invertita

| Coppia | Dove | Oggi (sopra · sotto) | Atteso | Esito |
|---|---|---|---|---|
| 037 R1, D1, D3 | `BaConfermaRevoca` (pagina e foglio) | **«Non ora» chiara** · «Revoca l'autorizzazione» **spenta** (era revoca attiva sopra, «Non ora» attiva sotto) | «Non ora» chiara sopra, revoca spenta sotto | cambiata, legale: una revoca spenta è meno evidente di un consenso (GDPR art. 7 comma 3; A42) (moduli/conferma_revoca, prototipo_f, prototipo_test) |

## Principale chiara + servizio (38)

| Coppia | Dove | Oggi (prima · seconda) | Atteso | Esito |
|---|---|---|---|---|
| 013 P1–P4 | `BaFoglioPassi` (passi al volo); `fogli_partecipante.dart` | chiara · spenta | chiara · spenta | ok (moduli/passi_partecipante). P4 (consenso): legale |
| 014 C1, C1 bis, C2, C2 bis, C2 ter, C3, C4, C5 | `BaPassiCreazione`; `fogli_creazione.dart` | chiara · spenta | chiara · spenta | ok (moduli/passi_creazione) |
| 014 R1, R2 | `BaFoglioPassi` (passi al volo); `fogli_partecipante.dart` | chiara · spenta | chiara · spenta | ok (moduli/passi_partecipante). R2 (consenso): legale |
| 014 S2 | `BaPassiCreazione.nonCreato` («Riprova»); `fogli_creazione.dart` | chiara · spenta | chiara · spenta | ok (moduli/passi_creazione) |
| 014 G5 | `BaFoglioGestisci.descrizione` («Salva»); `fogli_gestione.dart` | chiara · spenta | chiara · spenta | ok (moduli/foglio_gestisci) |
| 014 D1 | `BaFoglioSottoDen`; `fogli_creazione.dart` | chiara · spenta | chiara · spenta | ok (moduli/foglio_gestisci) |
| 030 S1, S2 | `BaPassiCreazione.invitati` + `BaSelettorePersone`; `fogli_creazione.dart` | chiara · spenta | chiara · spenta | ok (moduli/passi_creazione) |
| 037 R3 | `BaFoglioPassi` (rientro con il flusso completo); `fogli_partecipante.dart` | chiara · spenta | chiara · spenta | ok (moduli/passi_partecipante) |
| 037 G2 | `BaFoglioPassi` (consenso «Acconsento e continuo»); `fogli_partecipante.dart` | chiara · spenta | chiara · spenta | ok, legale (moduli/passi_partecipante) |
| 015 K2, K2 bis, K2 ter | `BaFoglioMettitiInCoda`; `fogli_coda.dart` | **chiara** · spenta (era attiva · spenta) | chiara · spenta | cambiata (moduli/fogli_coda) |
| 039 A2 | `BaFoglioMettitiInAttesa`; `fogli_coda.dart` | **chiara** · spenta | chiara · spenta | cambiata (moduli/fogli_coda) |
| 039 K1 ter | `BaFoglioTettoCode`; `fogli_coda.dart` | **chiara** · spenta («Chiudi») | chiara · spenta | cambiata (moduli/fogli_coda) |
| 039 T1 | `BaFoglioTurnoScaduto`; `fogli_coda.dart` | **chiara** · spenta («Chiudi») | chiara · spenta | cambiata (moduli/fogli_coda) |
| 031 D2, L2, L2 bis | `BaFoglio.richiesta` («Accendi», «Invita», «Crea un DEN» · «Non ora»); `fogli_scoperta.dart` | **chiara** · spenta | chiara · spenta | cambiata (prototipo_d) |
| 031 N2 | `BaRichiestaPermesso.dopoIlRifiuto`; `fogli_avvisi.dart` | **chiara** · spenta («Chiudi») | chiara · spenta | cambiata (moduli/richiesta_permesso, prototipo_e) |
| 030 C4 | `BaFoglio.richiesta` («Avvisa Marta» · «Non ora»); `pagine_richiamo.dart` | **chiara** · spenta | chiara · spenta | cambiata (prototipo_c) |
| 030 V2 | **pagina con un piede**, «Chi può trovarmi» («Salva» · «Non ora»); `pagine_richiamo.dart` | **chiara** · spenta | chiara · spenta | cambiata (prototipo_c) |
| 014 G2; 030 S3 | `BaFoglioGestisci.coAmministratori` («Aggiungi un co-amministratore» · «Chiudi»); `fogli_gestione.dart` | **chiara** · spenta | chiara · spenta | cambiata (moduli/foglio_gestisci) |
| 030 P4, P6 | **pagine con un piede**, «Aggiungi persone» («Invita con un link», «Riprova»; footer «Chiudi»); `pagine_persone.dart` | **chiara** · spenta | chiara · spenta | cambiata (prototipo_c) |
| 030 P3 | «Nessun suggerito»: **nel prototipo non c'è il pulsante «Invita con un link»** (solo la frase); nessuna coppia da cambiare | — | chiara · spenta | non nel codice (il pulsante c'è solo in P4, nessun risultato) |

## Principale a filetto + servizio, esenti da T9 ter (3)

| Coppia | Dove | Oggi (prima · seconda) | Atteso | Esito |
|---|---|---|---|---|
| 014 G3 bis, G4 | `BaFoglioGestisci.conferma`; `fogli_gestione.dart` | attiva · spenta | attiva · spenta | ok, **gesti distruttivi** (moduli/foglio_gestisci) |
| 014 G2 bis | `BaFoglioGestisci.coAmministratoriAlLimite`; `fogli_gestione.dart` | attiva (inattiva) · spenta («Chiudi») | attiva · spenta | ok, **azione inattiva**: una chiara invita a fare (moduli/foglio_gestisci) |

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
- **Id senza una schermata propria nel prototipo.** 030 S3 (co-amministratore) condivide le azioni di G2; 030 P3 («Nessun suggerito», dove il design mette l'unica azione «Invita con un link») nel prototipo non ha quel pulsante: la riga dice quale.
- **«Chiudi» da solo** (K1 «Le tue code», pagine con la sola «Indietro») non è una coppia e non è in tabella.
- **La principale.** Dal 047 la regola è anche sulla principale (T9 ter: chiara). 014 G2 bis: il 041 la dava chiara, il 042 la corregge (a filetto: un'azione inattiva non è chiara; A130 chiusa) e il 047 la lascia esente.
- **014 S1.** Il 043 lo dichiara un **foglio** (il prototipo del design lo mostra sopra l'elenco, con il velo); nel codice non esiste e non si costruisce (D-042): la riga resta «non nel codice» (A134 chiusa).
- **047c: l'ordine della revoca.** Il design la mostra con «Non ora» sopra; il codice di prima aveva «Revoca» sopra. Dal 047c segue il design (Luca).
- **047c: pagine con un piede** (030 V2, P4, P6) trattate come i fogli; il design le conta fra i fogli.
