import 'package:flutter/material.dart';
import 'package:homework_8/constants/appbar.dart';
import 'package:homework_8/extentions.dart/nav.dart';
import 'package:homework_8/screens/details_screen.dart';
import 'package:homework_8/services/api.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: mainAppBar,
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
              return InkWell( onTap: () => context.push(DetailsScreen( model: snapshot.data![index],)),
                child: Container(
                   margin: EdgeInsets.all(30),
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(167, 1, 70, 67),
                    borderRadius: BorderRadius.all(Radius.circular(30)),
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
                      Text(snapshot.data![index].title!, style: TextStyle(color: Colors.white),),
                      Text("⭐${snapshot.data![index].rating}", style: TextStyle(color: Colors.white))
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
