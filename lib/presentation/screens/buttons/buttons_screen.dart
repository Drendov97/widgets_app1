import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:widgets_app1/presentation/screens/home_screen.dart';

class ButtonsScreen extends StatelessWidget {
static const name = 'buttons_screen';

  const ButtonsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('buttons screen'),
      ),
      body: const _ButtonsView(),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.arrow_back_ios_new_rounded),
        onPressed: (){
          context.pop();
        }
        ),
    );
  }
}

class _ButtonsView extends StatelessWidget {
  const _ButtonsView();

  @override
  Widget build(BuildContext context) {
    return  SizedBox(
      width: double.infinity,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
        child: Wrap(
          spacing: 10,
          alignment: WrapAlignment.center,
          children: [
            ElevatedButton(onPressed: (){},child: const Text('Elevated Button')),
            const ElevatedButton(onPressed: null,child:  Text('Disabled Button')),
             ElevatedButton.icon(
              onPressed: (){},
              icon:  Icon(Icons.access_alarm_outlined),
              label: const Text('Elevated Icon')
             ),

             FilledButton(onPressed: (){}, child: const Text('Filled')),
             FilledButton.icon(
              onPressed: (){},
              icon: const Icon(Icons.accessibility_new_outlined),
               label: const Text('Filled Icon'),
               ),

               OutlinedButton(onPressed: (){}, child: const Text('Outline')),
               TextButton(onPressed: (){}, child: const Text('Text')),
               IconButton(onPressed: (){}, icon: const Icon(Icons.app_registration_rounded)),

               const CustomButton()
          ],
        ),
      ),
    );
  }
}

class CustomButton extends StatelessWidget {

  
  const CustomButton({super.key});

  @override
  Widget build(BuildContext context) {
final colors= Theme.of(context).colorScheme;

    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Material(
        color: Colors.blue,
        child: InkWell(
          onTap: (){},
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            child: Text('Hola mundo', style: TextStyle(color: Colors.white),)
            ),
        ),
      ),
    );
  }
}