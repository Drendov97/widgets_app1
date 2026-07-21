import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:widgets_app1/config/router/app_router.dart';

class InfiniteScrollScreen extends StatefulWidget {

  static const name = 'infinite_screen';


  const InfiniteScrollScreen({super.key});

  @override
  State<InfiniteScrollScreen> createState() => _InfiniteScrollScreenState();
}

class _InfiniteScrollScreenState extends State<InfiniteScrollScreen> {

  List<int>imagesIds =[1,2,3,4,5];
  final ScrollController scrollController = ScrollController();
  bool isLoading = false;

  @override
  void initState() {
    
    super.initState();
    final double positionIni = scrollController.position.pixels + 500;
    final double positionFin = scrollController.position.maxScrollExtent;

    scrollController.addListener((){
      
    });
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();

  }

  Future loadNextPage() async {
    isLoading = true;
  }

  Future<void> onRefresh() async{
    await Future.delayed(const Duration(seconds: 3));

    

  final lastId = imagesIds.last;
  imagesIds.clear();

  imagesIds.add(lastId + 1);
  addFiveImages();

  }

  void addFiveImages(){
    final lastId = imagesIds.last;

    imagesIds.addAll(
      [1,2,3,4,5].map((e) => lastId + e)
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: MediaQuery.removePadding(
        context: context,
        removeTop: true,
        removeBottom: true,
        child: ListView.builder(
          controller: scrollController,
          itemCount: imagesIds.length,
          itemBuilder: (context, index){
            return FadeInImage(
              fit: BoxFit.cover,
              width: double.infinity,
              height: 300,
              placeholder: AssetImage('assets/images/jar-loading.gif'),
               image: NetworkImage('https://picsum.photos/id/${imagesIds[index]}/500/300')
               );
          },
        
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: ()=> context.pop(),
        child: const Icon(Icons.arrow_back_ios),
        ),
    );
  }
}