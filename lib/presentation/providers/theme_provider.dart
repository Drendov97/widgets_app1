import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:widgets_app1/config/theme/app_theme.dart';

//Un simple booleano
final isDarkModeProvider = StateProvider((ref)=>false);

final selectedColorProvider = StateProvider((ref)=>0);

//Lista de colores inmutables
final colorListProvider = Provider((ref) => colorList);

//Un objeto de tipo AppTheme (custom)
final themeNotifierProvider = StateNotifierProvider<ThemeNotifier,AppTheme>(
  (ref) =>ThemeNotifier(),
  );

//Can be named Controller or Notifier
class ThemeNotifier extends StateNotifier <AppTheme>{

    ThemeNotifier(): super(AppTheme());

    void toggleDarkmode(){
      state = state.copyWith(isDarkmode: !state.isDarkmode );
    }
    void changeColorIndex(int colorIndex){
      state = state.copyWith(selectedColor: colorIndex);
    }

}