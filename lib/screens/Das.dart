import 'package:flutter/material.dart';

class DAS extends StatefulWidget {
  const DAS({super.key});

  @override
  State<DAS> createState() => _DASState();
}

class _DASState extends State<DAS> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Top card with add icon
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Card(
              child: SizedBox(
                height: 55,
                width: 200,
                child: Row(
                  children: [
                    Container(
                      height: 40,
                      width: 40,
                      margin: EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.deepPurple,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(Icons.add, color: Colors.white),
                    ),
                    Text("time"),
                  ],
                ),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Container(
              height: 150,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.deepPurple,
                borderRadius: BorderRadius.circular(10),
              ),
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text("Name:", style: TextStyle(fontSize: 18, color: Colors.white)),
                  SizedBox(height: 10),
                  Text("Role:", style: TextStyle(fontSize: 18, color: Colors.white)),
                  SizedBox(height: 10),
                  Text("Reporting Time:", style: TextStyle(fontSize: 18, color: Colors.white)),
                ],
              ),
            ),
          ),

          
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
            child: Row(
              children: [
                Expanded(
                  child: TabBar(
                    controller: _tabController,
                    labelColor: Colors.white,
                    unselectedLabelColor: Colors.black,
                    indicator: BoxDecoration(
                      color: Colors.deepPurple,
                      borderRadius: BorderRadius.circular(50), // More curved
                    ),
                    indicatorPadding: EdgeInsets.symmetric(horizontal: 4, vertical: 6),
                    tabs: const [
                      Tab(
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                          child: Text(
                            'Task List',
                            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                      Tab(
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                          child: Text(
                            'Pending List',
                            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // TabBarView
          Expanded(
            child: TabBarView(
              children: const [
                Center(child: Text("Task List content")),
                Center(child: Text("Pending List content")),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
