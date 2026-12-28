// BaIcona: i segni a tratto della direzione Sipario (050): le cinque voci della barra in basso (casa, lente,
// più, persone, io) e i segni delle informazioni sulle schede (lucchetto aperto e chiuso, segnaposto, persone, cuffie, microfono e microfono barrato).
//
// **Asset grafici, non token** (come BaLogo): la geometria è disegnata su una griglia di 24 × 24 e scala con il
// lato. Il colore lo dà chi chiama (di norma il testo); il segno **non porta mai da solo uno stato**: sulle
// schede c'è sempre la parola accanto («Aperto», «Vicino», «N sul palco»), nella barra il nome per lo screen
// reader (050, §14). Solo widgets.dart.
import 'package:flutter/widgets.dart';

enum BaTipoIcona { casa, lente, piu, persone, io, lucchettoAperto, lucchettoChiuso, segnaposto, cuffie, microfono, microfonoBarrato }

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
      case BaTipoIcona.lucchettoAperto:
        p
          ..addRRect(RRect.fromRectAndRadius(const Rect.fromLTWH(5, 11, 14, 10), const Radius.circular(2)))
          ..moveTo(8, 11)
          ..lineTo(8, 7.5)
          ..quadraticBezierTo(8, 4, 11.5, 4)
          ..quadraticBezierTo(15, 4, 15.5, 6.5);
      case BaTipoIcona.lucchettoChiuso:
        p
          ..addRRect(RRect.fromRectAndRadius(const Rect.fromLTWH(5, 11, 14, 10), const Radius.circular(2)))
          ..moveTo(8, 11)
          ..lineTo(8, 7.5)
          ..quadraticBezierTo(8, 4, 12, 4)
          ..quadraticBezierTo(16, 4, 16, 7.5)
          ..lineTo(16, 11);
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
    }
    canvas.drawPath(p, penna);
  }

  @override
  bool shouldRepaint(_IconaPainter v) => v.tipo != tipo || v.colore != colore;
}
