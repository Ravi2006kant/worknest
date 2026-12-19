import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class InvoiceCard extends StatelessWidget {
  const InvoiceCard({
    super.key,
    required this.txt,
    required this.status,
    required this.screen,
    this.clientname,
    this.amount,
    this.date,
  });
  final String txt;
  final amount;
  final String status;
  final String? clientname;
  final DateTime? date;
  final bool screen;
  final ruppe = "₹";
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
      padding: EdgeInsetsGeometry.symmetric(horizontal: 0),
      child: Card(
        elevation: 1,
        child: Container(
          padding: EdgeInsetsGeometry.symmetric(horizontal: 15, vertical: 5),
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  Text(txt, style: TextStyle(fontWeight: .bold, fontSize: 16)),
                  Container(
                    height: 30,
                    padding: EdgeInsetsGeometry.symmetric(
                      horizontal: 10,
                      vertical: 1,
                    ),
                    decoration: BoxDecoration(
                      color: getStatusColor(status).withAlpha(130),

                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: Center(
                      child: Text(
                        status,
                        style: TextStyle(
                          color: getStatusColor(status),
                          fontWeight: .bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 2),
              Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  Text(clientname ?? ""),
                  Text(
                    screen ? "" : "$ruppe$amount",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 5,),

              Text(
                date == null
                    ? "No date"
                    : DateFormat('dd MMM yyyy').format(date!),
                style: TextStyle(color: Colors.grey.shade700),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
