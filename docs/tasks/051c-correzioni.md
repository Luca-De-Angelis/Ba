# 051c · Correzioni dopo il giro nel prototipo (per Claude Code)

**Data:** 28/12/2026 · **Da:** Luca · **Branch:** la stessa, `task/051c-allinea-sipario`, **prima della PR** · Un commit per punto

## Come procedere
Dammi un piano breve (≤10 righe) e poi procedi senza aspettare il mio OK, **salvo** che serva un token nuovo, un nuovo componente o che una regola dica il contrario: in quel caso fermati e dimmelo. `tokens.dart` non si tocca.

## Correzioni (schede DEN della home)
1. **Stessa altezza.** In **tutte** le righe che scorrono di lato (Temi, Vicino a te, Di chi segui, e ogni altra) le schede hanno la stessa altezza, quella della più alta della riga. Oggi una scheda con otto presenze che vanno a capo e la riga «Perché» è più alta delle altre. Nessuna altezza fissa che tagli: a testo 2,0 deve restare leggibile.
2. **Lucchetto senza parola.** Resta solo l'icona; togli «Aperto». Lo stato lo porta la forma (aperto o chiuso): verifica che i due segni si distinguano senza il colore. Il nome accessibile resta («Aperto: entra chiunque» e il suo opposto).
3. **Persone con il solo numero.** Togli «sul palco» e lascia icona e numero. Il nome accessibile resta «N sul palco».
4. **Il tema diventa un'icona**, nella riga delle informazioni accanto al lucchetto e alle persone: usa le icone dei temi che esistono già (pagina Temi), senza parola. Il nome accessibile è il nome del tema. Nella riga **«Perché:» si toglie il motivo «tema …»**; le proposte con un altro motivo («in italiano», «vicino a te») tengono la loro riga. Se un tema non ha un'icona, dimmelo: non inventarla.

## Decisione da registrare
Nuova, dopo D-066 (il compatto a 2,0 slitta di un numero): sui metadati delle schede DEN (aperto, persone, tema) bastano **segno e nome accessibile, senza parola**; per i DEN proposti per un tema il motivo è l'icona, non più la frase. Eccezione voluta da Luca alla regola «stato = parola e segno» e alla riga di motivo di 031 H1. In `aperte.md`: voce nuova, **Design deve aggiornare** 031 H1, Inventario e glossario.

## Test e documenti
Aggiorna i test che cercano «Aperto», «N sul palco» e «Perché: tema …» (attese cambiate, non tolte; i `expect` per file non scendono). Aggiorna la pagina «Sipario» della galleria, `prototipo.md`, `componenti.md`, `aperte.md`.

## Regole di sempre
Nessun push. Suite ≤65 s (2ª/3ª corsa), base **1257 + 1**, **0** «would not hit test», nessun nuovo `_test.dart`, mai `warnIfMissed: false`, `analyze` pulito. Alla fine: `docs/reports/051c-correzioni.md` (≤12 righe), `codice.diff` ed `elenco-file` su tutta la branch, ultimo commit solo `avvio.md` (le misure le do io).
