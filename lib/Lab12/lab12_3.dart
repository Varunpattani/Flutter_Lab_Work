import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class Lab123 extends StatelessWidget {
  const Lab123({super.key});

  @override
  Widget build(BuildContext context) {
    DateTime diddy = DateTime.now();
    String da = DateFormat("dd-MM-yyyy").format(diddy);
    return Scaffold(
      body: Text(da),
    );
  }
}
