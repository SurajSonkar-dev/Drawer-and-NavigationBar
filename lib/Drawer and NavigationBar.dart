import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Drawer + NavigationBar Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: MainPage(),
    );
  }
}
class MainPage extends StatefulWidget {
  @override
  _MainPageState createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    Center(child: Text("Welcome to Home Page")),
    Center(child: Text("This is Service Page")),
    Center(child: Text("About Us Page")),
    Center(child: Text("Support Page")),
    Center(child: Text("Help Page")),
    Center(child: Text("Manage Page")),
    Center(child: Text("Accounts Page")),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.amber,
          title: Center(child: Text("Main Menu")),
        ),
        drawer: Drawer(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
            Container(
            height: 64,
            child: DrawerHeader(
              decoration: BoxDecoration(color: Colors.amber),
              child: Center(
                child: Text("Main Menu",
                    style: TextStyle(color: Colors.white, fontSize: 20)),
              ),
            ),
          ),

            ListTile(
              leading: Icon(Icons.home,color:Colors.orangeAccent,size: 30,),
              title: Text("Home",style: TextStyle(color: Colors.black)),
              onTap: () {
                Navigator.pop(context); // Drawer close
                _onItemTapped(0);
              },
            ),
            ListTile(
              leading: Icon(Icons.build,color:Colors.cyanAccent,),
              title: Text("Service",style: TextStyle(color: Colors.black)),
              onTap: () {
                Navigator.pop(context);
                _onItemTapped(1);
              },
            ),
            ListTile(
              leading: Icon(Icons.info,color: Colors.green),
              title: Text("About",style: TextStyle(color: Colors.black)),
              onTap: () {
                Navigator.pop(context);
                _onItemTapped(2);
              },

            ),
            ListTile(
              leading: Icon(Icons.support,color:Colors.deepOrange),
              title: Text("Support",style: TextStyle(color:Colors.black),),
              onTap: () {
                Navigator.pop(context);
                _onItemTapped(3);
              },
            ),
            ListTile(
              leading: Icon(Icons.help,color: Colors.red,),
              title: Text("Help",style: TextStyle(color:Colors.black),),
              onTap: () {
                Navigator.pop(context);
                _onItemTapped(4);
              },

            ),
              ListTile(
                leading: Icon(Icons.settings,color: Colors.black,),
                title: Text("Manage",style: TextStyle(color:Colors.black),),
                onTap: () {
                  Navigator.pop(context);
                  _onItemTapped(5);
                },
              ),
              ListTile(
                leading: Icon(Icons.account_box,color: Colors.blue,),
                title: Text("Account",style: TextStyle(color:Colors.black),),
                onTap: () {
                  Navigator.pop(context);
                  _onItemTapped(6);
                },
              ),
            ],
          ),
        ),
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.blue,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home",backgroundColor:Colors.amber),
          BottomNavigationBarItem(icon: Icon(Icons.build), label: "Service",backgroundColor:Colors.amber),
          BottomNavigationBarItem(icon: Icon(Icons.info), label: "About",backgroundColor:Colors.amber),
          BottomNavigationBarItem(icon: Icon(Icons.support), label: "Support",backgroundColor:Colors.amber),
          BottomNavigationBarItem(icon: Icon(Icons.help), label: "Help",backgroundColor:Colors.amber),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: "Manage",backgroundColor:Colors.amber),
          BottomNavigationBarItem(icon: Icon(Icons.account_box), label: "Account",backgroundColor:Colors.amber),
        ],
      ),
    );
  }
}




