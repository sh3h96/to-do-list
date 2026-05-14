import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'models/task_data.dart';
import 'widgets/about_us_screen.dart';
import 'widgets/tasks_list.dart';
import 'screens/add_tasks_screen.dart';

class TaskScreen extends StatefulWidget {
  const TaskScreen({super.key});

  @override
  _TaskScreenState createState() => _TaskScreenState();
}

class _TaskScreenState extends State<TaskScreen> {
  ThemeMode _themeMode = ThemeMode.system;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('TaskMaster',
          style: TextStyle(
          color: Colors.white,
          fontSize: 30,
          fontWeight: FontWeight.bold,
        ),
        ),
        iconTheme: const IconThemeData(color: Colors.white,size: 40),
        backgroundColor: const Color.fromARGB(255, 75, 83, 73),
      ),
      drawer: Drawer(
        backgroundColor: const Color.fromARGB(230, 211, 209, 209),
        child: ListView(

          padding: EdgeInsets.zero,

          children: <Widget>[
            const DrawerHeader(
              decoration: BoxDecoration(
                color:Color.fromARGB(168, 177, 174, 174),
              ),

             child: ListTile(
               leading: Icon(Icons.settings,size: 50,),
               title: Text(
                 'Settings',
                 style: TextStyle(
                   color: Colors.white,
                   fontSize: 30,
                   fontWeight: FontWeight.bold,
                 ),
               ),
               subtitle: Text('AL Daniq team',
                 style: TextStyle(
                   color: Colors.white,
                   fontSize: 16,
                 ),),
             ),


            ),
            ListTile(
              leading: const Icon(Icons.brightness_6,size: 30,),
              title: const Text('Dark Mode ',style: TextStyle(fontSize: 18,fontWeight: FontWeight.w400),),
              onTap: () {
                setState(() {
                  _themeMode = ThemeMode.dark;
                });
              },
            ),
            ListTile(
              leading: const Icon(Icons.brightness_7,size: 30,),
              title: const Text('Light Mode ' ,style: TextStyle(fontSize: 18,fontWeight: FontWeight.w400),),
              onTap: () {
                setState(() {
                  _themeMode = ThemeMode.light;
                });
              },
            ),
            ListTile(
              leading: const Icon(Icons.brightness_auto,size: 30,),
              title: const Text('System Default ',style: TextStyle(fontSize: 18,fontWeight: FontWeight.w400),),
              onTap: () {
                setState(() {
                  _themeMode = ThemeMode.system;
                });
              },
            ),
            ListTile(
              leading: const Icon(Icons.info,size: 30,),
              title: const Text('About Us',style: TextStyle(fontSize: 18,fontWeight: FontWeight.w400),),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const AboutUsScreen()),
                );
              },
            ),
          ],
        ),
      ),
      floatingActionButton: SizedBox(
        height: 135,
        width: 70,
        child: FloatingActionButton(
          onPressed: () {
            showModalBottomSheet(
              isScrollControlled: true,
              context: context,
              builder: (context) => SingleChildScrollView(
                child: Container(
                  padding: EdgeInsets.only(
                      bottom: MediaQuery.of(context).viewInsets.bottom),
                  child: AddTasksScreen((newTaskTitle) {}),
                ),
              ),
            );
          },
          shape: const CircleBorder(),
          backgroundColor: Colors.grey[400],
          child: const Icon(
            Icons.add,
            color: Colors.white,
            size: 30,
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      backgroundColor: const Color.fromRGBO(220, 237, 220, 100),
      body: Container(
        padding: const EdgeInsets.only(top: 60, left: 20, right: 20, bottom: 80),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(
              child: Row(
                children: [
                  Icon(
                    Icons.playlist_add_check,
                    size: 50,
                    color: Colors.white,
                  ),

                  SizedBox(
                    width: 5,
                  ),
                  Text(
                    'Get Things Done with Ease and Efficiency',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            Text(
              '${Provider.of<TaskData>(context).tasks.length} tasks',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            Expanded(
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.all(Radius.circular(20)),
                ),
                child: const TasksList(),
              ),
            )
          ],
        ),
      ),
    );
  }
}
