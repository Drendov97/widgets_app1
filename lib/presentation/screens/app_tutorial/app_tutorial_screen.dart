import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:widgets_app1/config/router/app_router.dart';

class SlideInfo {
  final String title;
  final String caption;
  final String imageUrl;

  SlideInfo(this.title, this.caption, this.imageUrl);

  
}

final slides = <SlideInfo>[
  SlideInfo('busca la comida', 'Nisi id dolore Lorem et elit cupidatat.', 'assets/images/1.png'),
  SlideInfo('Entrega rapida', 'Elit eu minim exercitation voluptate eiusmod dolore ullamco nisi in nisi.', 'assets/images/2.png'),
  SlideInfo('Disfruta la comida', 'Magna sunt et magna pariatur ad nisi est.', 'assets/images/3.png'),
];

class AppTutorialScreen extends StatefulWidget {

   final PageController pageViewcontroller = PageController();
   bool endReach = false;
   

   @override
   void initState() {
     

     pageViewcontroller.addListener((){

     });
     final page = pageViewcontroller.page ?? 0;
     
     
   }



  static const name = 'tutorial_screen';

   AppTutorialScreen({super.key});

  @override
  State<AppTutorialScreen> createState() => _AppTutorialScreenState();
}

class _AppTutorialScreenState extends State<AppTutorialScreen> {
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          PageView(
            
            physics: const BouncingScrollPhysics(),
            children: slides.map(
              (slideData) => _Slide(
                title: slideData.title,
                 caption: slideData.caption,
                  imageUrl: slideData.imageUrl
                  ),
            ).toList()
          ),

          Positioned(
            right: 20,
            top: 50,
            child: TextButton(
              onPressed: ()=> context.pop(),
               child: Text('Salir'))
            ),

//endReached ? // Si se ha llegado al final muestra el boton (comenzar)
            Positioned(
              bottom: 30,
              right: 30,
              child: FilledButton(
                onPressed: () => context.pop(),
                 child: const Text('Comenzar'))
              ),//: const SizedBox(),
        ],
      )
    );
  }
}

class _Slide extends StatelessWidget {
  final String title;
  final String caption;
  final String imageUrl;

  const _Slide({super.key, required this.title, required this.caption, required this.imageUrl});

  @override
  Widget build(BuildContext context) {

    final titleStyle = Theme.of(context).textTheme.titleLarge;
    final captionStyle = Theme.of(context).textTheme.bodySmall;
    return Padding(

      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Image(
              image: AssetImage(imageUrl),
              ),
              const SizedBox(height: 20,),
              Text(title, style: titleStyle,),
              const SizedBox(height: 20,),
              Text(caption, style: captionStyle,),

          ],
        ),
      ),
      );
  }
}