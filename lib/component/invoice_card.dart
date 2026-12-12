import 'package:flutter/material.dart';

class InvoiceCard extends StatelessWidget {
  const InvoiceCard({super.key,required this.txt,required this.status});
final String txt;
final String status;



  @override
  Widget build(BuildContext context) {
    Color getStatusColor(String status) {
      switch (status) {
        case "notStarted":
          return Colors.blueGrey;

        case "inProgress":
          return Colors.blue;

        case "onHold":
          return Colors.orange;

        case "completed":
          return Colors.green;

        case "cancelled":
          return Colors.red;

        default:
          return Colors.grey;
      }
    }
    return Padding(
      padding: EdgeInsetsGeometry.symmetric(horizontal: 0,),
      child: Card(

        elevation: 1,
        child: Container(
          padding: EdgeInsetsGeometry.symmetric(horizontal: 15,vertical: 5),
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  Text(txt,style: TextStyle(fontWeight: .bold,fontSize: 16),),
                  Container(
                    padding: EdgeInsetsGeometry.symmetric(
                      horizontal: 10,
                      vertical: 1,
                    ),
                    decoration: BoxDecoration(
                      color: getStatusColor(status).withAlpha(130),

                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: Text(
                     status,
                      style: TextStyle(
                        color: getStatusColor(status),
                        fontWeight: .bold,
                      ),
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  Text("Acme Corp."),
                  Text("₹8000", style: TextStyle(fontWeight: .bold)),
                ],
              ),

              Text("Nov 15 ,2026", style: TextStyle(color: Colors.grey.shade700)),

            ],
          ),
        ),
      ),
    );
  }
}
