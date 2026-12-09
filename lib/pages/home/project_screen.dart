import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../component/appbar_common.dart';
import '../../component/btn.dart';
import '../../component/client_textfield.dart';

class ProjectScreen extends StatefulWidget {
  const ProjectScreen({super.key});

  @override
  State<ProjectScreen> createState() => _ProjectScreenState();
}

class _ProjectScreenState extends State<ProjectScreen> {
  final name = TextEditingController();

  final email = TextEditingController();

  final phone = TextEditingController();

  final notes = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppbarCommon(
        txt: "Projects",
        ontap: () {
          showModalBottomSheet(
            context: context,
            builder: (builder) {
              return Column(
                children: [
                  Text(
                    "Create Invoice",
                    style: TextStyle(fontSize: 25, fontWeight: .bold),
                  ),
                  ClientTextfield(txt: "Client", ic: 1, cont: name),
                  ClientTextfield(
                    txt: "Project (Optional)",
                    ic: 2,
                    cont: phone,
                  ),
                  ClientTextfield(txt: "", ic: 2, cont: email),
                  ClientTextfield(txt: "Notes (optional)", ic: 2, cont: notes),
                  Btn(
                    txt: "Save Client",
                    onPress: () {
                      setState(() {});
                      Navigator.pop(context);
                    },
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: Text(
                      "Cancel",
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: .bold,
                        fontSize: 17,
                      ),
                    ),
                  ),
                  // ElevatedButton(
                  //   style: ButtonStyle(
                  //     backgroundColor: WidgetStatePropertyAll(
                  //       Theme.of(context).colorScheme.primary,
                  //     ),
                  //   ),
                  //   onPressed: () {
                  //     setState(() {});
                  //     Navigator.pop(context);
                  //   },
                  //   child: Text("Save Client"),
                  // ),
                ],
              );
            },
          );
        },
      ),

      body: SafeArea(
        child: Column(
          children: [
            Row(
              children: [
                FilledButton(onPressed: () {}, child: Text("Add")),
                FilledButton(onPressed: () {}, child: Text("Paid")),
                FilledButton(onPressed: () {}, child: Text("Pending")),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
