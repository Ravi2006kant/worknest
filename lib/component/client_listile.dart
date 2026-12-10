import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:popover/popover.dart';
import 'package:popup_menu/popup_menu.dart';

class ClientListile extends StatefulWidget {
  ClientListile({super.key, this.email, required this.txt, required this.onpre  });
  Text txt;
  // IconData? ico;
  String? email;
void Function()? onpre;

  @override
  State<ClientListile> createState() => _ClientListileState();
}

class _ClientListileState extends State<ClientListile> {


  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(child: Icon(Icons.person, color: Colors.white)),
      title: widget.txt,
      subtitle: Text('${widget.email}'),
      trailing: Builder(
        builder: (context) {
          return InkWell(
            onTap: () {
              showPopover(
                context: context,
                bodyBuilder: (context) {
                  return Container(
                    height: 100,
                    width: 100,
                    child: Column(
                      children: [
                        IconButton(
                          onPressed: () {
                            showDialog(
                              barrierColor: Colors.black.withAlpha(150),
                              context: context,
                              builder: (context) {
                                return Center(
                                  child: Container(
                                    color: Colors.black,
                                    height: 200,
                                    width: 200,
                                    child: Column(
                                      children: [
                                        Text(
                                          "Are you sure you want to delete ?",
                                        ),
                                        ElevatedButton(
                                          onPressed:widget.onpre,
                                          child: Text("Delete"),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            );
                          },
                          icon: Icon(Icons.delete),
                        ),
                      ],
                    ),
                  );
                },
              );
              // PopupMenu(context: context, items: [
              //    MenuItem(title: "helo"),
              //    MenuItem(title: "helo"),
              // ]);
            },
            child: Icon(Icons.more_vert_rounded),
          );
        },
      ),
    );
  }
}
