import 'package:flutter/material.dart';
import 'package:meridadash/screens/Das.dart';
import 'package:meridadash/screens/chat.dart';
import 'package:meridadash/screens/dash_board.dart';
import 'package:meridadash/screens/tasks.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  static const String destinationDashboard = 'Dashboard';
  static const String destinationDAS = 'DaS';
  static const String destinationChat = 'Chat';
  static const String destinationTasks = 'Tasks';
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.grey,
        leading: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Image.network(
            "merida.svg",
          ),
          
        ),
        actions: [Icon(Icons.notifications,color: Colors.black,),
        CircleAvatar(backgroundImage: NetworkImage("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRdFKbi2dfIn14tcLPmbUj98Ujt--031MYzM7yRAl2H_l_5Tmq2JUGXvfOX9h-ltMg3f9g&usqp=CAU"),)],
      ),

      body: buildWidget(),
      bottomNavigationBar: NavigationBar(
        height: 54,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow ,
        selectedIndex: selectedIndex,
        onDestinationSelected: (int value) {
          setState(() {
            selectedIndex = value;
          });
        },
        indicatorColor: Colors.blue,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home),
            label: destinationDashboard,
            tooltip: destinationDashboard,
          ),
          NavigationDestination(
            icon: Icon(Icons.notifications),
            label: destinationDAS,
            tooltip: destinationDAS,
          ),
          NavigationDestination(
            icon: Icon(Icons.chat),
            label: destinationChat,
            tooltip: destinationChat,
          ),
          NavigationDestination(
            icon: Icon(Icons.chat),
            label: destinationTasks,
            tooltip: destinationTasks,
          ),
        ],
      ),
    );
  }
  
  Widget buildWidget() {
    /*
    If index = 0, then show Column Page
    If index = 1, then show Row Page
    If index = 2, show Scaffold->Text('Page not yet designed')
    */
    
    switch (selectedIndex) {
      case 0:
        return const DashBoard();    
      case 1: 
        return const DAS();
        case 2: 
        return const Chat();
      case 3: 
        return const Tasks();
      default: 
        return const SizedBox.shrink();
    }
    
  }
}
