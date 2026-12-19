// import 'package:flutter/material.dart';
//
// class ClientListile extends StatelessWidget {
//   const ClientListile({
//     super.key,
//     required this.txt,
//     required this.email,
//     required this.phone,
//     required this.notes,
//     required this.onpre,
//   });
//
//   final String txt;
//   final String email;
//   final String phone;
//   final String notes;
//   final Future<void> Function() onpre;
//
//   @override
//   Widget build(BuildContext context) {
//     return ListTile(
//       leading: const CircleAvatar(
//         child: Icon(Icons.person),
//       ),
//
//       title: Text(
//         txt,
//         style: const TextStyle(fontWeight: FontWeight.bold),
//       ),
//
//       subtitle: Text(email),
//
//       onTap: () {
//         showModalBottomSheet(
//           context: context,
//           isScrollControlled: true,
//           shape: const RoundedRectangleBorder(
//             borderRadius: BorderRadius.vertical(
//               top: Radius.circular(25),
//             ),
//           ),
//           builder: (context) {
//             return Padding(
//               padding: const EdgeInsets.fromLTRB(20, 20, 20, 30),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Center(
//                     child: Container(
//                       height: 5,
//                       width: 40,
//                       decoration: BoxDecoration(
//                         color: Colors.grey.shade400,
//                         borderRadius: BorderRadius.circular(10),
//                       ),
//                     ),
//                   ),
//
//                   const SizedBox(height: 20),
//
//                   Center(
//                     child: CircleAvatar(
//                       radius: 30,
//                       child: Icon(Icons.person, size: 35),
//                     ),
//                   ),
//
//                   const SizedBox(height: 12),
//
//                   Center(
//                     child: Text(
//                       txt,
//                       style: const TextStyle(
//                         fontSize: 22,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ),
//
//                   const SizedBox(height: 25),
//
//                   _detail(Icons.email_outlined, 'Email', email),
//
//                   _detail(
//                     Icons.phone_outlined,
//                     'Phone',
//                     phone.isEmpty ? 'Not provided' : phone,
//                   ),
//
//                   _detail(
//                     Icons.notes,
//                     'Notes',
//                     notes.isEmpty ? 'No notes' : notes,
//                   ),
//
//                   const SizedBox(height: 20),
//
//                   SizedBox(
//                     width: double.infinity,
//                     child: ElevatedButton.icon(
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: Colors.red,
//                         foregroundColor: Colors.white,
//                         padding: const EdgeInsets.symmetric(vertical: 13),
//                       ),
//                       onPressed: () async {
//                         final confirm = await showDialog<bool>(
//                           context: context,
//                           builder: (dialogContext) {
//                             return AlertDialog(
//                               title: const Text('Delete Client'),
//                               content: const Text(
//                                 'Are you sure you want to delete this client?',
//                               ),
//                               actions: [
//                                 TextButton(
//                                   onPressed: () {
//                                     Navigator.pop(dialogContext, false);
//                                   },
//                                   child: const Text('Cancel'),
//                                 ),
//                                 ElevatedButton(
//                                   onPressed: () {
//                                     Navigator.pop(dialogContext, true);
//                                   },
//                                   child: const Text('Delete'),
//                                 ),
//                               ],
//                             );
//                           },
//                         );
//
//                         if (confirm == true) {
//                           try {
//                             await onpre();
//
//                             if (context.mounted) {
//                               Navigator.pop(context);
//                             }
//                           } catch (e) {
//                             if (context.mounted) {
//                               ScaffoldMessenger.of(context).showSnackBar(
//                                 const SnackBar(
//                                   content: Text('Failed to delete client'),
//                                 ),
//                               );
//                             }
//                           }
//                         }
//                       },
//                       icon: const Icon(Icons.delete_outline),
//                       label: const Text('Delete Client'),
//                     ),
//                   ),
//                 ],
//               ),
//             );
//           },
//         );
//       },
//
//       trailing: const Icon(Icons.arrow_forward_ios, size: 16),
//     );
//   }
//
//   Widget _detail(IconData icon, String title, String value) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 18),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Icon(icon, size: 22, color: Colors.blueGrey),
//           const SizedBox(width: 12),
//
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   title,
//                   style: const TextStyle(
//                     fontSize: 13,
//                     color: Colors.grey,
//                   ),
//                 ),
//                 const SizedBox(height: 4),
//                 Text(
//                   value,
//                   style: const TextStyle(
//                     fontSize: 15,
//                     fontWeight: FontWeight.w500,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:popover/popover.dart';

class ClientListile extends StatelessWidget {
  const ClientListile({
    super.key,
    required this.txt,
    required this.email,
    required this.phone,
    required this.notes,
    required this.onpre,
  });

  final String txt;
  final String email;
  final String phone;
  final String notes;
  final Future<void> Function() onpre;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const CircleAvatar(child: Icon(Icons.person)),

      title: Text(txt, style: const TextStyle(fontWeight: FontWeight.bold)),

      subtitle: Text(email),

      onTap: () {
        showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
          ),
          builder: (context) {
            return Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 30),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      height: 5,
                      width: 40,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade400,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  Center(
                    child: CircleAvatar(
                      radius: 30,
                      child: Icon(Icons.person, size: 35),
                    ),
                  ),

                  const SizedBox(height: 12),

                  Center(
                    child: Text(
                      txt,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),

                  _detail(Icons.email_outlined, 'Email', email),

                  _detail(
                    Icons.phone_outlined,
                    'Phone',
                    phone.isEmpty ? 'Not provided' : phone,
                  ),

                  _detail(
                    Icons.notes,
                    'Notes',
                    notes.isEmpty ? 'No notes' : notes,
                  ),
                ],
              ),
            );
          },
        );
      },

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
                      onPressed: () async {
                        final confirm = await showDialog<bool>(
                          context: context,
                          builder: (dialogContext) {
                            return AlertDialog(

                              actions: [
 Container(
                                    padding: EdgeInsetsGeometry.symmetric(
                                      horizontal: 10,
                                      vertical: 15,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.red,
                                      borderRadius: BorderRadius.circular(25),
                                    ),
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

                        if (confirm == true) {
                          try {
                            await onpre();

                            if (context.mounted) {
                              Navigator.pop(context);
                            }
                          } catch (e) {
                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Failed to delete client'),
                                ),
                              );
                            }
                          }
                        }
                      },
                      icon: Icon(Icons.edit),
                    ),
                    IconButton(
                      onPressed: () async {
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
                                  onPressed: () async {
                                    try {
                                      await onpre();

                                      if (!context.mounted) return;

                                      Navigator.pop(context); // Close dialog
                                      Navigator.pop(ctx);     // Close popover
                                    } catch (e) {
                                      if (context.mounted) {
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(content: Text('Failed to delete client: $e')),
                                        );
                                      }
                                    }
                                  },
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

        },
        child: Icon(Icons.more_vert_rounded),
      );
    },
    ),
    );
  }

  Widget _detail(IconData icon, String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 22, color: Colors.blueGrey),
          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontSize: 13, color: Colors.grey),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}






