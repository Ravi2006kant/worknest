import 'dart:ffi';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../component/appbar_common.dart';
import '../../component/btn.dart';
import '../../component/client_textfield.dart';
import '../../component/invoice_card.dart';
import '../../component/invoice_textfield.dart';

class InvoicesScreen extends StatefulWidget {
  const InvoicesScreen({super.key});

  @override
  State<InvoicesScreen> createState() => _InvoicesScreenState();
}

class _InvoicesScreenState extends State<InvoicesScreen> {
  final name = TextEditingController();

  final email = TextEditingController();

  final phone = TextEditingController();

  final notes = TextEditingController();

  @override
  Widget build(BuildContext context) {
    Set<Bool> selected;
    return Scaffold(
      appBar: AppbarCommon(
        txt: "Invoice",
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

                      InvoiceTextfield(txt: "he", ic: 2, cont: email, ico: Icons.delete,),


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
                     name.clear();
                     email.clear();
                     notes.clear();
                     phone.clear();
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
      body: Column(

        children: [

InvoiceCard(txt: '#inv 001', status: 'cancelled',),
InvoiceCard(txt: '#inv 001', status: 'inProgress',),
InvoiceCard(txt: '#inv 002', status: 'pending',),

          // SegmentedButton(segments: [
          //
          //   ButtonSegment(label: Text("All"),value: false)
          // ], selected:(){
          //
          // }),
        ],
      ),
    );
  }
}
