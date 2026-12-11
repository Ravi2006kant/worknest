import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:worknest/providers/clientcount.dart';
import '../../component/dashboard_card.dart';
import '../../component/quickaction_card.dart';
import '../add_document.dart';

class Dashboard extends StatefulWidget {
  Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  List<IconData> ico = [
    Icons.people_rounded,
    Icons.folder_rounded,
    Icons.receipt_long_rounded,
    Icons.insert_link_rounded,
  ];

  List<String> name = ["Add", "New", "Create", "Add"];

  List<String> down = ["Client", "Project", "Invoice", "Document"];

int valu = 0 ;
String? display;

void loadnmae()async{
 display = await FirebaseAuth.instance.currentUser?.displayName;
}
  @override
  Widget build(BuildContext context) {
    @override
    void initState() {
      super.initState();
loadnmae();
      context.read<Clientcount>().getClientCount();
    }

    return Scaffold(
      appBar: AppBar(
        title: Text("Work Nest",style: TextStyle(fontWeight: .bold),),
        actions: [Icon(Icons.notifications), CircleAvatar()],
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            Text(display ?? "johny"),
            Text("Lets get started"),
            Container(
              margin: EdgeInsetsGeometry.symmetric(horizontal: 6, vertical: 5),
              height: 125,
              width: .infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25),
                color: Colors.blue,
                // color: Theme.of(context).colorScheme.primary,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: DashboardCard(title: 'Projects', value: '3'),
                  ),
                  const SizedBox(width: 10),
                  Expanded(child: DashboardCard(title: 'Clients',value: context.watch<Clientcount>().totalClient.toString(),)),

                  const SizedBox(width: 10),
                  Expanded(
                    child: DashboardCard(
                      title: 'Paid',
                      value:
                          "₹"
                          "12",
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  Text(
                    "Quick Action",
                    style: TextStyle(fontSize: 17, fontWeight: .bold),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      "See all →",
                      style: TextStyle(fontWeight: .bold, color: Colors.blue),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 100,
              child: GridView.builder(
                itemCount: 4,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisSpacing: 2,
                  crossAxisCount: 4,
                ),
                itemBuilder: (context, index) {
                  return InkWell(
                    onTap: (){
                      switch (index) {

                        case 0 : print(0);
                        case 1: print(1);
                        case 2 : ;
                        case 3:
                          showModalBottomSheet(context: context, builder: (context){
                            return AddDocument();
                          });
                         // Navigator.push(context, MaterialPageRoute(builder: (context)=>AddDocument()));
                          // AddDocument() ;


                        default: ;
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
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  Text(
                    "Upcoming Tasks",
                    style: TextStyle(fontSize: 17, fontWeight: .bold),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      "See all →",
                      style: TextStyle(fontWeight: .bold, color: Colors.blue),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: 4,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: CircleAvatar(),
                    title: Text("Finish website design for the company "),
                    subtitle: Text("Today @ %pm"),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
