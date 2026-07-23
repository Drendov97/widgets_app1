import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:widgets_app1/config/theme/app_theme.dart';

//Un simple booleano
final isDarkModeProvider = StateProvider((ref)=>false);

final selectedColorProvider = StateProvider((ref)=>0);

//Lista de colores inmutables
final colorListProvider = Provider((ref) => colorList);