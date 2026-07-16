import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'splash_screen.dart';
import 'services/theme_service.dart';



void main() {

  runApp(const QuoteApp());

}




class QuoteApp extends StatefulWidget {


  const QuoteApp({super.key});



  @override
  State<QuoteApp> createState() =>
      _QuoteAppState();


}







class _QuoteAppState extends State<QuoteApp> {



  final ThemeService themeService =
  ThemeService();



  bool isDarkMode = false;






  @override
  void initState() {


    super.initState();


    loadTheme();


  }






  Future<void> loadTheme() async {



    final value =
    await themeService.getTheme();




    setState((){


      isDarkMode = value;



    });


  }







  Future<void> changeTheme(bool value) async {



    setState((){


      isDarkMode = value;



    });



    await themeService.saveTheme(value);



  }








  @override
  Widget build(BuildContext context) {



    return MaterialApp(



      debugShowCheckedModeBanner:false,



      title:
      "Daily Inspiration",





      themeMode:

      isDarkMode

          ? ThemeMode.dark

          : ThemeMode.light,






      theme:

      ThemeData(



        useMaterial3:true,



        colorScheme:

        ColorScheme.fromSeed(



          seedColor:

          const Color(0xff6C63FF),



          brightness:

          Brightness.light,



        ),



        textTheme:

        GoogleFonts.poppinsTextTheme(),



        scaffoldBackgroundColor:

        Colors.white,



      ),







      darkTheme:

      ThemeData(



        useMaterial3:true,



        colorScheme:

        ColorScheme.fromSeed(



          seedColor:

          const Color(0xff6C63FF),



          brightness:

          Brightness.dark,



        ),



        textTheme:

        GoogleFonts.poppinsTextTheme(

          ThemeData.dark().textTheme,

        ),



        scaffoldBackgroundColor:

        Colors.black,



      ),






      home:

      SplashScreen(



        isDarkMode:

        isDarkMode,



        onThemeChanged:

        changeTheme,



      ),



    );

  }



}