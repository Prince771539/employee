import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class homeScreen extends StatefulWidget {
  const homeScreen({super.key});

  @override
  State<homeScreen> createState() => _homeScreenState();
}

class _homeScreenState extends State<homeScreen> {
  TextEditingController _nameController=new TextEditingController();
  TextEditingController _professionController=new TextEditingController();

  CollectionReference _user = FirebaseFirestore.instance.collection("users");

  void _addEmployee(){
    _user.add({
      "name":_nameController.text,
      "profession":_professionController.text,
    });
    _nameController.clear();
    _professionController.clear();
  }
  void _editEmployee(String id){
    _nameController.text='name';
    _professionController.text='profession';

    showDialog(context: context, builder: (context){
      return AlertDialog(
        title: Text("Edit Employee"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _nameController,
              decoration: InputDecoration(
                hintText: "Name",
              ),
            ),
            SizedBox(height: 10,),
            TextField(
              controller: _professionController,
              decoration: InputDecoration(
                hintText: "Profession",
                ),
            ),
          ],
        )

      );
    });

  //   _user.doc(id).update({
  //     "name": _nameController,
  //     "profession": _professionController,
  //   });
  //   _nameController.clear();
  //   _professionController.clear();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('firebase'),
      ),
      body: Column(
        children: [
          SizedBox(height: 10,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: TextField(
              controller: _nameController,
              decoration: InputDecoration(
                hintText: "Name",
              ),
            ),
          ),
          SizedBox(height: 10,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: TextField(
              controller: _professionController,
              decoration: InputDecoration(
                hintText: "Profession",
                ),
            ),
          ),
          SizedBox(height: 10,),
          ElevatedButton(
            onPressed: _addEmployee,
            child: Text("Add Employee"),
          ),
          SizedBox(height: 10,),
          Expanded(
            child:StreamBuilder(stream: _user.snapshots(), builder: (context,snapshot){
              if(!snapshot.hasData) {
                return Center(child: CircularProgressIndicator(),);
              }
              return ListView.builder(
                itemCount: snapshot.data!.docs.length,
                itemBuilder: (context,index) {
                  var document=snapshot.data!.docs[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Card(
                      child: ListTile(
                        title: Text(document["name"]),
                        subtitle: Text(document["profession"]),
                        trailing: IconButton(onPressed: (){
                          _editEmployee(document.id);
                        }, icon: Icon(Icons.edit,color: Colors.blue)),
                      ),

                    ),
                  );
                },
              );
            }
            )
          ),
        ],
      ),

    );
  }
}
