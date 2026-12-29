// BaLogo: il logo C22 di BA (050, «BA versioni cromatiche»): ventotto raggi e le lettere «ba», in un
// solo colore, senza riquadro. **Asset grafico, non un token**: la geometria è quella del file
// `design/handoff/050/ba-c22.svg`, viewBox 170 × 170, portata qui a mano perché il progetto non ha una
// libreria SVG e non ne aggiunge una.
//
// **PROVVISORIO.** Il segno è ricostruito dal PDF: per la produzione serve il file originale
// (aperta in `docs/handoff/aperte.md`). Il colore è `azioneChiara`, lo stesso giallo dell'azione.
//
// **Animazione facoltativa (052c):** con [BaAnimazioneLogo] il logo disegna l'onda dei raggi (uno alla volta, dall'alto
// in senso orario), la pulsazione e la comparsa del segno «ba», pilotate da un solo orologio. **Senza il parametro il
// logo è identico a prima** (un test lo prova). I tempi non stanno qui: li dà la splash (`splash.dart`).
//
// Per lo screen reader è «BA» (etichetta), mai decorazione muta. Solo widgets.dart.
import 'package:flutter/widgets.dart';

import 'tokens.dart';

/// L'animazione del logo (052c): l'[orologio] e tre funzioni che ne ricavano lo stato a ogni istante. Il logo non sa
/// quanto dura né come: disegna soltanto.
@immutable
class BaAnimazioneLogo {
  const BaAnimazioneLogo({required this.orologio, required this.raggio, required this.scala, required this.lettere});

  /// L'orologio (di norma da 0 a 1, un solo `AnimationController`).
  final Animation<double> orologio;

  /// Quanto è «acceso» il raggio [k] all'istante [t] (0 = spento, 1 = acceso). [k] conta **dall'alto in senso orario**:
  /// 0 è il raggio in alto, 27 l'ultimo prima di tornare in alto.
  final double Function(double t, int k) raggio;

  /// La scala del logo all'istante [t] (1 = a riposo).
  final double Function(double t) scala;

  /// L'opacità del segno «ba» all'istante [t].
  final double Function(double t) lettere;
}

class BaLogo extends StatelessWidget {
  const BaLogo({super.key, required this.lato, required this.semanticsLabel, this.colore = BaColorTokens.azioneChiara, this.animazione});

  /// I raggi del logo.
  static const int numeroRaggi = 28;

  /// Senza animazione il logo è fermo, tutto acceso.
  final BaAnimazioneLogo? animazione;

  /// Il lato del quadrato in cui sta il logo: 48 a 375, 60 a 744 (050).
  final double lato;
  final String semanticsLabel;
  final Color colore;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: semanticsLabel,
      image: true,
      excludeSemantics: true,
      child: SizedBox(width: lato, height: lato, child: CustomPaint(painter: _LogoPainter(colore, animazione))),
    );
  }
}

class _LogoPainter extends CustomPainter {
  _LogoPainter(this.colore, this.animazione) : super(repaint: animazione?.orologio);
  final Color colore;
  final BaAnimazioneLogo? animazione;

  /// Il raggio in alto (il suo centro è sopra, x ≈ 84,8) e l'indice nella lista.
  static const int _raggioInAlto = 21;
  static const double _centro = _vista / 2;

  /// Quanto un raggio acceso si sposta in fuori al massimo, nel viewBox (052).
  static const double _spostamento = BaSplashTokens.raggioSpostamento;
  static const double _opacitaSpento = BaSplashTokens.raggioSpentoOpacita;
  static const double _vista = 170; // il lato del viewBox del file
  static const double _tratto = 4.252; // lo spessore dei raggi, nel viewBox
  // x1, y1, x2, y2 per ogni raggio.
  static const List<double> _raggi = [
    133.523, 85.293, 151.722, 85.293,
    130.886, 95.838, 151.382, 100.516,
    128.165, 106.214, 145.684, 114.633,
    123.573, 116.249, 136.414, 126.454,
    116.429, 124.923, 125.273, 136.064,
    107.159, 131.811, 112.602, 142.952,
    96.614, 137.169, 98.655, 146.184,
    84.793, 140.401, 84.793, 145.844,
    72.462, 139.295, 71.356, 144.058,
    61.831, 132.917, 57.579, 141.847,
    54.688, 123.052, 42.782, 137.935,
    49.755, 113.187, 29.43, 129.515,
    44.483, 104.683, 20.926, 116.079,
    38.019, 96.008, 18.8, 100.346,
    32.832, 85.293, 21.096, 85.293,
    31.981, 73.217, 24.923, 71.601,
    35.893, 61.736, 29.515, 58.674,
    42.952, 51.956, 36.233, 46.513,
    51.796, 43.962, 45.673, 36.223,
    62.172, 38.349, 57.239, 27.974,
    73.652, 36.393, 70.251, 21.426,
    84.793, 37.584, 84.793, 17.344,
    95.168, 39.965, 100.186, 17.854,
    105.714, 41.921, 114.048, 24.487,
    117.194, 44.642, 124.508, 35.458,
    127.825, 51.021, 132.162, 47.449,
    134.373, 61.396, 139.476, 58.93,
    135.564, 73.727, 146.789, 71.176,
  ];

  Path _lettere() {
    final p = Path();
    p.moveTo(63.963, 107.138);
    p.lineTo(54.19, 106.387);
    p.lineTo(54.19, 105.808);
    p.lineTo(54.768, 105.693);
    p.quadraticBezierTo(57.024, 105.172, 57.024, 102.802);
    p.lineTo(57.024, 71.865);
    p.quadraticBezierTo(57.024, 70.651, 56.648, 70.015);
    p.quadraticBezierTo(56.272, 69.379, 55.115, 69.147);
    p.lineTo(54.306, 68.916);
    p.lineTo(54.306, 68.338);
    p.lineTo(64.599, 65.851);
    p.lineTo(65.293, 66.372);
    p.lineTo(65.061, 74.525);
    p.lineTo(65.061, 80.365);
    p.quadraticBezierTo(66.969, 79.035, 69.225, 78.371);
    p.quadraticBezierTo(71.48, 77.706, 73.793, 77.706);
    p.quadraticBezierTo(77.089, 77.706, 79.633, 79.238);
    p.quadraticBezierTo(82.177, 80.77, 83.652, 83.98);
    p.quadraticBezierTo(85.126, 87.189, 85.126, 92.22);
    p.quadraticBezierTo(85.126, 97.25, 83.478, 100.575);
    p.quadraticBezierTo(81.83, 103.9, 79.084, 105.577);
    p.quadraticBezierTo(76.337, 107.254, 73.041, 107.254);
    p.quadraticBezierTo(70.902, 107.254, 68.733, 106.676);
    p.quadraticBezierTo(66.565, 106.098, 64.888, 105.057);
    p.close();
    p.moveTo(70.15, 105.288);
    p.quadraticBezierTo(72, 105.288, 73.388, 104.132);
    p.quadraticBezierTo(74.776, 102.975, 75.585, 100.171);
    p.quadraticBezierTo(76.395, 97.366, 76.395, 92.451);
    p.quadraticBezierTo(76.395, 87.536, 75.643, 84.876);
    p.quadraticBezierTo(74.891, 82.216, 73.533, 81.175);
    p.quadraticBezierTo(72.174, 80.134, 70.265, 80.134);
    p.quadraticBezierTo(67.548, 80.134, 65.235, 81.638);
    p.lineTo(65.235, 103.842);
    p.quadraticBezierTo(66.333, 104.536, 67.49, 104.912);
    p.quadraticBezierTo(68.646, 105.288, 70.15, 105.288);
    p.close();
    p.moveTo(96.267, 107.254);
    p.quadraticBezierTo(92.913, 107.254, 90.629, 105.346);
    p.quadraticBezierTo(88.345, 103.438, 88.345, 99.852);
    p.quadraticBezierTo(88.345, 97.135, 91.12, 94.851);
    p.quadraticBezierTo(93.896, 92.567, 99.852, 91.41);
    p.quadraticBezierTo(100.777, 91.237, 101.934, 91.034);
    p.quadraticBezierTo(103.09, 90.832, 104.362, 90.6);
    p.lineTo(104.362, 86.032);
    p.quadraticBezierTo(104.362, 82.1, 103.408, 80.51);
    p.quadraticBezierTo(102.454, 78.92, 100.43, 78.92);
    p.quadraticBezierTo(99.043, 78.92, 98.233, 79.816);
    p.quadraticBezierTo(97.423, 80.712, 97.192, 82.91);
    p.lineTo(97.076, 83.546);
    p.quadraticBezierTo(96.961, 86.032, 95.862, 87.189);
    p.quadraticBezierTo(94.763, 88.345, 93.144, 88.345);
    p.quadraticBezierTo(91.641, 88.345, 90.658, 87.42);
    p.quadraticBezierTo(89.675, 86.495, 89.675, 84.934);
    p.quadraticBezierTo(89.675, 82.563, 91.323, 80.944);
    p.quadraticBezierTo(92.971, 79.325, 95.689, 78.515);
    p.quadraticBezierTo(98.406, 77.706, 101.587, 77.706);
    p.quadraticBezierTo(106.733, 77.706, 109.538, 80.221);
    p.quadraticBezierTo(112.342, 82.736, 112.342, 88.403);
    p.lineTo(112.342, 101.182);
    p.quadraticBezierTo(112.342, 103.785, 114.771, 103.785);
    p.lineTo(116.043, 103.785);
    p.lineTo(116.563, 104.247);
    p.quadraticBezierTo(115.465, 105.635, 114.164, 106.387);
    p.quadraticBezierTo(112.863, 107.138, 110.492, 107.138);
    p.quadraticBezierTo(107.948, 107.138, 106.473, 105.953);
    p.quadraticBezierTo(104.998, 104.768, 104.536, 102.802);
    p.quadraticBezierTo(102.801, 104.652, 100.98, 105.953);
    p.quadraticBezierTo(99.158, 107.254, 96.267, 107.254);
    p.close();
    p.moveTo(99.794, 103.727);
    p.quadraticBezierTo(100.951, 103.727, 101.963, 103.177);
    p.quadraticBezierTo(102.975, 102.628, 104.362, 101.472);
    p.lineTo(104.362, 91.757);
    p.quadraticBezierTo(103.784, 91.873, 103.206, 91.988);
    p.quadraticBezierTo(102.628, 92.104, 101.876, 92.22);
    p.quadraticBezierTo(99.216, 92.913, 97.626, 94.562);
    p.quadraticBezierTo(96.036, 96.21, 96.036, 98.985);
    p.quadraticBezierTo(96.036, 101.356, 97.134, 102.541);
    p.quadraticBezierTo(98.233, 103.727, 99.794, 103.727);
    p.close();
    return p;
  }

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / _vista, size.height / _vista);
    final raggio = Paint()
      ..color = colore
      ..style = PaintingStyle.stroke
      ..strokeWidth = _tratto
      ..strokeCap = StrokeCap.round;
    final a = animazione;
    if (a == null) {
      for (var i = 0; i < _raggi.length; i += 4) {
        canvas.drawLine(Offset(_raggi[i], _raggi[i + 1]), Offset(_raggi[i + 2], _raggi[i + 3]), raggio);
      }
      canvas.drawPath(_lettere(), Paint()..color = colore);
      return;
    }
    final t = a.orologio.value;
    // La pulsazione scala il logo intorno al centro.
    final scala = a.scala(t);
    canvas.translate(_centro, _centro);
    canvas.scale(scala, scala);
    canvas.translate(-_centro, -_centro);
    for (var i = 0; i < BaLogo.numeroRaggi; i++) {
      final k = (i - _raggioInAlto + BaLogo.numeroRaggi) % BaLogo.numeroRaggi;
      final acceso = a.raggio(t, k).clamp(0.0, 1.0);
      final b = i * 4;
      final x1 = _raggi[b], y1 = _raggi[b + 1], x2 = _raggi[b + 2], y2 = _raggi[b + 3];
      // In fuori dal centro e di nuovo dentro: massimo a metà (4·p·(1−p) vale 1 a p = ½, 0 agli estremi).
      final dx = (x1 + x2) / 2 - _centro, dy = (y1 + y2) / 2 - _centro;
      final d = Offset(dx, dy).distance;
      final sposta = _spostamento * 4 * acceso * (1 - acceso) / (d == 0 ? 1 : d);
      raggio.color = colore.withValues(alpha: colore.a * (_opacitaSpento + (1 - _opacitaSpento) * acceso));
      canvas.drawLine(Offset(x1 + dx * sposta, y1 + dy * sposta), Offset(x2 + dx * sposta, y2 + dy * sposta), raggio);
    }
    canvas.drawPath(_lettere(), Paint()..color = colore.withValues(alpha: colore.a * a.lettere(t).clamp(0.0, 1.0)));
  }

  @override
  bool shouldRepaint(_LogoPainter vecchio) => vecchio.colore != colore || vecchio.animazione != animazione;
}
