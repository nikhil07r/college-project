import 'package:flutter/material.dart';
import '../models/employee.dart';
import '../core/api_client.dart';
import '../core/auth_storage.dart';
class EmployeeForm extends StatelessWidget {
const EmployeeForm({super.key});
@override
Widget build(BuildContext context) {
final nameController = TextEditingController();
final emailController = TextEditingController();
final roleController = TextEditingController();
return Scaffold(
appBar: AppBar(title: const Text("Add Employee")),
body: Padding(
padding: const EdgeInsets.all(16),
child: Column(
children: [
TextField(
controller: nameController,
decoration: const InputDecoration(labelText: "Name"),
),
TextField(
controller: emailController,
decoration: const InputDecoration(labelText: "Email"),
),
TextField(
controller: roleController,
decoration: const InputDecoration(labelText: "Role"),
),
const SizedBox(height: 20),
ElevatedButton(
onPressed: () async {
final emp = Employee(
name: nameController.text,
email: emailController.text,
role: roleController.text,
);
final token = await AuthStorage.getToken();
await ApiClient.post(
"/employees",
emp.toJson(),
token ?? "",
);
},
child: const Text("Save Employee"),
),
],
),
),
);
}
}