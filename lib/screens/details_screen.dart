import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:homework_8/constants/appbar.dart';
import 'package:homework_8/models/Beauty.dart';

class DetailsScreen extends StatelessWidget {
  final Beauty model;
  const DetailsScreen({super.key, required this.model});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: mainAppBar,
      backgroundColor: const Color.fromARGB(255, 1, 48, 48),
      body: ListView(
        padding: EdgeInsetsGeometry.all(6),
        children: [
          Column(
            children: [
              Container(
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
                child: Image.network(model.images![0]),
              ),
              Text(
                model.title!,
                style: TextStyle(color: Colors.white, fontSize: 30),
              ),
              Text(
                model.description ?? "No description",
                style: TextStyle(color: Colors.white),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
