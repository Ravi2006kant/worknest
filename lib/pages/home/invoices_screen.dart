import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:provider/provider.dart';
import 'package:worknest/providers/invoicecount.dart';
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

  // Delete Invoice from Firebase
  Future<void> deleteInvoice(String invoiceId) async {
    if (uid == null) return;

    try {
      await FirebaseFirestore.instance
          .collection('users')
          .doc(uid)
          .collection('invoices')
          .doc(invoiceId)
          .delete();

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Invoice deleted successfully')),
      );
    } catch (e) {
      if (!mounted) return;
      showdia('Failed to delete invoice: $e', context);
    }
  }

  // Invoice Status Colors
  Color getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'pending':
        return Colors.orange;
      case 'on hold':
        return Colors.blue;
      case 'completed':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  // Update Invoice Status in Firebase
  Future<void> updateInvoiceStatus(
      String invoiceId,
      String status,
      ) async {
    if (uid == null) return;

    try {
      await FirebaseFirestore.instance
          .collection('users')
          .doc(uid)
          .collection('invoices')
          .doc(invoiceId)
          .update({'status': status});
    } catch (e) {
      if (!mounted) return;
      showdia('Failed to update status: $e', context);
    }
  }

  // Show Status Selection Bottom Sheet
  void showInvoiceStatusSheet(String invoiceId, String currentStatus) {
    final statuses = [
      {'name': 'Pending', 'color': Colors.orange},
      {'name': 'On Hold', 'color': Colors.blue},
      {'name': 'Completed', 'color': Colors.green},
    ];

    showModalBottomSheet(
      context: context,
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Update Invoice Status',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 15),

                ...statuses.map((item) {
                  final name = item['name'] as String;
                  final color = item['color'] as Color;

                  return ListTile(
                    leading: CircleAvatar(
                      radius: 7,
                      backgroundColor: color,
                    ),
                    title: Text(name),
                    trailing: currentStatus.toLowerCase() ==
                        name.toLowerCase()
                        ? Icon(Icons.check_circle, color: color)
                        : null,
                    onTap: () async {
                      Navigator.pop(sheetContext);
                      await updateInvoiceStatus(invoiceId, name.toLowerCase());
                    },
                  );
                }),
              ],
            ),
          ),
        );
      },
    );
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
        showdia('No clients found. Add a client first.', context);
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
      showdia('Error loading clients: $e', context);
    }
  }

  // Show Project Picker
  Future<void> showProjectPicker(StateSetter modalSetState) async {
    if (uid == null) return;

    if (selectedClientId == null) {
      showdia('Please select a client first.', context);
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
showdia('Error loading projects: $e', context);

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
      showdia('Please enter all required details correctly.', context);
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

        'amount': amount,

        // Optional issue date
        'issue_date': issueDate == null
            ? null
            : Timestamp.fromDate(issueDate!),

        // Optional notes
        'notes': notesController.text.trim().isEmpty
            ? null
            : notesController.text.trim(),

        'status': 'pending',

        'created_at': FieldValue.serverTimestamp(),
      });

      return true;

    } catch (e) {
      if (!mounted) return false;

     showdia('Failed to save invoice: $e', context);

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
                              txt: 'Save Invoice',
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
                                  color: Colors.grey,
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

          final invoiceCount = context.read<Invoicecount>();

          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!mounted) return;
            invoiceCount.setInvoice(invoice.length);
          });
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
              final doc = invoice[index];
              final client = doc.data();

              final status = client['status'] ?? 'pending';
              final statusColor = getStatusColor(status);

              // Handle nullable issue date
              final Timestamp? issueTimestamp = client['issue_date'];

              final Timestamp? createdTimestamp = client['created_at'];

              final date = issueTimestamp?.toDate() ??
                  createdTimestamp?.toDate() ??
                  DateTime.now();

              return Slidable(
                key: ValueKey(doc.id),

                endActionPane: ActionPane(
                  motion: const ScrollMotion(),
                  children: [
                    SlidableAction(
                      onPressed: (context) async {
                        await deleteInvoice(doc.id);
                      },
                      backgroundColor: const Color(0xFFFE4A49),
                      foregroundColor: Colors.white,
                      icon: Icons.delete,
                      label: 'Delete',
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ],
                ),

                child: InkWell(
                  onTap: () {
                    showInvoiceStatusSheet(doc.id, status);
                  },

                  child: Container(
                    decoration: BoxDecoration(
                      border: Border(
                        left: BorderSide(
                          color: statusColor,
                          width: 4,
                        ),
                      ),
                    ),

                    child: InvoiceCard(
                      amount: client['amount'] ?? 0,
                      txt: client['project_name'] ?? '',
                      status: status,
                      clientname: client['client_name'] ?? '',
                      screen: false,
                      date: date,
                    ),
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

Future<dynamic> showdia(String txt, BuildContext ctx) {
  return showModalBottomSheet(
    context: ctx,
    builder: (context) {
      return SizedBox(
        width: double.infinity,
        height: 100,
        child: Center(child: Text(txt)),
      );
    },
  );
}
