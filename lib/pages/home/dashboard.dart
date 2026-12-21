
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:worknest/component/addclient.dart';
import 'package:worknest/model/import.dart';
import 'package:worknest/providers/clientcount.dart';
import 'package:worknest/providers/invoicecount.dart';
import 'package:worknest/providers/projectcount.dart';

import '../../component/dashboard_card.dart';
import '../../component/quickaction_card.dart';
import '../add_document.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  final List<IconData> ico = [
    Icons.people_rounded,
    Icons.folder_rounded,
    Icons.receipt_long_rounded,
    Icons.insert_link_rounded,
  ];

  final List<String> name = ["Add", "New", "Create", "Add"];

  final List<String> down = [
    "Client",
    "Project",
    "Invoice",
    "Document",
  ];

  final nam = TextEditingController();
  final email = TextEditingController();
  final phone = TextEditingController();
  final notes = TextEditingController();

  @override
  void initState() {
    super.initState();

    context.read<Invoicecount>().getInvoiceCount();
    context.read<Projectcount>().getProjectCount();
    context.read<Clientcount>().getClientCount();
  }

  @override
  void dispose() {
    nam.dispose();
    email.dispose();
    phone.dispose();
    notes.dispose();
    super.dispose();
  }

  void addClientSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return Addclient(
          name: nam,
          email: email,
          notes: notes,
          phone: phone,
        );
      },
    );
  }

  void openDocumentSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return AddDocument();
      },
    );
  }

  String formatDate(DateTime date) {
    return "${date.day}/${date.month}/${date.year}";
  }

  Widget upcomingTasks() {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      return const Center(
        child: Text("Please login to view projects."),
      );
    }

    return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
      stream: FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .collection('projects')
          .snapshots(),

      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        if (snapshot.hasError) {
          return const Center(
            child: Text("Unable to load upcoming projects."),
          );
        }

        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return const Center(
            child: Text("No upcoming projects yet."),
          );
        }

        final now = DateTime.now();
        final today = DateTime(now.year, now.month, now.day);

        final projects = snapshot.data!.docs.where((doc) {
          final data = doc.data();

          final status = data['status'] ?? '';

          // Don't show completed or cancelled projects.
          if (status == 'completed' || status == 'cancelled') {
            return false;
          }

          return data['end_date'] != null;
        }).toList();

        // Sort projects by nearest deadline.
        projects.sort((a, b) {
          final dateA = a.data()['end_date'];
          final dateB = b.data()['end_date'];

          final deadlineA = dateA is Timestamp
              ? dateA.toDate()
              : dateA as DateTime;

          final deadlineB = dateB is Timestamp
              ? dateB.toDate()
              : dateB as DateTime;

          return deadlineA.compareTo(deadlineB);
        });

        if (projects.isEmpty) {
          return const Center(
            child: Text("No upcoming deadlines."),
          );
        }

        return ListView.separated(
          itemCount: projects.length,

          separatorBuilder: (context, index) {
            return const SizedBox(height: 5);
          },

          itemBuilder: (context, index) {
            final project = projects[index].data();

            final rawDate = project['end_date'];

            final DateTime deadline = rawDate is Timestamp
                ? rawDate.toDate()
                : rawDate as DateTime;

            final deadlineDay = DateTime(
              deadline.year,
              deadline.month,
              deadline.day,
            );

            final daysRemaining =
                deadlineDay.difference(today).inDays;

            String deadlineText;
            Color deadlineColor;

            if (daysRemaining < 0) {
              deadlineText =
              "Overdue by ${daysRemaining.abs()} days";
              deadlineColor = Colors.red;
            } else if (daysRemaining == 0) {
              deadlineText = "Due today";
              deadlineColor = Colors.orange;
            } else if (daysRemaining == 1) {
              deadlineText = "Due tomorrow";
              deadlineColor = Colors.orange;
            } else {
              deadlineText = "$daysRemaining days remaining";
              deadlineColor = Colors.green;
            }

            return Card(
              elevation: 1,

              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),

              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 5,
                ),

                leading: CircleAvatar(
                  backgroundColor: const Color(0xFFEFF6FF),
                  child: const Icon(
                    Icons.folder_rounded,
                    color: Color(0xFF2563EB),
                  ),
                ),

                title: Text(
                  project['title'] ?? 'Untitled Project',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),

                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 4),

                    Text(
                      "Client: ${project['client_name'] ?? 'Unknown'}",
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),

                    const SizedBox(height: 3),

                    Text(
                      "Deadline: ${formatDate(deadline)}",
                      style: const TextStyle(fontSize: 12),
                    ),

                    const SizedBox(height: 3),

                    Text(
                      deadlineText,
                      style: TextStyle(
                        color: deadlineColor,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),

                trailing: const Icon(
                  Icons.calendar_month_rounded,
                  color: Colors.grey,
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Work Nest",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: Icon(Icons.notifications),
          ),
          Padding(
            padding: EdgeInsets.only(right: 10),
            child: CircleAvatar(
              child: Icon(Icons.person),
            ),
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(10),

        child: Column(
          children: [
            // Dashboard counts
            Container(
              margin: const EdgeInsets.symmetric(
                horizontal: 6,
                vertical: 5,
              ),
              height: 125,
              width: double.infinity,

              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25),
                color: Colors.blue,
              ),

              child: Row(
                children: [
                  Expanded(
                    child: DashboardCard(
                      title: 'Projects',
                      value: context
                          .watch<Projectcount>()
                          .project_count
                          .toString(),
                    ),
                  ),

                  const SizedBox(width: 10),

                  Expanded(
                    child: DashboardCard(
                      title: 'Clients',
                      value: context
                          .watch<Clientcount>()
                          .totalClient
                          .toString(),
                    ),
                  ),

                  const SizedBox(width: 10),

                  Expanded(
                    child: DashboardCard(
                      title: 'Invoices',
                      value: context
                          .watch<Invoicecount>()
                          .invoice_count
                          .toString(),
                    ),
                  ),
                ],
              ),
            ),

            // Quick Actions heading
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),

              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Quick Action",
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  TextButton(
                    onPressed: () {},
                    child: const Text(
                      "See all →",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Quick Actions
            SizedBox(
              height: 100,

              child: GridView.builder(
                itemCount: 4,

                gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  crossAxisSpacing: 2,
                ),

                itemBuilder: (context, index) {
                  return InkWell(
                    onTap: () {
                      switch (index) {
                        case 0:
                          addClientSheet();
                          break;

                        case 1:
                        // Add your New Project screen/sheet here.
                          break;

                        case 2:
                        // Add your Create Invoice screen/sheet here.
                          break;

                        case 3:
                          openDocumentSheet();
                          break;
                      }
                    },

                    child: QuickactionCard(
                      downs: down[index],
                      title: name[index],
                      icon: ico[index],
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 10),

            // Upcoming Tasks heading
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),

              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Upcoming Tasks",
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  TextButton(
                    onPressed: () {},
                    child: const Text(
                      "See all →",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Upcoming Projects
            Expanded(
              child: upcomingTasks(),
            ),
          ],
        ),
      ),
    );
  }
}
