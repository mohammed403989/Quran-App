import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quran_app/cubits/get%20tsabeeh%20cuibt/tasbeeh_cubit.dart';
import 'package:quran_app/view/ziker_selection_screen.dart';

class TasbeehScreen extends StatefulWidget {
  const TasbeehScreen({super.key});

  @override
  _TasbeehScreenState createState() => _TasbeehScreenState();
}

class _TasbeehScreenState extends State<TasbeehScreen> {
  String selectedZikr = "سُبْحَانَ اللَّهِ";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey[900],
      appBar: AppBar(
        backgroundColor: Color(0xFFFFE4B5),
        centerTitle: true,
        title: Text(
          "السبحة",
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: Icon(Icons.refresh, color: Colors.black, size: 28),
          onPressed: () {
            context.read<TasbeehCubit>().reset();
          },
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.arrow_forward, color: Colors.black, size: 28),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ],
      ),

      // 🔹 جعل GestureDetector يحيط بكل الشاشة
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          context.read<TasbeehCubit>().increment();
        },
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Text(
                selectedZikr,
                style: TextStyle(fontSize: 30, color: Colors.white),
              ),
              SizedBox(height: 20),
              BlocBuilder<TasbeehCubit, int>(
                builder: (context, count) {
                  return Text(
                    "$count",
                    style: TextStyle(fontSize: 50, color: Colors.white),
                  );
                },
              ),
              SizedBox(height: 40),
              // IconButton(
              //   icon: Icon(
              //     Icons.fiber_manual_record,
              //     size: 50,
              //     color: Colors.amber,
              //   ),
              //   onPressed: () async {
              //     final result = await Navigator.push(
              //       context,
              //       MaterialPageRoute(
              //         builder: (context) => ZikrSelectionScreen(),
              //       ),
              //     );
              //     if (result != null) {
              //       setState(() {
              //         selectedZikr = result;
              //       });
              //       // ignore: use_build_context_synchronously
              //       context.read<TasbeehCubit>().reset();
              //     }
              //   },
              // ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFFFFE4B5),
                  minimumSize: Size(300, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                onPressed: () async {
                  final result = await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ZikrSelectionScreen(),
                    ),
                  );
                  if (result != null) {
                    setState(() {
                      selectedZikr = result;
                    });
                    // ignore: use_build_context_synchronously
                    context.read<TasbeehCubit>().reset();
                  }
                },
                child: Text(
                  " اضغط لختيار الذكر",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
