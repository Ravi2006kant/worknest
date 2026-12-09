import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
class AddDocument extends StatelessWidget {
  const AddDocument({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: .start,
      crossAxisAlignment: .center,
      children: [
        SizedBox(height: 20,),
        Text(
          "Add Document",
          style: TextStyle(fontSize: 20, fontWeight: .bold),
        ),
        Text(
          "Upload files or choose from gallery",
          style: TextStyle(color: Colors.grey.shade700),
        ),
        SizedBox(height: 20),
        InkWell(
          onTap: (){
            print("buton");
pickDocument();
          },
          child: Container(
            width: double.infinity,
            height: 200,
            margin: EdgeInsetsGeometry.symmetric(
              horizontal: 20,
              vertical: 10,
            ),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              border: Border.all(color: Colors.black),
              borderRadius: BorderRadius.circular(25),
            ),
            child: Column(
              mainAxisAlignment: .center,
              children: [
                Icon(
                  Icons.cloud_upload_outlined,
                  size: 70,
                  color: Colors.blue,
                ),
                Text(
                  "Tap to upload",
                  style: TextStyle(fontWeight: .bold),
                ),
                Text.rich(
                  TextSpan(
                    text: "or ",
                    style: TextStyle(fontWeight: .bold),
                    children: [
                      TextSpan(
                        text: "choose file",
                        style: TextStyle(
                          fontWeight: .bold,
                          color: Colors.blue,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        Text("Support: PDF,DOC,DOCX,JPG,PNG",style: TextStyle(color: Colors.grey),),
        SizedBox(height: 20),
        ElevatedButton(
          style: ButtonStyle(
            backgroundColor: WidgetStatePropertyAll(Colors.blue),
          ),
          onPressed: () {},
          child: Text(
            "Upload Document",
            style: TextStyle(color: Colors.white, fontWeight: .bold),
          ),
        ),
      ],
    );
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              mainAxisAlignment: .start,
              crossAxisAlignment: .center,
              children: [
                Text(
                  "Add Document",
                  style: TextStyle(fontSize: 20, fontWeight: .bold),
                ),
                Text(
                  "Upload files or choose from gallery",
                  style: TextStyle(color: Colors.grey),
                ),
                SizedBox(height: 20),
                Container(
                  width: double.infinity,
                  height: 200,
                  margin: EdgeInsetsGeometry.symmetric(
                    horizontal: 20,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    border: Border.all(color: Colors.black),
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: Column(
                    mainAxisAlignment: .center,
                    children: [
                      Icon(
                        Icons.cloud_upload_outlined,
                        size: 70,
                        color: Colors.blue,
                      ),
                      Text(
                        "Tap to upload",
                        style: TextStyle(fontWeight: .bold),
                      ),
                      Text.rich(
                        TextSpan(
                          text: "or ",
                          style: TextStyle(fontWeight: .bold),
                          children: [
                            TextSpan(
                              text: "choose file",
                              style: TextStyle(
                                fontWeight: .bold,
                                color: Colors.blue,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Text("Support: PDF,DOC,DOCX,JPG,PNG"),
                SizedBox(height: 20),
                ElevatedButton(
                  style: ButtonStyle(
                    backgroundColor: WidgetStatePropertyAll(Colors.blue),
                  ),
                  onPressed: () {},
                  child: Text(
                    "Upload Document",
                    style: TextStyle(color: Colors.white, fontWeight: .bold),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
  Future<void> pickDocument() async {
    final files = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'doc', 'docx'],
    );

    if (files == null || files.isEmpty) return;

    final file = files.first;

    print(file.name);

    print(file.path);
  }
}

