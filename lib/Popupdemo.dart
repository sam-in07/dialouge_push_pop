import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';


class PopupsDemo extends StatelessWidget{


  void ShowSnackBar(context){
    ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Here is my snack bar text"),
          duration: Duration(seconds: 10),
          action: SnackBarAction(
              label: "Close",
              onPressed: ()=>ScaffoldMessenger.of(context).hideCurrentSnackBar()
          ),

        )
    );
  }



  void ShowAlertDialog(context){
    showDialog(
        context: context,
        builder: (context){
          return  AlertDialog(
            title: Text("Alert"),
            content: Text("Do you want to delete"),
            actions: [
              TextButton(
                  onPressed: ()=> Navigator.pop(context),
                  child: Text("Cancel")
              ),
              TextButton(
                  onPressed: ()=> Navigator.pop(context),
                  child: Text("OK")
              ),
            ],
          );
        }
    );
  }



  void ShowSimpleDialog(context){
    showDialog(
        context: context,
        builder: (context){
          return SimpleDialog(
            title: Text("This is simple dialog"),
            children: [
              SimpleDialogOption(
                onPressed: (){
                  return Navigator.pop(context,"Option A");
                },
                child: Text("Option A"),
              ),
              SimpleDialogOption(
                onPressed: ()=>Navigator.pop(context,"Option B"),
                child: Text("Option B"),
              ),
              SimpleDialogOption(
                onPressed: ()=>Navigator.pop(context,"Option C"),
                child: Text("Option C"),
              ),
            ],
          );
        }

    );
  }


  void ShowBottomSheet(context){
    showModalBottomSheet(
        context: context,
        builder: (context){
          return Container(
            padding: EdgeInsets.all(16),
            height: 500,
          );
        }

    );
  }




  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: Text("Flutter Popup Demo"),),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            ElevatedButton(
                onPressed: ()=>ShowAlertDialog(context),
                child: Text("Show Alert Dialog")
            ),

            SizedBox(height: 20),

            ElevatedButton(
                onPressed: ()=>ShowSimpleDialog(context),
                child: Text("Show Simple Dialog")
            ),

            SizedBox(height: 20),

            ElevatedButton(
                onPressed: ()=>ShowSnackBar(context),
                child: Text("Show Snackbar")
            ),


            SizedBox(height: 20),

            ElevatedButton(
                onPressed: ()=>ShowBottomSheet(context),
                child: Text("Show Bottom Sheet")
            ),







          ],
        ),
      ),
    );

  }




}