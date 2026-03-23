import 'package:flutter/material.dart';
import '../../util/cores.dart';

class BottomBoxShadow extends BoxShadow {
  const BottomBoxShadow({
    super.blurRadius = 18.0, // Raio de desfoque padrão
    super.offset = const Offset(0, 10), // Deslocamento para baixo
  });

  @override
  Color get color => Cores.boxShadow;
}