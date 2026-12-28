// BaIcona: i segni a tratto della direzione Sipario (050): le cinque voci della barra in basso (casa, lente,
// più, persone, io), i segni delle informazioni sulle schede (lucchetto aperto e chiuso, segnaposto, persone, cuffie, microfono e microfono barrato)
// e, dal 053c, le **otto icone dei temi** (Chiacchiere, Musica, Libri, Cucina, Notte, Sport, Lavoro, Imparare), tradotte dagli SVG di
// `design/handoff/053/icone/` (nel disegno il tratto è 2,25; nel codice vince `_tratto` = 2).
//
// **Asset grafici, non token** (come BaLogo): la geometria è disegnata su una griglia di 24 × 24 e scala con il
// lato. Il colore lo dà chi chiama (di norma il testo). Il segno **porta lo stato da solo solo dove D-067 lo
// permette** (lucchetto e persone sulle schede DEN, con il nome per lo screen reader); altrove c'è la parola
// accanto («Vicino»), e nella barra il nome per lo screen reader (050, §14). Solo widgets.dart.
import 'package:flutter/widgets.dart';

enum BaTipoIcona {
  casa, lente, piu, persone, io, lucchettoAperto, lucchettoChiuso, segnaposto, cuffie, microfono, microfonoBarrato,
  // Le otto icone dei temi (053c), nell'ordine di «Creare un DEN» (014). Il nome accessibile è il nome del tema.
  chiacchiere, musica, libri, cucina, notte, sport, lavoro, imparare,
}

class BaIcona extends StatelessWidget {
  const BaIcona({super.key, required this.tipo, required this.lato, required this.colore});

  final BaTipoIcona tipo;
  final double lato;
  final Color colore;

  @override
  Widget build(BuildContext context) =>
      ExcludeSemantics(child: SizedBox(width: lato, height: lato, child: CustomPaint(painter: _IconaPainter(tipo, colore))));
}

class _IconaPainter extends CustomPainter {
  _IconaPainter(this.tipo, this.colore);
  final BaTipoIcona tipo;
  final Color colore;

  static const double _griglia = 24, _tratto = 2;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / _griglia, size.height / _griglia);
    final penna = Paint()
      ..color = colore
      ..style = PaintingStyle.stroke
      ..strokeWidth = _tratto
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final p = Path();
    switch (tipo) {
      case BaTipoIcona.casa:
        p
          ..moveTo(3, 11)
          ..lineTo(12, 3.5)
          ..lineTo(21, 11)
          ..moveTo(5.5, 9.5)
          ..lineTo(5.5, 20)
          ..lineTo(18.5, 20)
          ..lineTo(18.5, 9.5);
      case BaTipoIcona.lente:
        p
          ..addOval(Rect.fromCircle(center: const Offset(10.5, 10.5), radius: 6.5))
          ..moveTo(15.5, 15.5)
          ..lineTo(20.5, 20.5);
      case BaTipoIcona.piu:
        p
          ..moveTo(12, 5)
          ..lineTo(12, 19)
          ..moveTo(5, 12)
          ..lineTo(19, 12);
      case BaTipoIcona.persone:
        p
          ..addOval(Rect.fromCircle(center: const Offset(9, 8), radius: 3.5))
          ..moveTo(2.5, 20)
          ..quadraticBezierTo(2.5, 14, 9, 14)
          ..quadraticBezierTo(15.5, 14, 15.5, 20)
          ..addOval(Rect.fromCircle(center: const Offset(17, 9), radius: 2.5))
          ..moveTo(17.5, 14)
          ..quadraticBezierTo(21.5, 14.5, 21.5, 19);
      case BaTipoIcona.io:
        p
          ..addOval(Rect.fromCircle(center: const Offset(12, 8), radius: 4))
          ..moveTo(4.5, 21)
          ..quadraticBezierTo(4.5, 14, 12, 14)
          ..quadraticBezierTo(19.5, 14, 19.5, 21);
      // Lucchetto A (053c, D-069): corpo a tratto 14 × 8; l'aperto è **classico**: l'arco resta attaccato al corpo dalla gamba
      // sinistra e si apre verso destra (scelta di Luca, che prevale sul disegno A di Design, arco staccato); il chiuso è
      // la variante A, tutto a tratto. A 20 dp differiscono di circa dieci pixel (46 con l'arco staccato, 6 nel 051): A158.
      case BaTipoIcona.lucchettoAperto:
        p
          ..addRRect(RRect.fromRectAndRadius(const Rect.fromLTWH(5, 13, 14, 8), const Radius.circular(2)))
          ..moveTo(8, 13)
          ..lineTo(8, 9)
          ..arcToPoint(const Offset(15.8, 8), radius: const Radius.circular(4), clockwise: true);
      case BaTipoIcona.lucchettoChiuso:
        p
          ..addRRect(RRect.fromRectAndRadius(const Rect.fromLTWH(5, 13, 14, 8), const Radius.circular(2)))
          ..moveTo(8, 13)
          ..lineTo(8, 9)
          ..arcToPoint(const Offset(16, 9), radius: const Radius.circular(4), clockwise: true)
          ..lineTo(16, 13);
      case BaTipoIcona.segnaposto:
        p
          ..moveTo(12, 21)
          ..quadraticBezierTo(5, 14, 5, 9.5)
          ..arcToPoint(const Offset(19, 9.5), radius: const Radius.circular(7))
          ..quadraticBezierTo(19, 14, 12, 21)
          ..close()
          ..addOval(Rect.fromCircle(center: const Offset(12, 9.5), radius: 2.5));
      case BaTipoIcona.microfono:
      case BaTipoIcona.microfonoBarrato:
        p
          ..addRRect(RRect.fromRectAndRadius(const Rect.fromLTWH(9, 3, 6, 11), const Radius.circular(3)))
          ..moveTo(5.5, 11)
          ..quadraticBezierTo(5.5, 17.5, 12, 17.5)
          ..quadraticBezierTo(18.5, 17.5, 18.5, 11)
          ..moveTo(12, 17.5)
          ..lineTo(12, 21);
        if (tipo == BaTipoIcona.microfonoBarrato) {
          p
            ..moveTo(4, 4)
            ..lineTo(20, 20);
        }
      case BaTipoIcona.cuffie:
        p
          ..moveTo(4, 15)
          ..lineTo(4, 12)
          ..arcToPoint(const Offset(20, 12), radius: const Radius.circular(8))
          ..lineTo(20, 15)
          ..addRRect(RRect.fromRectAndRadius(const Rect.fromLTWH(3, 14, 4, 6), const Radius.circular(1.5)))
          ..addRRect(RRect.fromRectAndRadius(const Rect.fromLTWH(17, 14, 4, 6), const Radius.circular(1.5)));
      case BaTipoIcona.chiacchiere:
        p
          ..moveTo(4, 6.5)
          ..arcToPoint(const Offset(6.5, 4), radius: const Radius.circular(2.5), clockwise: true)
          ..lineTo(17.5, 4)
          ..arcToPoint(const Offset(20, 6.5), radius: const Radius.circular(2.5), clockwise: true)
          ..lineTo(20, 13.5)
          ..arcToPoint(const Offset(17.5, 16), radius: const Radius.circular(2.5), clockwise: true)
          ..lineTo(11, 16)
          ..lineTo(6.5, 20)
          ..lineTo(6.5, 16)
          ..arcToPoint(const Offset(4, 13.5), radius: const Radius.circular(2.5), clockwise: true)
          ..close();
      case BaTipoIcona.musica:
        p
          ..moveTo(9, 18)
          ..lineTo(9, 5)
          ..lineTo(20, 3)
          ..lineTo(20, 16)
          ..addOval(Rect.fromCircle(center: const Offset(6, 18), radius: 3))
          ..addOval(Rect.fromCircle(center: const Offset(17, 16), radius: 3));
      case BaTipoIcona.libri:
        p
          ..moveTo(3, 5)
          ..lineTo(9, 5)
          ..arcToPoint(const Offset(12, 8), radius: const Radius.circular(3), clockwise: true)
          ..lineTo(12, 20)
          ..arcToPoint(const Offset(10, 18), radius: const Radius.circular(2), clockwise: false)
          ..lineTo(3, 18)
          ..close()
          ..moveTo(21, 5)
          ..lineTo(15, 5)
          ..arcToPoint(const Offset(12, 8), radius: const Radius.circular(3), clockwise: false)
          ..lineTo(12, 20)
          ..arcToPoint(const Offset(14, 18), radius: const Radius.circular(2), clockwise: true)
          ..lineTo(21, 18)
          ..close();
      case BaTipoIcona.cucina:
        p
          ..moveTo(5, 3)
          ..lineTo(5, 8)
          ..arcToPoint(const Offset(9, 8), radius: const Radius.circular(2), clockwise: false)
          ..lineTo(9, 3)
          ..moveTo(7, 3)
          ..lineTo(7, 21)
          ..moveTo(18, 21)
          ..lineTo(18, 3)
          ..cubicTo(16, 4, 14.5, 7, 14.5, 11)
          ..lineTo(18, 11);
      case BaTipoIcona.notte:
        p
          ..moveTo(20, 14.5)
          ..arcToPoint(const Offset(9.5, 4), radius: const Radius.circular(8.5), largeArc: true, clockwise: true)
          ..arcToPoint(const Offset(20, 14.5), radius: const Radius.circular(6.5), clockwise: false)
          ..close();
      case BaTipoIcona.sport:
        p
          ..addOval(Rect.fromCircle(center: const Offset(12, 12), radius: 9))
          ..moveTo(5.6, 5.6)
          ..cubicTo(9.1, 9.1, 9.1, 14.9, 5.6, 18.4)
          ..moveTo(18.4, 5.6)
          ..cubicTo(14.9, 9.1, 14.9, 14.9, 18.4, 18.4);
      case BaTipoIcona.lavoro:
        p
          ..moveTo(5, 6)
          ..arcToPoint(const Offset(6, 5), radius: const Radius.circular(1), clockwise: true)
          ..lineTo(18, 5)
          ..arcToPoint(const Offset(19, 6), radius: const Radius.circular(1), clockwise: true)
          ..lineTo(19, 15)
          ..lineTo(5, 15)
          ..close()
          ..moveTo(3, 19)
          ..lineTo(21, 19);
      case BaTipoIcona.imparare:
        p
          ..moveTo(12, 5)
          ..lineTo(2.5, 10)
          ..lineTo(12, 15)
          ..lineTo(21.5, 10)
          ..close()
          ..moveTo(6, 12.5)
          ..lineTo(6, 17)
          ..cubicTo(6, 18.5, 8.7, 20, 12, 20)
          ..cubicTo(15.3, 20, 18, 18.5, 18, 17)
          ..lineTo(18, 12.5)
          ..moveTo(21.5, 10)
          ..lineTo(21.5, 15);
    }
    canvas.drawPath(p, penna);
  }

  @override
  bool shouldRepaint(_IconaPainter v) => v.tipo != tipo || v.colore != colore;
}
