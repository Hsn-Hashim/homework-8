import 'package:flutter/material.dart';
import 'package:homework_8/services/api.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        title: Text("La vhor", style: TextStyle(fontFamily: "Cairo")),
      ),
      backgroundColor: const Color.fromARGB(255, 1, 48, 48),
      body: FutureBuilder(
        future: Api().getData(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          return ListView.builder(
            itemCount: snapshot.data!.length,
            itemBuilder: (context, index) {
              return Container(
                decoration: BoxDecoration(
                  color: const Color.fromARGB(158, 1, 133, 126),
                  borderRadius: BorderRadius.all(Radius.circular(3)),
                  boxShadow: [
                    BoxShadow(
                      color: const Color.fromARGB(215, 104, 205, 255),
                      blurRadius: 7,
                      spreadRadius: 5,
                      offset: Offset(3, 3),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Image.network(snapshot.data![index].images![0]),
                    Text(snapshot.data![index].title!),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
