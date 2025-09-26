import 'package:flutter/material.dart';

void main(){
  runApp(Myapp());
}

class Myapp extends StatelessWidget {
  const Myapp({super.key});

  @override
  Widget build(BuildContext context) {
      return const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Homepage(),
      );
  }
}

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  @override
  Widget build(BuildContext context) {
      return Scaffold(
        appBar: AppBar(
          title: const Center(child: Text("Gesture Detector"),),
          backgroundColor: Colors.amber,
        ),
        body: Padding(
          padding: const EdgeInsets.all(10.0),
          child: GestureDetector(
            onTap: (){
              print("tapped me");
              var snackbar= const SnackBar(content: Text("onTap"),);
              ScaffoldMessenger.of(context).showSnackBar(snackbar);

            },
            onDoubleTap:(){
              print("On double tap");
              dynamic snackbar= const SnackBar(content: Text("ondouble tap"),);
              ScaffoldMessenger.of(context).showSnackBar(snackbar);
            },
            onLongPress: (){
              print("longpress");
              dynamic snackbar = const SnackBar(content: Text("long press"));
              ScaffoldMessenger.of(context).showSnackBar(snackbar);
            },
            child: Container(
              height: 200,
              width: 150,
              color: Colors.red,
              child: const Center(child: Text("tap me"),),
            ),
          ),
        ),
      );
  }
}
