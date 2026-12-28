// Il tema di un DEN ha la sua icona (053c, D-069): la mappa dal nome del tema all'icona sta qui, nel prototipo, non nel
// design system. Un tema senza icona (per esempio «Cinema», fuori dagli otto: `aperte.md`) resta senza segno.
import '../design_system/icone.dart';

const Map<String, BaTipoIcona> iconeDeiTemi = {
  'Chiacchiere': BaTipoIcona.chiacchiere,
  'Musica': BaTipoIcona.musica,
  'Libri': BaTipoIcona.libri,
  'Cucina': BaTipoIcona.cucina,
  'Notte': BaTipoIcona.notte,
  'Sport': BaTipoIcona.sport,
  'Lavoro': BaTipoIcona.lavoro,
  'Imparare': BaTipoIcona.imparare,
};

/// L'icona del tema [nome], o nulla se non ne ha.
BaTipoIcona? iconaDelTema(String? nome) => nome == null ? null : iconeDeiTemi[nome];
