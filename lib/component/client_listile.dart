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

                  _detailBtn(context),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _detailBtn(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton(
            style: ButtonStyle(
              backgroundColor: WidgetStatePropertyAll(Colors.blue.shade50),
            ),

            onPressed: () {
              final nameController = TextEditingController(text: txt);
              final emailController = TextEditingController(text: email);
              final phoneController = TextEditingController(
                text: phone == 'Not Provided' ? '' : phone,
              );
              final notesController = TextEditingController(
                text: notes == 'Not Provided' ? '' : notes,
              );

              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                builder: (context) {
                  return Padding(
                    padding: EdgeInsets.only(
                      left: 16,
                      right: 16,
                      top: 20,
                      bottom: MediaQuery.of(context).viewInsets.bottom + 20,
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text(
                            "Edit Details",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 20),

                          TextFormField(
                            controller: nameController,
                            decoration: const InputDecoration(
                              labelText: "Client Name",
                              border: OutlineInputBorder(),
                            ),
                          ),

                          const SizedBox(height: 12),

                          TextFormField(
                            controller: emailController,
                            decoration: const InputDecoration(
                              labelText: "Email Address",
                              border: OutlineInputBorder(),
                            ),
                          ),

                          const SizedBox(height: 12),

                          TextFormField(
                            controller: phoneController,
                            decoration: const InputDecoration(
                              labelText: "Phone Number",
                              hintText: "Optional",
                              border: OutlineInputBorder(),
                            ),
                          ),

                          const SizedBox(height: 12),

                          TextFormField(
                            controller: notesController,

                            decoration: const InputDecoration(
                              labelText: "Notes",
                              hintText: "Optional",
                              border: OutlineInputBorder(),
                            ),
                          ),

                          const SizedBox(height: 20),

                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: () {
                                // Update Firestore here
                                Navigator.pop(context);
                              },
                              child: const Text("Save Changes"),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ).whenComplete(() {
                nameController.dispose();
                emailController.dispose();
                phoneController.dispose();
                notesController.dispose();
              });
            },

            child: const Text(
              "Edit",
              style: TextStyle(fontWeight: .bold, color: Colors.blue),
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: ElevatedButton(
            onPressed: () {
              _detelete(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: const Text("Delete"),
          ),
        ),
      ],
    );
  }

  Future<void> _detelete(BuildContext context) async {
    final confirm = await showDialog<bool>(
      context: context,
      barrierColor: Colors.black.withAlpha(150),
      builder: (ctx) {
        return AlertDialog(
          title: const Text(
            "Delete Client",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          content: const Text(
            "Are you sure you want to delete this client? "
            "This action cannot be undone.",
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text("Delete"),
            ),
          ],
        );
      },
    );

    if (confirm != true) return;

    try {
      await onpre();

      if (!context.mounted) return;

      final messenger = ScaffoldMessenger.of(context);

      Navigator.pop(context);

      messenger.showSnackBar(
        const SnackBar(content: Text("Client deleted successfully")),
      );
    } catch (e) {
      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Failed to delete client"),
          backgroundColor: Colors.red,
        ),
      );
    }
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
