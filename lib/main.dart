import 'package:flutter/material.dart';
import 'signin_page.dart';
import 'signup_page.dart';
import 'package:provider/provider.dart';
import 'auth_provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'home_page.dart';

Future <void> main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(ChangeNotifierProvider(
    create: (context) => AuthProvider(),
    child: MyApp(),
  ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HomeScreen(), // Start with empty username
      title: "Clarity App",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.lightGreen),
        useMaterial3: true,
      ),
    );
  }
}

class HomeScreen extends StatefulWidget {


  const HomeScreen( {super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {


  @override
  void initState() {
    super.initState();

  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(color: Colors.lightGreen),
          child: Container(
            margin: EdgeInsets.only(top: 105),
            decoration: BoxDecoration(color: Colors.white38),
            child: Column(
                children: [
                  SizedBox(height: 70,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Clarity",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 85,color: Colors.white),),
                      Icon(Icons.healing_rounded,color: Colors.white,size: 85,)
                    ],
                  ),
                  SizedBox(height: 70,),
                  SizedBox(
                      width: 300,
                      height: 60,
                      child: ElevatedButton(onPressed: (){
                        Navigator.push(context, MaterialPageRoute(
                            builder: (context) => SignUp()
                        ));
                      }, child: Text("SignUP"))),
                  SizedBox(height: 20,),
                  SizedBox(
                      width: 300,
                      height: 60,
                      child: ElevatedButton(onPressed: (){
                        Navigator.push(context, MaterialPageRoute(
                            builder: (context) => SignIn()
                        ));
                      }, child: Text("SignIn")))
                ]
            ),
          ),
        ),
      ),
    );
  }
}