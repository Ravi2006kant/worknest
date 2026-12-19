import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

import '../../component/appbar_common.dart';
import '../../component/btn.dart';
import '../../component/client_textfield.dart';
import '../../component/invoice_card.dart';
import '../../component/loading.dart';

class InvoicesScreen extends StatefulWidget {
  const InvoicesScreen({super.key});

  @override
  State<InvoicesScreen> createState() => _InvoicesScreenState();
}

class _InvoicesScreenState extends State<InvoicesScreen> {
  // Controllers
  final clientController = TextEditingController();
  final projectController = TextEditingController();
  final amountController = TextEditingController();
  final issueDateController = TextEditingController();
  final notesController = TextEditingController();

  // Selected IDs
  String? selectedClientId;
  String? selectedProjectId;

  DateTime? issueDate;

  bool isSaving = false;

  // Firebase user
  String? get uid => FirebaseAuth.instance.currentUser?.uid;

  // Date formatting
  String formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  // Show Client Picker
  Future<void> showClientPicker(StateSetter modalSetState) async {
    if (uid == null) return;

    try {
      final snapshot = await FirebaseFirestore.instance
          .collection('users')
          .doc(uid)
          .collection('clients')
          .get();

      if (!mounted) return;

      if (snapshot.docs.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('No clients found. Add a client first.'),
          ),
        );
        return;
      }

      showModalBottomSheet(
        context: context,
        builder: (pickerContext) {
          return SafeArea(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Padding(
                  padding: EdgeInsets.all(16),
                  child: Text(
                    'Select Client',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),

                ...snapshot.docs.map((doc) {
                  final data = doc.data();

                  return ListTile(
                    title: Text(data['name'] ?? 'Unnamed Client'),
                    onTap: () {
                      modalSetState(() {
                        selectedClientId = doc.id;
                        clientController.text = data['name'] ?? '';

                        // Reset project when client changes.
                        selectedProjectId = null;
                        projectController.clear();
                      });

                      Navigator.pop(pickerContext);
                    },
                  );
                }),
              ],
            ),
          );
        },
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Error loading clients: $e')));
    }
  }

  // Show Project Picker
  Future<void> showProjectPicker(StateSetter modalSetState) async {
    if (uid == null) return;

    if (selectedClientId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a client first.')),
      );
      return;
    }

    try {
      final snapshot = await FirebaseFirestore.instance
          .collection('users')
          .doc(uid)
          .collection('projects')
          .get();

      if (!mounted) return;

      if (snapshot.docs.isEmpty) {
        showModalBottomSheet(
          context: context,
          builder: (context) => Text('No projects found for this client.'),
        );

        return;
      }

      showModalBottomSheet(
        context: context,
        builder: (pickerContext) {
          return SafeArea(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Padding(
                  padding: EdgeInsets.all(16),
                  child: Text(
                    'Select Project',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),

                ...snapshot.docs.map((doc) {
                  final data = doc.data();

                  return ListTile(
                    title: Text(data['title'] ?? 'Unnamed Project'),
                    onTap: () {
                      modalSetState(() {
                        selectedProjectId = doc.id;
                        projectController.text = data['title'] ?? '';
                      });

                      Navigator.pop(pickerContext);
                    },
                  );
                }),
              ],
            ),
          );
        },
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Error loading projects: $e')));
    }
  }

  // Issue Date Picker
  void showIssueDatePicker(StateSetter modalSetState) {
    final now = DateTime.now();

    showDatePicker(
      context: context,
      initialDate: issueDate ?? now,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    ).then((date) {
      if (date == null || !mounted) return;

      modalSetState(() {
        issueDate = date;
        issueDateController.text = formatDate(date);
      });
    });
  }

  // Save Invoice to Firebase
  Future<bool> sendFirebase() async {
    if (uid == null) {
      showModalBottomSheet(
        context: context,
        builder: (context) => Text('Please login first.'),
      );
      return false;
    }

    final amount = double.tryParse(amountController.text.trim());

    if (selectedClientId == null ||
        selectedProjectId == null ||
        amount == null ||
        amount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter all required details correctly.'),
        ),
      );
      return false;
    }

    try {
      await FirebaseFirestore.instance
          .collection('users')
          .doc(uid)
          .collection('invoices')
          .add({
            'client_id': selectedClientId,
            'client_name': clientController.text.trim(),

            'project_id': selectedProjectId,
            'project_name': projectController.text.trim(),

            'amount': amountController.text.trim(),

            'issue_date': Timestamp.fromDate(issueDate ?? DateTime.now()),

            'notes': notesController.text.trim(),

            'status': 'pending',

            'created_at': FieldValue.serverTimestamp(),
          });

      return true;
    } catch (e) {
      if (!mounted) return false;

      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Failed to save invoice: $e')));

      return false;
    }
  }

  // Clear Controllers
  void clear() {
    clientController.clear();
    projectController.clear();
    amountController.clear();
    issueDateController.clear();
    notesController.clear();

    selectedClientId = null;
    selectedProjectId = null;
    issueDate = null;
  }

  @override
  void dispose() {
    clientController.dispose();
    projectController.dispose();
    amountController.dispose();
    issueDateController.dispose();
    notesController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppbarCommon(
        txt: 'Invoice',
        ontap: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            builder: (sheetContext) {
              return StatefulBuilder(
                builder: (context, modalSetState) {
                  return SafeArea(
                    child: SingleChildScrollView(
                      padding: EdgeInsets.only(
                        bottom: MediaQuery.of(context).viewInsets.bottom,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Text(
                              'Create Invoice',
                              style: TextStyle(
                                fontSize: 25,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 20),

                            // Select Client
                            ClientTextfield(
                              txt: 'Select Client',
                              ic: 2,
                              cont: clientController,
                              sufico: IconButton(
                                onPressed: () {
                                  showClientPicker(modalSetState);
                                },
                                icon: const Icon(
                                  Icons.arrow_drop_down_circle_outlined,
                                ),
                              ),
                            ),

                            // Select Project
                            ClientTextfield(
                              txt: 'Select Project',
                              ic: 1,
                              cont: projectController,
                              sufico: IconButton(
                                onPressed: () {
                                  showProjectPicker(modalSetState);
                                },
                                icon: const Icon(
                                  Icons.arrow_drop_down_circle_outlined,
                                ),
                              ),
                            ),

                            // Amount
                            ClientTextfield(
                              txt: 'Amount',
                              ic: 2,
                              cont: amountController,
                            ),

                            // Issue Date
                            ClientTextfield(
                              txt: 'Issue Date',
                              ic: 2,
                              cont: issueDateController,
                              sufico: IconButton(
                                onPressed: () {
                                  showIssueDatePicker(modalSetState);
                                },
                                icon: const Icon(Icons.calendar_month),
                              ),
                            ),

                            // Notes
                            ClientTextfield(
                              txt: 'Notes (Optional)',
                              ic: 4,
                              cont: notesController,
                            ),

                            const SizedBox(height: 15),

                            // Save Invoice
                            Btn(
                              txt: isSaving ? 'Saving...' : 'Save Invoice',
                              onPress: () async {
                                if (isSaving) return;

                                modalSetState(() {
                                  isSaving = true;
                                });

                                final success = await sendFirebase();

                                if (!mounted) return;

                                if (success) {
                                  clear();

                                  Navigator.pop(sheetContext);

                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                        'Invoice saved successfully!',
                                      ),
                                    ),
                                  );
                                } else {
                                  modalSetState(() {
                                    isSaving = false;
                                  });
                                }
                              },
                            ),

                            TextButton(
                              onPressed: isSaving
                                  ? null
                                  : () {
                                      Navigator.pop(sheetContext);
                                    },
                              child: const Text(
                                'Cancel',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 17,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              );
            },
          );
        },
      ),

      body: StreamBuilder(
        stream: FirebaseFirestore.instance
            .collection('users')
            .doc(FirebaseAuth.instance.currentUser!.uid)
            .collection('invoices')
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Loading();
          }
          print(snapshot);
          final invoice = snapshot.data!.docs;
          if (invoice.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.receipt_long_rounded,
                    size: 65,
                    color: Colors.grey,
                  ),
                  SizedBox(height: 12),
                  Text(
                    "No Projects Yet",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 5),
                  Text(
                    "Add your first project to get started.",
                    style: TextStyle(color: Colors.grey, fontSize: 14),
                  ),
                ],
              ),
            );
          }
          return ListView.builder(
            itemCount: invoice.length,

            itemBuilder: (BuildContext context, int index) {
              final client = invoice[index].data();
              final data = snapshot.data!.docs;

              final date = (data[index]['issue_date'] as Timestamp).toDate();

              return InkWell(
                onLongPress: () {},
                child: Slidable(
                  // Specify a key if the Slidable is dismissible.
                  key: const ValueKey(0),

                  // The start action pane is the one at the left or the top side.

                  // The end action pane is the one at the right or the bottom side.
                  endActionPane: ActionPane(
                    motion: ScrollMotion(),
                    children: [
                      SlidableAction(
                        onPressed: (BuildContext context) async {
                          final snapshot = await FirebaseFirestore.instance
                              .collection('users')
                              .doc(uid)
                              .collection('invoice')
                              .get();
                        },
                        backgroundColor: const Color(0xFFFE4A49),
                        foregroundColor: Colors.white,
                        icon: Icons.delete,
                        label: 'Delete',
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ],
                  ),

                  // The child of the Slidable is what the user sees when the
                  // component is not dragged.
                  child: InvoiceCard(
                    amount: client['amount'] ?? 10,
                    txt: client['project_name'],
                    status: client['status'],
                    clientname: client['client_name'],
                    screen: false,
                    date: date,
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
