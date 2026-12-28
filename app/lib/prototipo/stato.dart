// Lo stato finto del prototipo navigabile (task 024), tutto in memoria: il tipo di
// account, il nickname, i DEN e le persone di prova, la stanza in cui si è e il
// proprio ruolo, il microfono, le persone bloccate e la pila delle pagine.
// **Nessuna persistenza**: ricaricare la pagina riparte dal login.
//
// Niente dipendenze: `ChangeNotifier` e `InheritedNotifier` stanno in widgets.dart.
// Niente timer: ogni cambiamento è una chiamata di un metodo, provocata da un
// tocco nel prodotto o da un tasto del pannello dello strumento.
import 'package:flutter/widgets.dart';

import '../design_system/tokens.dart';

/// Com'è andata l'ultima revoca dell'autorizzazione (037): fuori da un DEN, da dentro restando in ascolto (variante A)
/// o uscendo dal DEN (variante B).
enum EsitoRevoca { fuoriDaUnDen, restaInAscolto, uscitoDalDen }

/// Il proprio ruolo nella stanza in cui si è.
/// [inAttesa]: si aspetta un DEN **vuoto** (039, D-060); [inCoda]: un DEN pieno.
enum Ruolo { pubblico, inCoda, inAttesa, sulPalco }

/// Il posto offerto a chi è in coda (015 K4). Nessun conto alla rovescia: scade quando il pannello dice che
/// scade, e **alla scadenza si esce dalla coda** (039 T1, D-060: sostituisce la K4 bis del 015, dove si restava).
enum Posto { nessuno, offerto }

/// L'account chiuso dalla moderazione (027): B1 «Account chiuso» o B1 bis «Blocco temporaneo».
enum Chiusura { chiuso, sospeso }

/// Che cosa dice il banner delle notifiche: un posto che si libera (K3), un richiamo (K7), un invito (030) o un avviso
/// su un DEN (031 N6: dice il tema, mai una persona).
enum TipoBanner { postoLibero, attesaVuoto, richiamo, invito, avviso }

/// Lo stato di un invito (030 I2, I3, I3 bis): valido, scaduto (dopo 7 giorni, ipotesi) o annullato.
enum StatoInvito { valido, scaduto, annullato }

/// Le pagine **fuori dall'app** dell'invito per chi non ha BA (030 I4, I5): la mail e la pagina d'arrivo.
enum FuoriApp { nessuna, mail, pagina }

/// Dopo la linea persa: il posto c'era ancora (P2) o è stato preso (P3).
enum Ritorno { nessuno, postoRimasto, postoPreso }

/// Le pagine intere del prototipo.
enum Pagina {
  email,
  codice,
  onboarding,
  termini,
  nickname,
  elenco,
  stanza,
  impostazioni,
  bloccate,
  // Le persone (024c): aggiungerle, la rubrica, chi può trovarmi, il richiamo.
  aggiungiPersone,
  rubrica,
  chiPuoTrovarmi,
  chiPuoiAvvisare,
  chiPuoAvvisarti,
  // La scoperta (024d): i temi e le lingue dei DEN che si scelgono.
  temi,
  lingue,
  zona,
  // L'autorizzazione a parlare (037): la pagina, la conferma della revoca e il passo facoltativo a fine registrazione.
  autorizzazioni,
  revoca,
  vuoiParlare,
}

/// Il permesso della rubrica (030 R1–R3): non ancora chiesto, rifiutato (senza colpa) o dato.
enum PermessoRubrica { nonChiesto, rifiutato, consentito }

/// Il permesso di sistema di una cosa che l'app chiede (notifiche, posizione; 031 N1–N5, Z1–Z2): non ancora chiesto,
/// dato o negato. Un «Non ora» vale come negato, senza colpa.
enum PermessoSistema { nonChiesto, consentito, negato }

/// Chi può trovarmi (030 V2). Parte «Chi conosco» (ipotesi del 030).
enum Visibilita { nessuno, conosco, tutti }

/// Una pagina nella pila: la pagina e, per la stanza, il DEN.
@immutable
class Rotta {
  const Rotta(this.pagina, {this.den});

  final Pagina pagina;
  final String? den;

  @override
  bool operator ==(Object other) => other is Rotta && other.pagina == pagina && other.den == den;

  @override
  int get hashCode => Object.hash(pagina, den);
}

/// Una persona di prova: nome, iniziali e gli indici di tinta e sagoma.
@immutable
class Persona {
  const Persona(this.id, this.nome, this.iniziali, this.tinta, this.sagoma);

  final String id;
  final String nome;
  final String iniziali;
  final int tinta;
  final int sagoma;
}

/// Un DEN di prova.
@immutable
class Den {
  const Den({
    required this.id,
    required this.nome,
    required this.palco,
    required this.inAscolto,
    this.suInvito = false,
    this.frase,
    this.codaPiena = false,
    this.creatoDaMe = false,
    this.descrizione = '',
    this.tema,
    this.lingua,
    this.zona,
    this.vicino = false,
  });

  final String id;
  final String nome;

  /// Chi sta sul palco (da 0 a 8).
  final List<Persona> palco;
  final int inAscolto;
  final bool suInvito;
  final String? frase;

  /// La coda è piena adesso (015 S1): non ci si mette in coda.
  final bool codaPiena;

  /// Creato da chi usa il prototipo: «Gestisci» e il sotto-DEN (014, D-043).
  final bool creatoDaMe;
  final String descrizione;

  /// Il tema e la lingua del DEN (024d, 031): da loro nasce il motivo di «Proposti per te». Vuoti nei DEN
  /// creati da chi usa il prototipo.
  final String? tema;
  final String? lingua;

  /// La zona del DEN e se è vicino a chi guarda l'elenco con la posizione consentita (024e, 031 Z2): "vicino a te" o
  /// "zona abituale" nel marcatore della riga. Mai una distanza.
  final String? zona;
  final bool vicino;
}

const List<Persona> _personeDiProva = [
  Persona('sl', 'Sara L.', 'SL', 0, 0),
  Persona('mb', 'Marta B.', 'MB', 1, 1),
  Persona('ah', 'Andrea H.', 'AH', 2, 2),
  Persona('tr', 'Tommaso R.', 'TR', 3, 3),
  Persona('gt', 'Giulia T.', 'GT', 4, 4),
  Persona('nv', 'Nico V.', 'NV', 5, 0),
  Persona('lc', 'Luca C.', 'LC', 6, 1),
  Persona('dm', 'Davide M.', 'DM', 7, 2),
];

/// Quando sono state bloccate le persone di partenza (041: data approssimativa, in sans, mai un timestamp).
const Map<String, String> _quandoDiProva = {'dv': 'in aprile', 'gr': 'a marzo', 'st': 'stasera'};

/// Le tre persone bloccate di partenza (001: «Dario V.», «Giulio R.»).
const List<Persona> _bloccateDiProva = [
  Persona('dv', 'Dario V.', 'DV', 8, 3),
  Persona('gr', 'Giulio R.', 'GR', 9, 4),
  Persona('st', 'Sara T.', 'ST', 10, 0),
];

/// I DEN di prova (013 A6, 004): «Cucina di notte» con cinque sul palco, «Fra due
/// turni» con due, «Radio insonni» vuoto e, solo per chi può parlare, «Corridoio
/// lungo» su invito.
final List<Den> denDiProva = [
  Den(
    id: 'cucina',
    nome: 'Cucina di notte',
    palco: _personeDiProva.sublist(0, 5),
    inAscolto: 14,
    tema: 'Cucina',
    lingua: 'italiano',
    zona: 'Milano nord',
    vicino: true,
  ),
  Den(id: 'fra', nome: 'Fra due turni', palco: _personeDiProva.sublist(5, 7), inAscolto: 6, tema: 'Musica', lingua: 'italiano', zona: 'Milano nord', vicino: true),
  const Den(id: 'radio', nome: 'Radio insonni', palco: [], inAscolto: 3, frase: 'Vuoto. Puoi restare e ti avviso.', tema: 'Notte', lingua: 'tedesco', zona: 'Milano sud'),
  Den(id: 'corridoio', nome: 'Corridoio lungo', palco: _personeDiProva.sublist(2, 4), inAscolto: 4, suInvito: true, tema: 'Musica', lingua: 'italiano', zona: 'Monza'),
  // Il palco è pieno (8): «Mettiti in coda» (015 K2). In «Serra» anche la coda è piena (S1).
  Den(id: 'tavolo', nome: 'Tavolo lungo', palco: _personeDiProva, inAscolto: 9, tema: 'Notte', lingua: 'italiano', zona: 'Milano nord'),
  Den(id: 'serra', nome: 'Serra', palco: _personeDiProva, inAscolto: 12, codaPiena: true, tema: 'Sport', lingua: 'inglese', zona: 'Milano sud'),
  // Il DEN del richiamo (015 K7): pubblico.
  Den(id: 'famiglia', nome: 'Famiglia', palco: _personeDiProva.sublist(0, 2), inAscolto: 5, tema: 'Sport', lingua: 'italiano', zona: 'Monza'),
  // Il DEN privato dell'invito (030): si entra solo su invito, fra il pubblico (D-041).
  Den(id: 'cena', nome: 'Cena senza fretta', palco: _personeDiProva.sublist(2, 5), inAscolto: 5, suInvito: true, tema: 'Cucina', lingua: 'italiano', zona: 'Milano nord'),
  // Un DEN privato con il palco pieno: la coda usa lo stesso «Mettiti in coda» (nessuna schermata nuova).
  Den(id: 'salotto', nome: 'Salotto', palco: _personeDiProva, inAscolto: 3, suInvito: true, tema: 'Notte', lingua: 'italiano', zona: 'Milano sud'),
];

class StatoProto extends ChangeNotifier {
  StatoProto();

  /// Il Navigator della cornice: serve a chi sta fuori dalle pagine (il banner) per aprire
  /// un foglio **dentro** la cornice e non sopra tutta la finestra.
  final GlobalKey<NavigatorState> chiaveNavigatore = GlobalKey<NavigatorState>();

  // ------------------------------------------------------------- navigazione

  /// La pila delle pagine: l'ultima è quella che si vede. Parte dal login.
  List<Rotta> _pila = const [Rotta(Pagina.email)];
  List<Rotta> get pila => _pila;
  Rotta get corrente => _pila.last;

  void vai(Rotta r) {
    _lasciaPagina();
    _pila = [..._pila, r];
    notifyListeners();
  }

  void sostituisci(Rotta r) {
    _lasciaPagina();
    _pila = [..._pila.sublist(0, _pila.length - 1), r];
    notifyListeners();
  }

  /// Toglie la pagina in cima (se non è l'ultima rimasta).
  void indietro() {
    if (_pila.length < 2) return;
    _lasciaPagina();
    _pila = _pila.sublist(0, _pila.length - 1);
    notifyListeners();
  }

  /// La pagina in cima è stata tolta dal Navigator (gesto «indietro» del sistema).
  void rimossa(Rotta r) {
    if (_pila.length > 1 && _pila.last == r) {
      _lasciaPagina();
      _pila = _pila.sublist(0, _pila.length - 1);
      notifyListeners();
    }
  }

  void azzera(Rotta r) {
    _lasciaPagina();
    _pila = [r];
    notifyListeners();
  }

  // ------------------------------------------------------------- l'account

  /// L'autorizzazione a parlare (037, D-056): non è un tipo di account. Chi non l'ha data ascolta; chi l'ha data può
  /// comunque ascoltare, senza essere registrato. Parte falsa; la dà il flusso al volo (013 P1–P4) o il passo
  /// facoltativo a fine registrazione (G1, D-057) e la toglie la revoca; tornare al login la azzera.
  bool haAutorizzazione = false;
  String nickname = '';
  String email = '';
  bool onboardingFatto = false;

  /// Chi ha l'autorizzazione può parlare (sale sul palco o si mette in coda senza rifare il flusso).
  bool get puoParlare => haAutorizzazione;

  void impostaEmail(String valore) {
    email = valore;
    notifyListeners();
  }

  /// Dopo il consenso a parlare l'autorizzazione è data (D-056): niente cambio di account e niente nuovo accesso.
  void daiLAutorizzazione() {
    haAutorizzazione = true;
    revocaFatta = null;
    notifyListeners();
  }

  /// La revoca dell'autorizzazione (037 R1–R3, D1–D4, D-056, D-058): **un solo passo** di conferma (il token
  /// `revocaPassiDiConferma`), che il chiamante ha già avuto; questo metodo toglie l'autorizzazione e basta: non
  /// cancella nulla, e per riaverla si rifà il flusso completo (013 P1–P4).
  ///
  /// Fuori da un DEN la pagina torna a «senza autorizzazione». Da dentro, con la variante **A** (il valore del token,
  /// la proposta di Luca) si resta in ascolto: se parlavi scendi dal palco e il microfono si spegne, e si esce dalle
  /// code, perché non si può più parlare. Con la **B** si esce dal DEN e si torna all'elenco. Nessun timer: la frase
  /// ferma resta finché non cambia lo stato.
  void revocaLAutorizzazione() {
    if (!haAutorizzazione) return;
    haAutorizzazione = false;
    if (denCorrente == null) {
      revocaFatta = EsitoRevoca.fuoriDaUnDen;
    } else {
      code = [];
      posto = Posto.nessuno;
      postoDen = null;
      if (banner?.tipo == TipoBanner.postoLibero) banner = null;
      if (revocaDaDentroRestaInAscolto) {
        palco = [for (final p in palco) if (p.id != 'io') p];
        ruolo = Ruolo.pubblico;
        micAcceso = false;
        lineaPersa = false;
        postoPreso = false;
        inGruppo = false;
        // Si torna alla stanza, sopra la quale stavano le impostazioni e la pagina della revoca.
        final i = _pila.lastIndexWhere((r) => r.pagina == Pagina.stanza);
        if (i >= 0) _pila = _pila.sublist(0, i + 1);
        revocaFatta = EsitoRevoca.restaInAscolto;
      } else {
        denCorrente = null;
        invitoDa = null;
        invitoDen = null;
        _azzeraStanza();
        _pila = const [Rotta(Pagina.elenco)];
        revocaFatta = EsitoRevoca.uscitoDalDen;
      }
    }
    notifyListeners();
  }

  /// Quale variante della revoca da dentro un DEN (D-056, aperto: decide Andrea con lo sviluppo). Il valore di
  /// partenza è quello del token; il tasto del pannello lo cambia per provare anche la B.
  bool revocaDaDentroRestaInAscolto = BaAutorizzazioniTokens.revocaDaDentroRestaInAscolto;

  void cambiaVarianteRevoca() {
    revocaDaDentroRestaInAscolto = !revocaDaDentroRestaInAscolto;
    notifyListeners();
  }

  /// L'esito dell'ultima revoca, per la frase ferma «Hai revocato l'autorizzazione.» (nessun timer: si toglie quando
  /// cambia lo stato: si dà di nuovo l'autorizzazione, si entra in una stanza, si torna al login).
  EsitoRevoca? revocaFatta;

  /// Dopo il nickname: il passo facoltativo «Vuoi poter parlare?» (037 G1, D-057). Da qui si va all'elenco con
  /// [finisciAccesso], dando prima l'autorizzazione o no.
  void vaiAlPassoParlare(String nome) {
    nickname = nome;
    onboardingFatto = true;
    azzera(const Rotta(Pagina.vuoiParlare));
  }

  /// Fine dell'accesso: si arriva all'elenco, in ascolto o, se si è data l'autorizzazione a parlare, con la possibilità
  /// di parlare (D-031, D-056).
  void finisciAccesso(String nome) {
    nickname = nome;
    onboardingFatto = true;
    azzera(const Rotta(Pagina.elenco));
    // L'invito per chi non ha BA (030 I6): dopo l'accesso si entra nel DEN, fra il pubblico, senza passare dall'elenco.
    if (invitoPendente) {
      invitoPendente = false;
      final d = denPerId('cena');
      if (d != null) entraPerInvito(d, 'marta');
    }
  }

  /// «Esci da BA»: si torna al login; lo stato riparte.
  void esciDaBa() {
    haAutorizzazione = false;
    revocaFatta = null;
    email = '';
    nickname = '';
    denCorrente = null;
    _azzeraStanza();
    den..clear()..addAll(denDiProva);
    code = [];
    postoDen = null;
    posto = Posto.nessuno;
    banner = null;
    invitoDa = null;
    invitoDen = null;
    fuoriApp = FuoriApp.nessuna;
    invitoPendente = false;
    schermoBloccato = false;
    bloccate = [..._bloccateDiProva];
    _sbloccateInPagina = [];
    _quandoBloccata = {..._quandoDiProva};
    _azzeraScoperta();
    azzera(const Rotta(Pagina.email));
  }

  // ------------------------------------------------------------- l'elenco e la stanza

  /// I DEN: una copia, perché quelli creati e terminati non cambino i DEN di prova.
  final List<Den> den = [...denDiProva];

  /// I DEN che l'elenco mostra: un privato su invito solo a chi può parlare (D-041).
  List<Den> get denVisibili => [for (final d in den) if (!d.suInvito || puoParlare || d.creatoDaMe) d];

  Den? denCorrente;

  /// Chi sta sul palco della stanza in cui si è (con me, se sono sul palco).
  List<Persona> palco = const [];
  Ruolo ruolo = Ruolo.pubblico;
  bool micAcceso = false;

  /// Chi sta parlando adesso (l'anello), se qualcuno parla. In «Cucina di notte» parla
  /// Marta B. (004); la simulazione «qualcuno parla» lo cambia.
  String? parla;

  static const int palcoMax = 8;

  /// Il profilo di chi usa il prototipo, sulla sagoma «io».
  Persona get io {
    final lettera = nickname.isEmpty ? 'IO' : nickname.substring(0, 1).toUpperCase();
    return Persona('io', nickname.isEmpty ? 'Tu' : nickname, lettera, 11, 1);
  }

  /// Il palco con cui si entra: se a un posto in coda si è liberato un posto, ne ha uno libero.
  List<Persona> _palcoDi(Den d) {
    if (postoDen == d.id && posto == Posto.offerto && d.palco.length >= palcoMax) {
      return d.palco.sublist(0, d.palco.length - 1);
    }
    return [...d.palco];
  }

  /// Chi prende il posto che si libera o che si perde: la prima persona di prova che non è sul palco.
  Persona? _rimpiazzo() {
    for (final p in _personeDiProva) {
      if (!palco.any((x) => x.id == p.id)) return p;
    }
    return null;
  }

  void _azzeraStanza() {
    palco = const [];
    ruolo = Ruolo.pubblico;
    micAcceso = false;
    parla = null;
    inGruppo = false;
    lineaPersa = false;
    postoPreso = false;
    ritorno = Ritorno.nessuno;
    inPausa = false;
    passaggioDa = null;
    uscitaAttesaDen = null;
  }

  /// Entra in una stanza **come pubblico** (D-006), con il microfono spento; chi è già in coda lì ci resta.
  void entraInDen(Den d) {
    _alIngressoInUnDen();
    revocaFatta = null;
    denCorrente = d;
    _azzeraStanza();
    palco = _palcoDi(d);
    ruolo = _ruoloPer(d.id);
    parla = d.id == 'cucina' ? 'mb' : null;
    if (banner != null && banner!.den == d.id) banner = null;
    vai(Rotta(Pagina.stanza, den: d.id));
  }

  /// Esce dalla stanza e torna all'elenco. Chi è in coda **resta in coda** (015: «Le tue code»).
  void esciDallaStanza() {
    denCorrente = null;
    invitoDa = null;
    invitoDen = null;
    _azzeraStanza();
    if (corrente.pagina == Pagina.stanza) {
      indietro();
    } else {
      notifyListeners();
    }
  }

  /// «Passa» (015 K6): si lascia questo DEN per quello, a un posto solo alla volta (D-042).
  void passaA(Den d) {
    _alIngressoInUnDen();
    revocaFatta = null;
    if (banner != null && banner!.den == d.id) banner = null;
    denCorrente = d;
    _azzeraStanza();
    palco = _palcoDi(d);
    ruolo = _ruoloPer(d.id);
    final r = Rotta(Pagina.stanza, den: d.id);
    if (corrente.pagina == Pagina.stanza) {
      sostituisci(r);
    } else {
      vai(r);
    }
  }

  /// Sale sul palco **a microfono spento** (D-007).
  void saliSulPalco() {
    if (ruolo == Ruolo.sulPalco || palco.length >= palcoMax) return;
    palco = [...palco, io];
    final id = denCorrente?.id;
    if (id != null) {
      code = [for (final c in code) if (c != id) c];
      attese = [for (final a in attese) if (a != id) a];
      if (postoDen == id) {
        postoDen = null;
        posto = Posto.nessuno;
      }
      if (banner != null && banner!.den == id) banner = null;
    }
    uscitaAttesaDen = null;
    ruolo = Ruolo.sulPalco;
    micAcceso = false;
    inGruppo = false;
    ritorno = Ritorno.nessuno;
    notifyListeners();
  }

  void scendiDalPalco() {
    passaggioDa = null;
    palco = [for (final p in palco) if (p.id != 'io') p];
    ruolo = Ruolo.pubblico;
    micAcceso = false;
    lineaPersa = false;
    postoPreso = false;
    notifyListeners();
  }

  /// Accende o spegne il microfono. Dal telefono bloccato **non si accende** (D-025);
  /// senza il permesso non si accende (chi chiama apre il foglio del permesso).
  void cambiaMic() {
    if (ruolo != Ruolo.sulPalco || lineaPersa) return;
    if (!micAcceso && (schermoBloccato || !permessoMic)) return;
    micAcceso = !micAcceso;
    notifyListeners();
  }

  // ------------------------------------------------------------- la coda (015)

  /// I DEN in cui si è in coda, nell'ordine in cui ci si è messi.
  List<String> code = [];

  /// «Fammi entrare automaticamente» (K2): al posto libero si sale da soli, a microfono spento (K5).
  bool ingressoAutomatico = false;

  /// «Aspetta con altri» (K2 ter): scelto nel foglio, e dopo «Entra nel gruppo» (W1) si è nel gruppo.
  bool aspettaConAltri = false;
  bool inGruppo = false;

  /// La capacità di aspettare con altri: solo chi ce l'ha vede la riga (K2 ter). Nel prototipo
  /// è un interruttore del pannello: nessun documento dice da dove viene.
  bool capacitaAspettare = false;

  void cambiaCapacita() {
    capacitaAspettare = !capacitaAspettare;
    if (!capacitaAspettare) aspettaConAltri = false;
    notifyListeners();
  }

  void impostaIngressoAutomatico(bool v) {
    ingressoAutomatico = v;
    notifyListeners();
  }

  void impostaAspettaConAltri(bool v) {
    aspettaConAltri = v;
    notifyListeners();
  }

  /// Il palco è pieno: chi è nel pubblico si può mettere in coda (K2).
  bool get palcoPieno => palco.length >= palcoMax;

  Den? denPerId(String id) {
    for (final d in den) {
      if (d.id == id) return d;
    }
    return null;
  }

  /// I DEN in cui si aspetta un DEN **vuoto** (039 A: «In attesa»), nell'ordine in cui ci si è messi. Non
  /// escludono le code e viceversa: nel frattempo si fa altro (D-060).
  List<String> attese = [];

  /// Quante code e attese sono aperte insieme: il tetto le conta tutte, e il numero non si mostra mai.
  int get codeAperte => code.length + attese.length;

  /// Il tetto: un parametro (`BaCodaTokens.codeContemporaneePartenza`, ipotesi 15; fra 10 e 20).
  bool get tettoRaggiunto => codeAperte >= BaCodaTokens.codeContemporaneePartenza;

  /// Il palco di questa stanza è vuoto: nessuno sta parlando, si può aspettare qualcuno (039 A1).
  bool get denVuoto => denCorrente != null && palco.isEmpty;

  Ruolo _ruoloPer(String id) => code.contains(id)
      ? Ruolo.inCoda
      : attese.contains(id)
          ? Ruolo.inAttesa
          : Ruolo.pubblico;

  /// «Mettiti in coda»: si resta nel pubblico, in coda. [ingruppo]: dopo «Entra nel gruppo» (W1). Oltre il tetto non fa
  /// niente (chi chiama apre prima «Hai molte code aperte»).
  void mettitiInCoda({bool ingruppo = false}) {
    final d = denCorrente;
    if (d == null || d.codaPiena || ruolo != Ruolo.pubblico || tettoRaggiunto) return;
    code = [...code, d.id];
    ruolo = Ruolo.inCoda;
    inGruppo = ingruppo;
    ritorno = Ritorno.nessuno;
    notifyListeners();
  }

  /// «Mettiti in coda di nuovo» (039 T1): dal foglio del turno scaduto, anche se ora si è altrove.
  void mettitiInCodaDi(String id) {
    final d = denPerId(id);
    if (d == null || d.codaPiena || code.contains(id) || tettoRaggiunto) return;
    code = [...code, id];
    if (denCorrente?.id == id && ruolo == Ruolo.pubblico) ruolo = Ruolo.inCoda;
    notifyListeners();
  }

  /// «Mettiti in attesa» (039 A2): un DEN vuoto, che arrivi qualcuno. Si resta nel pubblico.
  void mettitiInAttesa() {
    final d = denCorrente;
    if (d == null || ruolo != Ruolo.pubblico || !denVuoto || tettoRaggiunto || attese.contains(d.id)) return;
    attese = [...attese, d.id];
    ruolo = Ruolo.inAttesa;
    notifyListeners();
  }

  /// «Esci dall'attesa»: da K1, dalla stanza o dall'avviso. Resta una frase che lo dice (A4).
  void esciDallAttesa(String id) {
    attese = [for (final a in attese) if (a != id) a];
    if (denCorrente?.id == id && ruolo == Ruolo.inAttesa) {
      ruolo = Ruolo.pubblico;
      uscitaAttesaDen = id;
    }
    if (banner != null && banner!.den == id && banner!.tipo == TipoBanner.attesaVuoto) banner = null;
    notifyListeners();
  }

  /// Il DEN da cui si è appena usciti dall'attesa: la stanza dice «Hai lasciato l'attesa di …» (A4).
  String? uscitaAttesaDen;

  /// «Esci dalla coda»: da K1 o dalla stanza.
  void esciDallaCoda(String id) {
    code = [for (final c in code) if (c != id) c];
    if (denCorrente?.id == id && ruolo == Ruolo.inCoda) {
      ruolo = Ruolo.pubblico;
      inGruppo = false;
    }
    if (postoDen == id) {
      postoDen = null;
      posto = Posto.nessuno;
    }
    if (banner != null && banner!.den == id && banner!.tipo == TipoBanner.postoLibero) banner = null;
    notifyListeners();
  }

  void lasciaIlGruppo() {
    inGruppo = false;
    notifyListeners();
  }

  // ------------------------------------------------------------- il posto offerto (015 K3–K6)

  /// Il DEN in cui si è liberato un posto, e che cosa ne è (offerto o scaduto).
  String? postoDen;
  Posto posto = Posto.nessuno;

  /// Il posto offerto o scaduto di **questa** stanza.
  Posto get postoQui => postoDen != null && postoDen == denCorrente?.id ? posto : Posto.nessuno;

  /// C'è una coda in cui un posto si può liberare.
  bool get puoLiberarePosto => code.isNotEmpty && posto != Posto.offerto;

  /// Simulazione «si libera un posto»: nel primo DEN in cui si è in coda (quello della stanza, se ci si è).
  /// Con l'ingresso automatico, e se si è in quella stanza, si sale subito a microfono spento (K5).
  void siLiberaUnPosto() {
    if (!puoLiberarePosto) return;
    final id = denCorrente != null && code.contains(denCorrente!.id) ? denCorrente!.id : code.first;
    final d = denPerId(id);
    if (d == null) return;
    postoDen = id;
    posto = Posto.offerto;
    if (denCorrente?.id == id) {
      // Un posto libero sul palco della stanza.
      if (palco.length >= palcoMax) palco = palco.sublist(0, palco.length - 1);
      if (ingressoAutomatico) {
        saliSulPalco();
        return;
      }
    }
    banner = BannerProto(TipoBanner.postoLibero, id);
    notifyListeners();
  }

  /// Simulazione «il posto scade» (039 T1, D-060): il posto passa alla persona dopo di te **e si esce dalla
  /// coda** (la K4 bis del 015 la teneva). Il DEN resta in [turnoScadutoDen]: il foglio «Il tuo turno … è
  /// scaduto» lo dice. Se si è persa la linea (P1), il posto conservato è stato preso (P3).
  void postoScade() {
    if (lineaPersa && !postoPreso) {
      postoPreso = true;
    } else if (posto == Posto.offerto) {
      final id = postoDen;
      posto = Posto.nessuno;
      postoDen = null;
      if (BaCodaTokens.alScadereLaFinestraSiEsceDallaCoda && id != null) {
        code = [for (final c in code) if (c != id) c];
        if (denCorrente?.id == id && ruolo == Ruolo.inCoda) ruolo = Ruolo.pubblico;
      }
      turnoScadutoDen = id;
      if (banner != null && banner!.tipo == TipoBanner.postoLibero) banner = null;
      // Il posto passa a un'altra persona: sul palco torna pieno.
      if (denCorrente?.id == id && palco.length < palcoMax) {
        final r = _rimpiazzo();
        if (r != null) palco = [...palco, r];
      }
    }
    notifyListeners();
  }

  /// Il DEN del turno scaduto (T1): lo legge il foglio, che poi lo azzera con [turnoScadutoVisto].
  String? turnoScadutoDen;

  void turnoScadutoVisto() {
    turnoScadutoDen = null;
    notifyListeners();
  }

  /// Simulazione «arriva qualcuno» (039, ipotesi D-060): dove si aspetta un DEN **vuoto** arriva una persona e
  /// l'avviso va a **tutti** quelli in attesa, senza finestra e senza turno (`attesaVuotoAvvisaTutti`). Nessun nome.
  bool get puoArrivareQualcuno => attese.isNotEmpty && banner?.tipo != TipoBanner.attesaVuoto;

  void arrivaQualcuno() {
    if (!puoArrivareQualcuno) return;
    final id = denCorrente != null && attese.contains(denCorrente!.id) ? denCorrente!.id : attese.first;
    if (denCorrente?.id == id && palco.isEmpty) {
      final r = _rimpiazzo();
      if (r != null) palco = [r];
    }
    banner = BannerProto(TipoBanner.attesaVuoto, id);
    notifyListeners();
  }

  /// Simulazione «l'avviso si chiude» (039, regola di Andrea: «ignori e il sistema ti toglie dalla coda»): chi ignora
  /// o chiude l'avviso **esce**. Dalla coda: come alla scadenza (T1). Dall'attesa: senza finestra e senza turno.
  bool get puoChiudereAvviso => banner?.tipo == TipoBanner.postoLibero || banner?.tipo == TipoBanner.attesaVuoto;

  void chiudiAvviso() {
    final b = banner;
    if (b == null) return;
    if (b.tipo == TipoBanner.attesaVuoto) {
      banner = null;
      attese = [for (final a in attese) if (a != b.den) a];
      if (denCorrente?.id == b.den && ruolo == Ruolo.inAttesa) ruolo = Ruolo.pubblico;
      notifyListeners();
    } else if (b.tipo == TipoBanner.postoLibero) {
      postoScade();
    }
  }

  /// Il DEN lasciato con «Entra» (N6, N7): la stanza lo dice. Nullo se non c'era un altro DEN.
  String? passaggioDa;

  /// «Entra» dall'avviso (039 N6, N7): **un tap**, nessun foglio. Se si era in un altro DEN lo si lascia (D-042), si
  /// entra sul palco **a microfono spento** (D-007) e la stanza lo dice.
  void entraDaAvviso() {
    final b = banner;
    if (b == null || (b.tipo != TipoBanner.postoLibero && b.tipo != TipoBanner.attesaVuoto)) return;
    final d = denPerId(b.den);
    if (d == null) return;
    final lasciato = denCorrente != null && denCorrente!.id != d.id ? denCorrente!.nome : null;
    banner = null;
    if (denCorrente?.id != d.id) passaA(d);
    saliSulPalco();
    passaggioDa = lasciato;
    notifyListeners();
  }

  bool get puoScadere => posto == Posto.offerto || (lineaPersa && !postoPreso);

  // ------------------------------------------------------------- la linea persa (015 P1–P3)

  bool lineaPersa = false;
  bool postoPreso = false;
  Ritorno ritorno = Ritorno.nessuno;

  bool get puoPerdereLinea => ruolo == Ruolo.sulPalco && !lineaPersa;

  /// Simulazione «perdo la linea»: il palco si congela, il microfono si spegne (P1).
  void perdoLaLinea() {
    if (!puoPerdereLinea) return;
    lineaPersa = true;
    postoPreso = false;
    ritorno = Ritorno.nessuno;
    micAcceso = false;
    notifyListeners();
  }

  /// Simulazione «torno in linea»: il posto c'era (P2) o è stato preso (P3).
  void tornoInLinea() {
    if (!lineaPersa) return;
    lineaPersa = false;
    if (postoPreso) {
      palco = [for (final p in palco) if (p.id != 'io') p];
      // Il posto è stato preso: il palco è di nuovo pieno.
      for (var r = _rimpiazzo(); r != null && palco.length < palcoMax; r = _rimpiazzo()) {
        palco = [...palco, r];
      }
      ruolo = Ruolo.pubblico;
      ritorno = Ritorno.postoPreso;
    } else {
      ritorno = Ritorno.postoRimasto;
    }
    postoPreso = false;
    micAcceso = false;
    notifyListeners();
  }

  /// Simulazione «qualcuno parla»: l'anello passa alla persona successiva sul palco, poi a nessuno.
  void qualcunoParla() {
    final altri = [for (final p in palco) if (p.id != 'io') p.id];
    if (altri.isEmpty) return;
    final i = parla == null ? -1 : altri.indexOf(parla!);
    parla = i + 1 < altri.length ? altri[i + 1] : null;
    notifyListeners();
  }

  // ------------------------------------------------------------- il banner e il richiamo (015 K3, K7)

  BannerProto? banner;

  void togliBanner() {
    banner = null;
    notifyListeners();
  }

  /// Il richiamo (030 C1–C5): parte **spento**; un consenso per persona, in due versi.
  bool richiamoAcceso = false;

  /// Chi avviso io quando entro in un DEN pubblico (spento di partenza, uno per persona aggiunta).
  List<String> avvisoA = [];

  /// Chi ha scelto di avvisarmi, e se io accetto l'avviso (come in C5).
  Map<String, bool> avvisoDa = {'marta': true, 'davide': false};

  void impostaRichiamo(bool v) {
    richiamoAcceso = v;
    notifyListeners();
  }

  void impostaAvvisoA(String id, bool v) {
    avvisoA = [for (final a in avvisoA) if (a != id) a, if (v) id];
    notifyListeners();
  }

  void impostaAvvisoDa(String id, bool v) {
    avvisoDa = {...avvisoDa, id: v};
    notifyListeners();
  }

  /// La persona che può far arrivare un richiamo: ha scelto di avvisarmi e io accetto, e il richiamo è acceso.
  String? get personaDelRichiamo {
    if (!richiamoAcceso) return null;
    for (final e in avvisoDa.entries) {
      if (e.value) return e.key;
    }
    return null;
  }

  /// Simulazione «una persona che ho scelto entra in un DEN pubblico»: il banner K7. Vale solo per DEN
  /// pubblici («Famiglia» lo è) e solo per chi ha il consenso acceso (proposta 030).
  void arrivaUnRichiamo() {
    final chi = personaDelRichiamo;
    if (chi == null) return;
    banner = BannerProto(TipoBanner.richiamo, 'famiglia', chi: chi);
    notifyListeners();
  }

  // ------------------------------------------------------------- gli inviti (030 I1–I6)

  /// Ho BA: l'invito arriva come banner (la notifica a schermo bloccato, I1); al tocco, il foglio (I2, I3, I3 bis).
  void arrivaInvito(StatoInvito s) {
    banner = BannerProto(TipoBanner.invito, 'cena', chi: 'marta', invito: s);
    notifyListeners();
  }

  /// L'invito è stato accettato: chi ha invitato e dove, per la riga «Sei dentro, su invito di Marta».
  String? invitoDa;
  String? invitoDen;

  /// «Entra» (I2) o «Passa» (K6): si entra nel DEN privato **come pubblico** (D-041, D-006), mai sul palco.
  void entraPerInvito(Den d, String chi) {
    if (denCorrente == null) {
      entraInDen(d);
    } else if (denCorrente!.id != d.id) {
      passaA(d);
    }
    invitoDa = chi;
    invitoDen = d.id;
    notifyListeners();
  }

  /// Non ho BA: la mail e la pagina d'arrivo stanno **fuori dall'app**; poi l'accesso del 013 e l'ingresso diretto.
  FuoriApp fuoriApp = FuoriApp.nessuna;
  bool invitoPendente = false;

  void arrivaInvitoSenzaBa() {
    esciDaBa();
    // Chi non ha BA è una persona nuova: ripassa dall'accesso intero (A1–A5, 013).
    onboardingFatto = false;
    invitoPendente = true;
    fuoriApp = FuoriApp.mail;
    notifyListeners();
  }

  void vaiAllaPagina() {
    fuoriApp = FuoriApp.pagina;
    notifyListeners();
  }

  void continuaConLaEmail() {
    fuoriApp = FuoriApp.nessuna;
    notifyListeners();
  }

  bool get loggato => nickname.isNotEmpty;

  // ------------------------------------------------------------- creare e gestire un DEN (014)

  /// La prossima «Crea il DEN» non riesce (S2), una volta: «Riprova» riesce.
  bool creazioneFallisce = false;

  void armaFallimentoCreazione() {
    creazioneFallisce = !creazioneFallisce;
    notifyListeners();
  }

  int _creati = 0;

  /// Il DEN nasce e **si entra come amministratore, sul palco, a microfono spento**.
  /// Con la creazione riuscita il fallimento armato si consuma.
  Den creaDen({
    required String nome,
    required bool privato,
    required String descrizione,
    required List<Persona> invitati,
  }) {
    creazioneFallisce = false;
    _creati++;
    _alIngressoInUnDen();
    final d = Den(
      id: 'mio-$_creati',
      nome: nome,
      palco: invitati.isNotEmpty ? invitati : [_personeDiProva[1], _personeDiProva[2]],
      inAscolto: 0,
      suInvito: privato,
      creatoDaMe: true,
      descrizione: descrizione,
    );
    den.add(d);
    denCorrente = d;
    _azzeraStanza();
    palco = [...d.palco, io];
    ruolo = Ruolo.sulPalco;
    vai(Rotta(Pagina.stanza, den: d.id));
    return d;
  }

  /// I co-amministratori e i sotto-DEN di ogni DEN creato (in memoria).
  final Map<String, List<Persona>> coAmministratori = {};
  final Map<String, List<String>> sottoDen = {};

  void aggiungiCoAmministratore(String denId, Persona p) {
    coAmministratori[denId] = [...?coAmministratori[denId], p];
    notifyListeners();
  }

  void togliCoAmministratore(String denId, String personaId) {
    coAmministratori[denId] = [for (final p in coAmministratori[denId] ?? const <Persona>[]) if (p.id != personaId) p];
    notifyListeners();
  }

  void rimuoviPersona(String id) {
    palco = [for (final p in palco) if (p.id != id) p];
    notifyListeners();
  }

  void creaSottoDen(String denId, String nome) {
    sottoDen[denId] = [...?sottoDen[denId], nome];
    notifyListeners();
  }

  /// «Termina il DEN»: sparisce dall'elenco e si torna all'elenco.
  void terminaDen() {
    final d = denCorrente;
    if (d == null) return;
    den.removeWhere((x) => x.id == d.id);
    coAmministratori.remove(d.id);
    sottoDen.remove(d.id);
    esciDallaStanza();
  }

  void salvaDescrizione(String denId, String testo) {
    final i = den.indexWhere((d) => d.id == denId);
    if (i < 0) return;
    final d = den[i];
    final nuovo = Den(
      id: d.id,
      nome: d.nome,
      palco: d.palco,
      inAscolto: d.inAscolto,
      suInvito: d.suInvito,
      creatoDaMe: d.creatoDaMe,
      descrizione: testo,
      tema: d.tema,
      lingua: d.lingua,
      zona: d.zona,
      vicino: d.vicino,
    );
    den[i] = nuovo;
    denCorrente = nuovo;
    notifyListeners();
  }

  // ------------------------------------------------------------- il permesso del microfono (001, Fase 2)

  /// Il permesso del microfono: consentito o negato (simulazione del pannello).
  bool permessoMic = true;

  void impostaPermessoMic(bool consentito) {
    permessoMic = consentito;
    notifyListeners();
  }

  // ------------------------------------------------------------- l'account chiuso (027 B1, B1 bis, B2)

  Chiusura? chiusura;
  bool revisioneRichiesta = false;

  void chiudiAccount(Chiusura c) {
    chiusura = c;
    revisioneRichiesta = false;
    notifyListeners();
  }

  void richiediRevisione() {
    revisioneRichiesta = true;
    notifyListeners();
  }

  /// Solo dello strumento: riapre l'account per riprovare.
  void riapriAccount() {
    chiusura = null;
    revisioneRichiesta = false;
    notifyListeners();
  }

  // ------------------------------------------------------------- lo schermo bloccato (027 L1–L4, D-050)

  bool schermoBloccato = false;

  /// Al pubblico e in coda la diretta si mette in pausa (L3 e L4).
  bool inPausa = false;

  bool get puoBloccareLoSchermo => denCorrente != null;

  void bloccaLoSchermo() {
    if (!puoBloccareLoSchermo) return;
    schermoBloccato = true;
    notifyListeners();
  }

  void sbloccaLoSchermo() {
    schermoBloccato = false;
    notifyListeners();
  }

  void cambiaPausa() {
    inPausa = !inPausa;
    notifyListeners();
  }

  /// Dal telefono bloccato il microfono **si spegne** e non si accende (D-025).
  void spegniMic() {
    if (!micAcceso) return;
    micAcceso = false;
    notifyListeners();
  }

  // ------------------------------------------------------------- le persone (024c, 030)

  /// Gli id delle persone aggiunte (`persone.dart`): l'aggiunta è privata, l'altra persona non riceve un avviso.
  List<String> aggiunte = [];

  void aggiungiPersona(String id) {
    if (aggiunte.contains(id)) return;
    aggiunte = [...aggiunte, id];
    notifyListeners();
  }

  PermessoRubrica permessoRubrica = PermessoRubrica.nonChiesto;

  void impostaPermessoRubrica(PermessoRubrica p) {
    permessoRubrica = p;
    notifyListeners();
  }

  Visibilita visibilita = Visibilita.conosco;

  void impostaVisibilita(Visibilita v) {
    visibilita = v;
    notifyListeners();
  }

  /// La ricerca non riesce (030 P6): provocata dal pannello, «Riprova» la fa riuscire.
  bool ricercaFallisce = false;

  void cambiaRicercaFallisce() {
    ricercaFallisce = !ricercaFallisce;
    notifyListeners();
  }

  // ------------------------------------------------------------- la scoperta (024d, 031)

  /// I temi e le lingue scelti (di partenza **nessuno**: «Proposti per te» parte vuoto, H3). Da loro nascono
  /// le proposte e, nel 024e, gli avvisi: tema e lingua sono memorie dell'utente (proposta di Luca, D-055).
  Set<String> temi = {};
  Set<String> lingue = {};

  void scegliTema(String t) {
    temi = temi.contains(t) ? ({...temi}..remove(t)) : {...temi, t};
    notifyListeners();
  }

  void scegliLingua(String l) {
    lingue = lingue.contains(l) ? ({...lingue}..remove(l)) : {...lingue, l};
    notifyListeners();
  }

  /// Del pannello: un tema e una lingua di esempio, per far comparire le proposte.
  void scegliTemiEsempio() {
    temi = {'Cucina'};
    lingue = {'italiano'};
    notifyListeners();
  }

  /// Il filtro a pillole della home (050, 031 H1): «Tutti», «Vicino a te», «In italiano» o un tema scelto. Vale
  /// per tutte le righe della home; non cambia nessun flusso.
  String filtroHome = 'Tutti';
  void scegliFiltroHome(String f) {
    if (f == filtroHome) return;
    filtroHome = f;
    notifyListeners();
  }

  /// Passa a una voce della barra in basso (050): la home riparte da zero e, per «Persone» e «Io», la pagina si
  /// apre sopra la home, come prima si aprivano dalle righe in fondo all'elenco (stessi flussi, stesse pagine).
  void vaiAllaVoce(Pagina? p) {
    if (p == null || p == Pagina.elenco) {
      if (corrente.pagina != Pagina.elenco || _pila.length > 1) azzera(const Rotta(Pagina.elenco));
      return;
    }
    if (corrente.pagina == p) return;
    _lasciaPagina();
    _pila = [const Rotta(Pagina.elenco), Rotta(p)];
    notifyListeners();
  }

  bool get haTemiOLingue => temi.isNotEmpty || lingue.isNotEmpty;

  /// Un DEN è proposto se ha un tema o una lingua scelti (mai per le persone: nessuna classifica).
  bool proposto(Den d) => (d.tema != null && temi.contains(d.tema)) || (d.lingua != null && lingue.contains(d.lingua));

  /// Il motivo in una frase: la lingua. Il tema non ha più la frase «Perché: tema …»: lo dice l'icona del tema nella
  /// riga delle informazioni della scheda (053c, D-069). Nessun participio, nessun conteggio.
  String? motivoDi(Den d) {
    if (d.lingua != null && lingue.contains(d.lingua)) return 'Perché: in ${d.lingua}';
    return null;
  }

  List<Den> get denProposti => [for (final d in denVisibili) if (proposto(d)) d];

  /// «Aperti ora»: gli altri. Un DEN non sta nelle due liste.
  List<Den> get denAperti => [for (final d in denVisibili) if (!proposto(d)) d];

  /// I punti di aggancio (G14, G07, G13): un interruttore del pannello, per mostrare la regola.
  bool agganciVisibili = false;

  void cambiaAggancio() {
    agganciVisibili = !agganciVisibili;
    notifyListeners();
  }

  /// L'elenco non si carica (H4, errore di rete): lo provoca il pannello, «Riprova» lo toglie.
  bool reteHomeFallisce = false;

  void cambiaReteHome() {
    reteHomeFallisce = !reteHomeFallisce;
    notifyListeners();
  }

  /// «Disponibile a chiacchierare» (D-038): **dichiarato** da chi lo accende, mai rilevato; parte spento.
  bool disponibile = false;

  void impostaDisponibile(bool v) {
    disponibile = v;
    notifyListeners();
  }

  /// Si è disponibili ma con «Nessuno» in «Chi può trovarmi»: nessuno ti trova (D5, l'errore con il suo rimedio).
  bool get disponibileMaIntrovabile => disponibile && visibilita == Visibilita.nessuno;

  /// Chi si spegne da solo quando si **entra** in una stanza: non è un timer, è un cambio di stato (D-055:
  /// ipotesi; il valore è `BaScopertaTokens.disponibileSiSpegneAdIngresso`).
  void _alIngressoInUnDen() {
    if (BaScopertaTokens.disponibileSiSpegneAdIngresso) disponibile = false;
  }

  /// Le persone che hanno scelto di essere disponibili, nell'ordine in cui si sono rese disponibili.
  List<String> disponibiliAltri = [];

  static const List<String> _ordineDisponibili = ['marta', 'davide', 'saram'];

  /// Del pannello: la prossima persona si rende disponibile, a un colpo.
  bool get puoRendersiDisponibileUnAltro => disponibiliAltri.length < _ordineDisponibili.length;

  void siRendeDisponibileUnaPersona() {
    if (!puoRendersiDisponibileUnAltro) return;
    disponibiliAltri = [...disponibiliAltri, _ordineDisponibili[disponibiliAltri.length]];
    notifyListeners();
  }

  /// Del pannello: l'ultima smette.
  void smetteUnaPersona() {
    if (disponibiliAltri.isEmpty) return;
    disponibiliAltri = disponibiliAltri.sublist(0, disponibiliAltri.length - 1);
    notifyListeners();
  }

  /// Chi è già nell'invito di ogni DEN (id del DEN → id delle persone).
  Map<String, Set<String>> invitateInDen = {};

  bool invitataQui(String personaId) => invitateInDen[denCorrente?.id]?.contains(personaId) ?? false;

  /// «Invita» con una stanza aperta: la persona riceve un invito e può entrare ad ascoltare (D-041); chi invita non vede se l'ha letto.
  void invita(String personaId) {
    final d = denCorrente?.id;
    if (d == null) return;
    invitateInDen = {...invitateInDen, d: {...?invitateInDen[d], personaId}};
    notifyListeners();
  }

  void _azzeraScoperta() {
    temi = {};
    lingue = {};
    agganciVisibili = false;
    reteHomeFallisce = false;
    disponibile = false;
    disponibiliAltri = [];
    invitateInDen = {};
    permessoNotifiche = PermessoSistema.nonChiesto;
    permessoPosizione = PermessoSistema.nonChiesto;
    avvisiAccesi = false;
    zona = 'Milano nord';
  }

  // ------------------------------------------------------------- gli avvisi sui DEN e la posizione (024e, 031 N1–N7, Z1–Z4)

  /// Il permesso delle notifiche e quello della posizione: partono «non chiesti»; il pannello li porta a dato o
  /// negato (come il microfono) e «Non ora» nella richiesta vale come negato, senza colpa (N2, Z2).
  PermessoSistema permessoNotifiche = PermessoSistema.nonChiesto;
  PermessoSistema permessoPosizione = PermessoSistema.nonChiesto;

  void impostaPermessoNotifiche(PermessoSistema p) {
    permessoNotifiche = p;
    notifyListeners();
  }

  void impostaPermessoPosizione(PermessoSistema p) {
    permessoPosizione = p;
    notifyListeners();
  }

  /// L'interruttore «Avvisi sui DEN»: parte spento. Mai avvisi per le persone: quelli sono il richiamo (030).
  bool avvisiAccesi = false;

  void impostaAvvisi(bool v) {
    avvisiAccesi = v;
    notifyListeners();
  }

  /// «Consenti gli avvisi» (N1): il permesso è dato e l'interruttore si accende.
  void consentiAvvisi() {
    permessoNotifiche = PermessoSistema.consentito;
    avvisiAccesi = true;
    notifyListeners();
  }

  /// «Non ora» (N1): è un rifiuto normale; gli avvisi restano spenti.
  void rifiutaAvvisi() {
    permessoNotifiche = PermessoSistema.negato;
    avvisiAccesi = false;
    notifyListeners();
  }

  /// N5: l'interruttore è acceso ma il telefono ha spento le notifiche di BA.
  bool get avvisiSpentiDalTelefono => avvisiAccesi && permessoNotifiche == PermessoSistema.negato;

  /// Un avviso può arrivare solo con l'interruttore acceso e il permesso dato.
  bool get avvisiAttivi => avvisiAccesi && permessoNotifiche == PermessoSistema.consentito;

  /// Il DEN dell'avviso: il primo DEN **pubblico** dove non sei già, su un tema **o una lingua** scelti (un avviso non
  /// rivela un privato su invito, e mai una persona). Un DEN dà **un solo avviso**: se corrispondono tema e lingua vale la
  /// frase del tema; quella della lingua solo se corrisponde la lingua e non il tema (ipotesi: il design non lo dice).
  Den? get denPerAvviso {
    for (final d in denVisibili) {
      if (!d.suInvito && d.id != denCorrente?.id && (avvisoPerTema(d) || avvisoPerLingua(d))) return d;
    }
    return null;
  }

  bool avvisoPerTema(Den d) => d.tema != null && temi.contains(d.tema);

  /// La lingua conta solo se il tema non corrisponde: la frase è una sola.
  bool avvisoPerLingua(Den d) => !avvisoPerTema(d) && d.lingua != null && lingue.contains(d.lingua);

  /// Del pannello: perché «si apre un DEN su un tema che ho scelto» è inattivo; nullo se si può.
  String? get ragioneAvvisoInattivo {
    if (!avvisiAccesi) return 'gli avvisi sui DEN sono spenti (Impostazioni)';
    if (permessoNotifiche == PermessoSistema.negato) return 'le notifiche sono spente dal telefono';
    if (permessoNotifiche == PermessoSistema.nonChiesto) return 'il permesso delle notifiche non è dato';
    if (temi.isEmpty && lingue.isEmpty) return 'nessun tema né lingua scelti (Impostazioni › Temi, Lingue dei DEN)';
    if (denPerAvviso == null) return 'nessun DEN nuovo sui tuoi temi o sulle tue lingue';
    return null;
  }

  /// Del pannello: si apre un DEN su un tema scelto; arriva il banner (N6), senza timer.
  void arrivaUnAvviso() {
    final d = denPerAvviso;
    if (ragioneAvvisoInattivo != null || d == null) return;
    banner = BannerProto(TipoBanner.avviso, d.id);
    notifyListeners();
  }

  /// La zona abituale (Z4): una zona, mai un indirizzo. Vale subito, come «Temi» (proposta).
  String zona = 'Milano nord';

  void scegliZona(String z) {
    if (z == zona) return;
    zona = z;
    notifyListeners();
  }

  /// Che cosa dice il marcatore di una riga della posizione: «vicino a te» con la posizione consentita, «zona
  /// abituale» se è negata e il DEN è nella tua zona; altrimenti niente. Mai una distanza (G15).
  String? marcaPosizione(Den d) {
    if (permessoPosizione == PermessoSistema.consentito && d.vicino) return 'vicino a te';
    if (permessoPosizione == PermessoSistema.negato && d.zona == zona) return 'zona abituale';
    return null;
  }

  // ------------------------------------------------------------- le persone bloccate

  List<Persona> bloccate = [..._bloccateDiProva];

  /// Quando è stata bloccata ciascuna persona, **approssimato** («in aprile», «stasera»: mai un timestamp, 041).
  Map<String, String> _quandoBloccata = {..._quandoDiProva};

  String? quandoBloccata(Persona p) => _quandoBloccata[p.id];

  void blocca(Persona p) {
    if (bloccate.any((b) => b.id == p.id)) return;
    _sbloccateInPagina = [for (final s in _sbloccateInPagina) if (s.persona.id != p.id) s];
    bloccate = [...bloccate, p];
    _quandoBloccata = {..._quandoBloccata, p.id: 'stasera'};
    notifyListeners();
  }

  /// Le persone sbloccate **mentre la pagina «Persone bloccate» è aperta**, con il posto che avevano nell'elenco: la pagina le
  /// disegna con «✓ Sblocco fatto» finché non si lascia (041, A121). Nessun timer: le toglie `_lasciaPagina`.
  List<({Persona persona, int posizione})> _sbloccateInPagina = [];

  /// Persona sbloccata davvero: esce subito da [bloccate] (il glifo sul palco, il conto e il resto la vedono sbloccata); la
  /// pagina la tiene a vista con la riga «✓ Sblocco fatto». Il prototipo non ha rete né attesa: dal tocco si va a «fatto»
  /// (lo stato «Sblocco in corso» è del componente, non qui).
  void sblocca(Persona p) {
    final i = bloccate.indexWhere((b) => b.id == p.id);
    if (i < 0) return;
    _sbloccateInPagina = [..._sbloccateInPagina, (persona: p, posizione: i)];
    bloccate = [for (final b in bloccate) if (b.id != p.id) b];
    notifyListeners();
  }

  /// Le righe della pagina «Persone bloccate»: le bloccate, e le appena sbloccate (`fatto`) al posto che avevano.
  List<({Persona persona, bool fatto})> get righeBloccate {
    final righe = [for (final b in bloccate) (persona: b, fatto: false)];
    for (final s in [..._sbloccateInPagina]..sort((a, b) => a.posizione.compareTo(b.posizione))) {
      righe.insert(s.posizione < righe.length ? s.posizione : righe.length, (persona: s.persona, fatto: true));
    }
    return righe;
  }

  /// Chiamata da ogni cambio di pagina: lasciare «Persone bloccate» toglie le righe «✓ Sblocco fatto». Alla riapertura non ci
  /// sono più e, se non resta nessuno, la pagina dice «Non hai bloccato nessuno.».
  void _lasciaPagina() {
    if (_pila.isNotEmpty && _pila.last.pagina == Pagina.bloccate) _sbloccateInPagina = [];
  }
}

/// Il banner delle notifiche (015 K3, K7): una riga in cima alla cornice che al tocco porta
/// dove deve. Non scompare da solo: niente timer. L'avviso ha due forme (049, D-063): quella
/// espansa (N1) ha «Entra» chiara e l'uscita, e il banner del prototipo la rappresenta; la
/// compatta da schermata bloccata (K3) non ha pulsanti e nel prototipo non è disegnata a parte.
@immutable
class BannerProto {
  const BannerProto(this.tipo, this.den, {this.chi, this.invito});

  final TipoBanner tipo;
  final String den;

  /// Chi manda il richiamo (id di `persone.dart`).
  final String? chi;

  /// Per un invito: valido, scaduto o annullato.
  final StatoInvito? invito;
}

/// Mette lo stato a disposizione di tutto l'albero; chi lo legge con [of] si
/// ricostruisce quando cambia.
class ProtoScope extends InheritedNotifier<StatoProto> {
  const ProtoScope({super.key, required StatoProto stato, required super.child}) : super(notifier: stato);

  /// Lo stato, ascoltandolo.
  static StatoProto of(BuildContext context) {
    final s = context.dependOnInheritedWidgetOfExactType<ProtoScope>();
    assert(s != null, 'manca un ProtoScope sopra');
    return s!.notifier!;
  }

  /// Lo stato, senza ascoltarlo (dentro un gestore di tocco).
  static StatoProto leggi(BuildContext context) {
    final s = context.getInheritedWidgetOfExactType<ProtoScope>();
    assert(s != null, 'manca un ProtoScope sopra');
    return s!.notifier!;
  }
}
