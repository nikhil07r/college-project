import 'package:flutter/material.dart';
import '../core/auth_storage.dart';
import 'employee_form.dart';
class LoginScreen extends StatelessWidget {
const LoginScreen({super.key});
@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(title: const Text("Login")),
body: Center(
child: ElevatedButton(
onPressed: () async {
await AuthStorage.saveToken("dummy-jwt-token");
Navigator.push(
context,
MaterialPageRoute(builder: (_) => const EmployeeForm()),
);
},
child: const Text("Login"),
),
),
);
}
}