import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:worknest/component/client_listile.dart';
import 'package:worknest/component/invoice_card.dart';

import '../../component/appbar_common.dart';
import '../../component/btn.dart';
import '../../component/client_textfield.dart';
import '../../component/loading.dart';
import '../../model/import.dart';
import '../../providers/projectcount.dart';

class ProjectScreen extends StatefulWidget {
  const ProjectScreen({super.key});

  @override
  State<ProjectScreen> createState() => _ProjectScreenState();
}

enum ProjectStatus { notStarted, inProgress, onHold, completed, cancelled }

class _ProjectScreenState extends State<ProjectScreen> {
  Future<void> showClientPicker(StateSetter modalSetState) async {
    final uid = FirebaseAuth.instance.currentUser!.uid;

    final snapshot = await FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .collection('clients')
        .get();

    if (!mounted) return;

    if (snapshot.docs.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No clients found. Add a client first.')),
      );
      return;
    }

    showModalBottomSheet(
      context: context,
      builder: (context) {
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
                final client = doc.data();

                return ListTile(
                  title: Text(client['name'] ?? 'Unnamed Client'),
                  onTap: () {
                    modalSetState(() {
                      client_name.text = client['name'] ?? '';
                    });

                    Navigator.pop(context);
                  },
                );
              }),
            ],
          ),
        );
      },
    );
  }

  Future<void> deleteProject(String projectId) async {
    final uid = FirebaseAuth.instance.currentUser!.uid;

    try {
      await FirebaseFirestore.instance
          .collection('users')
          .doc(uid)
          .collection('projects')
          .doc(projectId)
          .delete();

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Project deleted successfully'),
          duration: Duration(milliseconds: 2000),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Failed to delete project: $e')));
    }
  }

  ProjectStatus selectedStatus = ProjectStatus.notStarted;

  // Controllers
  final title = TextEditingController();
  final client_name = TextEditingController();
  final startDateController = TextEditingController();
  final endDateController = TextEditingController();
  final statusController = TextEditingController(text: 'Not Started');

  DateTime? startDate;
  DateTime? endDate;

  double progress = 0;

  // Convert enum into readable labels
  String getStatusLabel(ProjectStatus status) {
    switch (status) {
      case ProjectStatus.notStarted:
        return 'Not Started';
      case ProjectStatus.inProgress:
        return 'In Progress';
      case ProjectStatus.onHold:
        return 'On Hold';
      case ProjectStatus.completed:
        return 'Completed';
      case ProjectStatus.cancelled:
        return 'Cancelled';
    }
  }

  // Date formatting
  String formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  // Status Picker
  void showStatusPicker(StateSetter modalSetState) {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  'Select Project Status',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),

              ...ProjectStatus.values.map((status) {
                return ListTile(
                  title: Text(getStatusLabel(status)),
                  trailing: selectedStatus == status
                      ? const Icon(Icons.check, color: Colors.blue)
                      : null,
                  onTap: () {
                    modalSetState(() {
                      selectedStatus = status;
                      statusController.text = getStatusLabel(status);
                    });

                    Navigator.pop(context);
                  },
                );
              }),
            ],
          ),
        );
      },
    );
  }

  // Date Picker
  void showBottomDatePicker(StateSetter modalSetState, bool isStartDate) {
    DateTime tempDate = isStartDate
        ? (startDate ?? DateTime.now())
        : (endDate ?? DateTime.now());

    showModalBottomSheet(
      context: context,
      builder: (context) {
        return SizedBox(
          height: 300,
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: const Text('Cancel'),
                  ),

                  TextButton(
                    onPressed: () {
                      modalSetState(() {
                        if (isStartDate) {
                          startDate = tempDate;
                          startDateController.text = formatDate(tempDate);
                        } else {
                          endDate = tempDate;
                          endDateController.text = formatDate(tempDate);
                        }
                      });

                      Navigator.pop(context);
                    },
                    child: const Text('Done'),
                  ),
                ],
              ),

              Expanded(
                child: CupertinoDatePicker(
                  mode: CupertinoDatePickerMode.date,
                  initialDateTime: tempDate,
                  onDateTimeChanged: (date) {
                    tempDate = date;
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  String _getMonth(int month) {
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];

    return months[month - 1];
  }

  Future<void> sendFirebase() async {
    final user = FirebaseAuth.instance.currentUser!.uid;

    await FirebaseFirestore.instance
        .collection('users')
        .doc(user)
        .collection('projects')
        .add({
          "title": title.text.trim(),
          "client_name": client_name.text.trim(),
          "start_date": startDate ?? DateTime.now(),
          "end_date": endDate,
          "status": selectedStatus.name,
        });
  }

  @override
  void dispose() {
    title.dispose();
    client_name.dispose();
    startDateController.dispose();
    endDateController.dispose();
    statusController.dispose();

    super.dispose();
  }

  clear() {
    title.clear();
    client_name.clear();
    startDateController.clear();
    endDateController.clear();
    statusController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppbarCommon(
        txt: "Projects",
        ontap: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            builder: (builder) {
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
                              "Create Project",
                              style: TextStyle(
                                fontSize: 25,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 20),
                            ClientTextfield(
                              txt: "Project Title",
                              ic: 1,
                              cont: title,
                            ),

                            ClientTextfield(
                              txt: "Select Client",
                              ic: 2,
                              cont: client_name,
                              sufico: IconButton(
                                onPressed: () {
                                  showClientPicker(modalSetState);
                                },

                                icon: const Icon(
                                  Icons.arrow_drop_down_circle_outlined,
                                ),
                              ),
                            ),

                            ClientTextfield(
                              txt: "Start Date",
                              ic: 2,
                              cont: startDateController,
                              sufico: IconButton(
                                onPressed: () {
                                  showBottomDatePicker(modalSetState, true);
                                },
                                icon: const Icon(Icons.calendar_month),
                              ),
                            ),

                            ClientTextfield(
                              txt: "End Date",
                              ic: 2,
                              cont: endDateController,
                              sufico: IconButton(
                                onPressed: () {
                                  showBottomDatePicker(modalSetState, false);
                                },
                                icon: const Icon(Icons.calendar_month),
                              ),
                            ),

                            ClientTextfield(
                              txt: "Status",
                              ic: 2,
                              cont: statusController,
                              sufico: IconButton(
                                onPressed: () {
                                  showStatusPicker(modalSetState);
                                },
                                icon: const Icon(
                                  Icons.arrow_drop_down_circle_outlined,
                                ),
                              ),
                            ),

                            const SizedBox(height: 15),

                            Btn(
                              txt: "Save Project",
                              onPress: () {
                                // Project saving logic will go here.
                                sendFirebase();
                                clear();
                                Navigator.pop(context);
                              },
                            ),

                            TextButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              child: const Text(
                                "Cancel",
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
            .collection('projects')
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Loading();
          }
          print(snapshot);
          final clients = snapshot.data!.docs;
          if (clients.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.folder_open_rounded, size: 65, color: Colors.grey),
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
          final projects = snapshot.data!.docs;

          final projectCount = context.read<Projectcount>();

          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!mounted) return;
            projectCount.setProject(projects.length);
          });
          return ListView.builder(
            itemCount: clients.length,
            itemBuilder: (BuildContext context, int index) {
              final doc = clients[index];
              final client = doc.data();

              final Timestamp? endTimestamp = client['end_date'];

              final date = endTimestamp?.toDate() ?? DateTime.now();

              return Slidable(
                key: ValueKey(doc.id),

                endActionPane: ActionPane(
                  motion: const ScrollMotion(),
                  children: [
                    SlidableAction(
                      onPressed: (context) async {
                        await deleteProject(doc.id);
                      },
                      backgroundColor: const Color(0xFFFE4A49),
                      foregroundColor: Colors.white,
                      icon: Icons.delete,
                      label: 'Delete',
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ],
                ),

                child: InvoiceCard(
                  txt: client['title'] ?? '',
                  status: client['status'] ?? '',
                  clientname: client['client_name'] ?? '',
                  screen: true,
                  date: date,
                ),
              );
            },
          );
        },
      ),
    );
  }
}
