import 'package:flutter/material.dart';

class SnackbarScreen extends StatelessWidget {

  static const name = 'snackbar_screen';

  const SnackbarScreen({super.key});

  void showCustomSnackbar(BuildContext context){

    final snackback = SnackBar(
      content: const Text('Hola mundo'),
      action: SnackBarAction(label: 'Ok', onPressed: (){}),
      duration: const Duration(seconds: 2),
      );

    ScaffoldMessenger.of(context).showSnackBar(snackback);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Snackbars y dialogos'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FilledButton.tonal(
              onPressed: (){
                showAboutDialog(context: context);
              },
               child: const Text('Licencias usadas')
              ),
              SizedBox(),
              FilledButton.tonal(
              onPressed: (){},
               child: const Text('Mostrar dialogos')
              ),
          ],
        )
      ),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: ()=>showCustomSnackbar(context),
        label: const Text('Show Snackbar'),
        icon: Icon(Icons.remove_red_eye_outlined),
        ),
    );
  }
}