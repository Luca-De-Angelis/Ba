// L'elenco dei DEN (task 024a, prototipi 013 A6 e 014 E1): l'intestazione «DEN» con
// «in ascolto» o «puoi parlare» (037 N1, N2), le righe (viva, spenta, su invito), la riga
// «Impostazioni ›» e l'azione «Crea un DEN». Il tocco di una riga porta nella stanza
// **come pubblico** (D-006). Un DEN privato su invito si vede solo da chi può parlare
// (D-041). L'elenco ha **un'azione sola** in fondo (014b); le impostazioni sono una
// riga, non un'azione: proposta del task 024, nessun documento dice da dove si aprono.
//
// La scoperta (task 024d, 031): l'elenco diventa la home di chi ascolta, con «Proposti per te» (le righe con
// il motivo: tema o lingua scelti) e «Aperti ora»; da acceso, la riga di stato di «Disponibile a chiacchierare»
// in cima, con «Spegni». «Crea un DEN» resta l'unica azione; «Aggiungi persone ›» e «Impostazioni ›» restano
// le due righe in fondo (proposta di Luca, D-055). I punti di aggancio (G14, G07, G13) si vedono solo se li
// accende il pannello dello strumento.
//
// «Crea un DEN» (task 024b): senza l'autorizzazione a parlare passa prima dal flusso
// al volo (014 R1–R2) e poi dai passi della creazione; con l'autorizzazione apre subito i passi (C1–C5).
// **La home di Sipario (task 050c, 031 H1):** il logo C22 a sinistra (senza il titolo «DEN»), i filtri a pillole, «In
// primo piano», le righe che scorrono di lato (Temi, Vicino a te, Di chi segui) e «Aperti ora». «Crea un DEN», «Aggiungi
// persone» e «Impostazioni» sono ora le icone della barra in basso (Crea, Persone, Io): le righe in fondo non ci sono più,
// i flussi sono gli stessi. «Di chi segui» è con dati finti e **ipotesi di Luca**: esiste «seguire»? chi può vedere che
// sei sul palco? (decisione di prodotto aperta, `aperte.md`).
import 'package:flutter/widgets.dart';

import '../design_system/chip_scelta.dart';
import '../design_system/icone.dart';
import '../design_system/logo.dart';
import '../design_system/scheda_den.dart';
import '../design_system/marcatore.dart';
import '../design_system/messaggio.dart';
import '../design_system/pillola.dart';
import '../design_system/punto_aggancio.dart';
import '../design_system/riga_impostazione.dart';
import '../design_system/tokens.dart';
import 'barra_nav.dart';
import 'icone_temi.dart';
import 'pagina_base.dart';
import 'stato.dart';
import 'testi.dart';
import 'util.dart';

class PaginaElenco extends StatelessWidget {
  const PaginaElenco({super.key});

  /// Quante voci al massimo sul palco (D-001): l'intensità del lavaggio è in proporzione.
  static const int _palcoMassimo = 8;

  @override
  Widget build(BuildContext context) {
    final stato = ProtoScope.of(context);
    final tablet = BaLayoutTokens.tabletDi(context);
    final tutti = [for (final d in stato.denVisibili) if (_passaIlFiltro(stato, d)) d];
    final primo = tutti.where((d) => d.palco.isNotEmpty).firstOrNull;
    final resto = [for (final d in tutti) if (d != primo) d];
    final temi = [for (final d in resto) if (stato.proposto(d)) d];
    final vicini = [for (final d in resto) if (!temi.contains(d) && stato.marcaPosizione(d) != null) d];
    final aperti = [for (final d in resto) if (!temi.contains(d) && !vicini.contains(d)) d];
    final seguiti = _seguiti(stato);
    final colonna = BaLayoutTokens.larghezzaColonna(MediaQuery.sizeOf(context).width);
    // Le schede delle righe di lato: la colonna meno tre passi, così la successiva si intravede.
    final larghezzaScheda = colonna - 3 * BaSpazioTokens.xxxl;
    return PaginaProto(
      nome: T.elencoNome,
      intestazione: _Intestazione(marcatore: stato.puoParlare ? T.puoiParlare : T.seiAscoltatore, tablet: tablet),
      corpo: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ..._statoDisponibile(stato),
            ..._statoPosizione(stato),
            // Dopo una revoca da dentro un DEN con la variante B (si esce): una frase ferma, nessuna spinta (037 D4).
            if (stato.revocaFatta == EsitoRevoca.uscitoDalDen) ...const [Frase(T.haiRevocato, evidenza: true), SizedBox(height: BaSpazioTokens.m)],
            _Filtri(stato: stato),
            const SizedBox(height: BaSpazioTokens.xl),
            if (stato.reteHomeFallisce) ...[
              const BaMessaggio(testo: T.reteHomeErrore, variante: BaVarianteMessaggio.errore),
              const SizedBox(height: BaSpazioTokens.m),
              pillola(T.riprova, stato.cambiaReteHome),
            ] else
              // Scegliendo un filtro le righe si ricompongono in 200 ms (`ricompattamento`, 051c); la spunta della pillola è subito.
              _Ricompatta(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
              if (primo != null) ...[
                _Titolo(T.primoPiano),
                _scheda(stato, primo, grande: true, motivo: stato.motivoDi(primo)),
                const SizedBox(height: BaSpazioTokens.xl),
              ],
              _Titolo(T.rigaTemi),
              _riga(
                temi.isEmpty ? null : [for (final d in temi) _scheda(stato, d, larghezza: larghezzaScheda, motivo: stato.motivoDi(d))],
                vuoto: stato.denProposti.isEmpty ? T.nessunaProposta : T.nessunDenFiltro,
              ),
              _Titolo(T.rigaVicino),
              _riga(
                vicini.isEmpty ? null : [for (final d in vicini) _scheda(stato, d, larghezza: larghezzaScheda)],
                vuoto: T.vicinoVuoto,
              ),
              _Titolo(T.rigaSegui),
              _riga(
                seguiti.isEmpty ? null : [for (final (p, d) in seguiti) _schedaSeguito(stato, p, d, larghezzaScheda)],
                vuoto: T.seguiVuoto,
              ),
              _Titolo(T.apertiOra),
              if (aperti.isEmpty)
                const Padding(padding: EdgeInsets.only(bottom: BaSpazioTokens.l), child: Frase(T.nessunDenFiltro))
              else if (tablet)
                LayoutBuilder(
                  builder: (context, c) {
                    final w = (c.maxWidth - BaSpazioTokens.l) / 2;
                    return Wrap(spacing: BaSpazioTokens.l, runSpacing: BaSpazioTokens.l, children: [for (final d in aperti) _scheda(stato, d, larghezza: w)]);
                  },
                )
              else
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [for (final d in aperti) Padding(padding: const EdgeInsets.only(bottom: BaSpazioTokens.l), child: _scheda(stato, d))],
                ),
                  ],
                ),
              ),
            if (stato.agganciVisibili) ...const [
              SizedBox(height: BaSpazioTokens.m),
              BaPuntoAggancio(titolo: T.aggancioEvidenza, sottotitolo: 'G14'),
              SizedBox(height: BaSpazioTokens.s),
              BaPuntoAggancio(titolo: T.aggancioAvvisi, sottotitolo: 'G07'),
              SizedBox(height: BaSpazioTokens.s),
              BaPuntoAggancio(titolo: T.aggancioPreferiti, sottotitolo: 'G13'),
              SizedBox(height: BaSpazioTokens.m),
            ],
          ],
        ),
      ],
      piede: const BarraProto(),
    );
  }

  bool _passaIlFiltro(StatoProto stato, Den d) => switch (stato.filtroHome) {
        T.filtroTutti => true,
        T.filtroVicino => stato.marcaPosizione(d) != null,
        T.filtroItaliano => d.lingua == 'italiano',
        final tema => d.tema == tema,
      };

  /// «Di chi segui» (**dati finti**, ipotesi di Luca): la prima persona sul palco di alcuni DEN. Non esiste ancora un
  /// «seguire» né una regola su chi può vedere che sei sul palco: vedi `aperte.md`.
  List<(Persona, Den)> _seguiti(StatoProto stato) =>
      [for (final d in stato.denVisibili.where((d) => d.palco.isNotEmpty).take(3)) (d.palco.first, d)];

  /// Una riga che scorre di lato: le schede una accanto all'altra, o la frase di una riga vuota.
  Widget _riga(List<Widget>? schede, {required String vuoto}) {
    if (schede == null) return Padding(padding: const EdgeInsets.only(bottom: BaSpazioTokens.xl), child: Frase(vuoto));
    return Padding(
      padding: const EdgeInsets.only(bottom: BaSpazioTokens.xl),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        // Le schede di una riga hanno la stessa altezza, quella della più alta (051c, D-067): nessuna altezza fissa,
        // a testo grande la più alta cresce e le altre la seguono.
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [for (var i = 0; i < schede.length; i++) ...[if (i > 0) const SizedBox(width: BaSpazioTokens.m), schede[i]]],
          ),
        ),
      ),
    );
  }

  Widget _scheda(StatoProto stato, Den d, {bool grande = false, double? larghezza, String? motivo}) {
    final n = d.palco.length;
    final posizione = stato.marcaPosizione(d);
    final chi = d.suInvito ? T.infoSuInvito : '${T.infoAperto}: entra chiunque';
    return BaSchedaDen(
      nome: d.nome,
      semanticsLabel: T.schedaEtichetta(d.nome, chi, n, tema: d.tema),
      tinta: d.palco.isEmpty ? 0 : d.palco.first.tinta,
      tinte: d.palco.isEmpty ? const [0] : [for (final p in d.palco) p.tinta],
      sagome: [for (final p in d.palco) p.sagoma],
      intensita: n / _palcoMassimo,
      inCorso: n > 0 ? T.inCorso : null,
      informazioni: [
        // Lucchetto e persone: solo il segno (e il numero), il nome accessibile dice il resto (051c, D-067).
        BaInfoScheda(icona: d.suInvito ? BaTipoIcona.lucchettoChiuso : BaTipoIcona.lucchettoAperto, nome: chi),
        if (posizione != null) BaInfoScheda(icona: BaTipoIcona.segnaposto, nome: posizione == 'vicino a te' ? T.infoVicino : T.infoZona, parola: posizione == 'vicino a te' ? T.infoVicino : T.infoZona),
        if (n > 0) BaInfoScheda(icona: BaTipoIcona.persone, nome: T.infoSulPalco(n), parola: '$n'),
        // Il tema: solo l'icona, il nome accessibile è il nome del tema (053c, D-069).
        if (iconaDelTema(d.tema) case final icona?) BaInfoScheda(icona: icona, nome: d.tema!),
      ],
      frase: n == 0 ? d.frase : null,
      motivo: motivo,
      grande: grande,
      larghezza: larghezza,
      onTap: () => stato.entraInDen(d),
    );
  }

  Widget _schedaSeguito(StatoProto stato, Persona p, Den d, double larghezza) => BaSchedaDen(
        nome: p.nome,
        semanticsLabel: '${p.nome}, ${T.seguiSulPalco}',
        tinta: p.tinta,
        tinte: [p.tinta],
        sagome: [p.sagoma],
        intensita: 0.5,
        inCorso: T.inCorso,
        informazioni: const [BaInfoScheda(icona: BaTipoIcona.persone, nome: T.seguiSulPalco, parola: T.seguiSulPalco)],
        larghezza: larghezza,
        onTap: () => stato.entraInDen(d),
      );

  /// La riga di stato di «Disponibile a chiacchierare» (D4), o l'errore con il suo rimedio se con «Nessuno» in
  /// «Chi può trovarmi» non ti trova nessuno (D5).
  List<Widget> _statoDisponibile(StatoProto stato) {
    if (!stato.disponibile) return const [];
    if (stato.disponibileMaIntrovabile) {
      return [
        const BaMessaggio(testo: T.disponibileIntrovabile, variante: BaVarianteMessaggio.errore),
        const SizedBox(height: BaSpazioTokens.s),
        pillola(T.cambiaChiPuoTrovarmi, () => stato.vai(const Rotta(Pagina.chiPuoTrovarmi)), variante: BaVariantePillola.attiva),
        const SizedBox(height: BaSpazioTokens.m),
      ];
    }
    return [
      BaRigaImpostazione.stato(
        titolo: T.statoDisponibileTitolo,
        frase: T.statoDisponibileFrase,
        azione: T.spegni,
        semanticsLabel: T.spegni,
        onAzione: () => stato.impostaDisponibile(false),
      ),
      const SizedBox(height: BaSpazioTokens.m),
    ];
  }

  /// La posizione rifiutata (Z2): si usa la zona abituale e lo si dice, con la zona e «Cambia». Nessuna colpa, nessuna
  /// distanza; i DEN della zona hanno «zona abituale» nel marcatore.
  List<Widget> _statoPosizione(StatoProto stato) {
    if (stato.permessoPosizione != PermessoSistema.negato) return const [];
    return [
      BaRigaImpostazione.stato(
        titolo: T.viciniTitolo,
        frase: T.zonaAbitualeMessaggio(stato.zona),
        azione: T.cambia,
        semanticsLabel: T.cambia,
        onAzione: () => stato.vai(const Rotta(Pagina.zona)),
      ),
      const SizedBox(height: BaSpazioTokens.m),
    ];
  }
}

class _Intestazione extends StatelessWidget {
  const _Intestazione({required this.marcatore, required this.tablet});
  final String marcatore;
  final bool tablet;

  @override
  Widget build(BuildContext context) {
    // 48 dp a 375, 60 a 744 (050 §5).
    final lato = tablet ? BaSpazioTokens.xxs * 15 : BaControlloTokens.coppia;
    return Semantics(
      header: true,
      container: true,
      child: Row(
        children: [
          BaLogo(lato: lato, semanticsLabel: T.logoNome),
          const SizedBox(width: BaSpazioTokens.m),
          // A testo grande il marcatore va a capo invece di sbordare.
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                const BaIcona(tipo: BaTipoIcona.cuffie, lato: BaSpazioTokens.xxl, colore: BaColorTokens.testoSecondo),
                const SizedBox(width: BaSpazioTokens.s),
                Flexible(child: BaMarcatore(testo: marcatore)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Il titolo di una riga o di una sezione (Bricolage, 22).
class _Titolo extends StatelessWidget {
  const _Titolo(this.testo);
  final String testo;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: BaSpazioTokens.m),
        child: Semantics(
          header: true,
          child: Text(testo, textScaler: TextScaler.linear(BaScalaTokens.titolo(context)), style: BaTestoTokens.titoloSchedaPiccola.copyWith(color: BaColorTokens.testoPrimo)),
        ),
      );
}

/// I filtri a pillole: Tutti, Vicino a te, In italiano e i temi scelti. Il filtro scelto ha il bordo marcato.
class _Filtri extends StatelessWidget {
  const _Filtri({required this.stato});
  final StatoProto stato;

  @override
  Widget build(BuildContext context) {
    final nomi = [T.filtroTutti, T.filtroVicino, T.filtroItaliano, ...stato.temi];
    return Semantics(
      container: true,
      label: T.filtriNome,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            for (final n in nomi) ...[
              BaChipScelta(testo: n, icona: iconaDelTema(n), scelto: stato.filtroHome == n, onTap: () => stato.scegliFiltroHome(n)),
              const SizedBox(width: BaSpazioTokens.s),
            ],
          ],
        ),
      ),
    );
  }
}

/// Le righe sotto i filtri: quando cambiano altezza (un filtro tolto o messo) si ricompongono con
/// `BaMovimentoTokens.righeHome` (= `ricompattamento`, 200 ms), dall'alto; con «riduci movimento» subito (D-066). Animazione
/// implicita, niente `Timer`.
class _Ricompatta extends StatelessWidget {
  const _Ricompatta({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return AnimatedSize(
      alignment: Alignment.topCenter,
      duration: BaMovimentoTokens.durata(context, BaMovimentoTokens.righeHome),
      curve: BaMovimentoTokens.curvaRigheHome,
      child: child,
    );
  }
}
