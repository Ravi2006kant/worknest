import 'package:flutter/material.dart';

class InvoiceCard extends StatelessWidget {
  const InvoiceCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.symmetric(horizontal: 0,),
      child: Card(

        elevation: 2,
        child: Container(
          padding: EdgeInsetsGeometry.symmetric(horizontal: 15,vertical: 5),
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  Text("#INV-001"),
                  Container(
                    padding: EdgeInsetsGeometry.symmetric(
                      horizontal: 10,
                      vertical: 1,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.green.withAlpha(130),

                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: Text(
                      "Paid",
                      style: TextStyle(
                        color: Colors.green.shade600,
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
