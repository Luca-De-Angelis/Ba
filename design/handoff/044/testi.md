# Task 044 — Testi (punti 2 e 3)

I testi tedeschi sono da far rivedere ai madrelingua; per en, es e fr si decide solo la forma.

## Punto 2 · «persona bloccata» (chiave `presenzaBloccata`)

Forma: **prefisso** in tutte le lingue, nome dopo i due punti. Il chiamante compone «, sul palco» dopo.

| Lingua | Testo | Note |
| --- | --- | --- |
| it | Persona bloccata: {nome} | già nel codice; con «, sul palco»: «Persona bloccata: Dario V., sul palco» |
| de | Blockierte Person: {nome} | era «{nome}, blockiert»; con «, auf der Bühne»: «Blockierte Person: Dario V., auf der Bühne» |
| en | forma a prefisso: «Blocked person: {name}» | da rivedere (era «{name}, blocked») |
| es | forma a prefisso: «Persona bloqueada: {nombre}» | da rivedere (già a prefisso senza i due punti) |
| fr | forma a prefisso: «Personne bloquée : {nom}» | da rivedere (spazio non separabile U+00A0 prima dei due punti, 045; era «{nom}, personne bloquée») |

Motivo: una sola forma in tutte le lingue; il tipo («persona bloccata») prima del nome, come l'italiano e come una voce di lista letta da uno screen reader. Nessun «da te», nessun testo che dica chi ha bloccato.

## Punto 3 · il «!» a testo 1,2 (de)

| Chiave | Italiano | Tedesco | Note |
| --- | --- | --- | --- |
| `bloccate.riga.errore` | ! Sblocco non riuscito | ! Nicht entsperrt | era «! Entsperren misslungen»; a 1,2 due righe, il «!» con «Nicht» |
| `bloccate.riga.fatto` | ✓ Sblocco fatto | ✓ Entsperrt | invariato: fa coppia con «! Nicht entsperrt» |

Misure del codice (font vero, 360 dp): colonna di nome e stato 112,9 dp a 1,0 e 93,4 dp a 1,2; «! Nicht entsperrt» 104,3 dp a 1,0, 125,2 a 1,2, 135,6 a 1,3, 208,6 a 2,0.
