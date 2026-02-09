import 'package:flutter/material.dart';
import 'screens/login_screen.dart';
void main() {
runApp(const EmployeeApp());
}
class EmployeeApp extends StatelessWidget {
const EmployeeApp({super.key});
@override
Widget build(BuildContext context) {
return const MaterialApp(
debugShowCheckedModeBanner: false,
home: LoginScreen(),
);
}
}