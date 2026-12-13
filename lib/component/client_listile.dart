import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:popover/popover.dart';
import 'package:popup_menu/popup_menu.dart';

class ClientListile extends StatefulWidget {
  ClientListile({
    super.key,
    this.email,
    required this.txt,

    required this.onpre,
  });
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
                bodyBuilder: (ctx) {
                  return Container(
                    color: Colors.blue.shade100.withAlpha(100),
                    height: 50,
                    width: 100,
                    child: Row(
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
                                          onPressed: widget.onpre,
                                          child: Text("Delete"),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            );
                          },
                          icon: Icon(Icons.edit),
                        ),
                        IconButton(
                          onPressed: () {
                            showDialog(
                              barrierColor: Colors.black.withAlpha(150),
                              context: context,
                              builder: (context) {
                                return AlertDialog(
                                  title: Text(
                                    "Delete Client",
                                    style: TextStyle(fontWeight: .bold),
                                  ),
                                  content: Text(
                                    "Are you sure you want to delete this item? This action cannot be undone.",
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () {
                                        Navigator.pop(ctx);
                                        Navigator.pop(context);
                                      },
                                      child: Text(
                                        "Cancel",
                                        style: TextStyle(
                                          color: Theme.of(context)
                                              .colorScheme
                                              .onSurface,
                                        ),
                                      ),
                                    ),
                                    ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.red,
                                      ),
                                      onPressed: widget.onpre,
                                      child: Text(
                                        "Delete",
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontWeight: .bold,
                                        ),
                                      ),
                                    ),
                                  ],
                                );
                              },
                            );
                          },
                          icon: Icon(Icons.delete, color: Colors.red.shade500),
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
