import 'package:flutter/material.dart';

void main(){
  runApp(const MyApplication());
}

class MyApplication extends StatelessWidget{
  const MyApplication({super.key});

  @override
  Widget build(BuildContext context){
    return MaterialApp(
      home: HomeActivity(),
      debugShowCheckedModeBanner: false,
      title: 'Rahat Hossain',
      );
  }
}

class HomeActivity extends StatelessWidget{
  const HomeActivity({super.key});

  myCustomMessage(message, context){
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message))
    );
  }

  @override
  Widget build(BuildContext context){
    ButtonStyle buttonStyle = ElevatedButton.styleFrom(
      backgroundColor: Colors.blue,
      foregroundColor: Colors.white
    );

    customAlert(context){
      return showDialog(
        context: context,
        builder: (BuildContext context){
          return Expanded(
            child: AlertDialog(
              title: Text('Alert Title'),
              content: Text('Alert Description'),
              actions: [
                TextButton(onPressed: (){
                  myCustomMessage('Confirmed', context);
                  Navigator.of(context).pop();
                }, child: Text('Ok')),
                TextButton(onPressed: (){
                  Navigator.of(context).pop();
                }, child: Text('Cancel'))
              ],
            ),
          );
        }
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('Rahat Hossain', style: TextStyle(color: Colors.white),),
        backgroundColor: Colors.blue,
        actions: [
          IconButton(onPressed: (){
            myCustomMessage('Search', context);
          }, icon: Icon(Icons.search, color: Colors.white,))
        ],
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
              padding: EdgeInsets.all(0),
              child: UserAccountsDrawerHeader(
                accountEmail: Text('rahat1470.com@gmail.com'),
                accountName: Text('Rahat Hossain'),
                decoration: BoxDecoration(
                  color: Colors.blue
                ),
              ),
            ),
            ListTile(
              leading: Icon(Icons.home),
              title: Text('Home'),
            ),
            ListTile(
              leading: Icon(Icons.phone),
              title: Text('Contact'),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home'
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.phone),
            label: 'Contact'
          )
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue,
        onPressed: (){
          myCustomMessage('This is floating button', context);
        },
        child: Icon(Icons.add, color: Colors.white,),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(padding: EdgeInsets.all(10), child: TextField(decoration: InputDecoration(border: OutlineInputBorder(), label: Text('Enter Name'), hint: Text('Name')),),),
          Padding(padding: EdgeInsets.all(10), child: TextField(decoration: InputDecoration(border: OutlineInputBorder(), label: Text('Enter Email'), hint: Text('Email'))),)
        ],
      )
    );
  }
}