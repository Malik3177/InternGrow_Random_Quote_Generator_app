import 'dart:async';

import 'package:flutter/material.dart';

import 'quote_screen.dart';



class SplashScreen extends StatefulWidget {


  final bool isDarkMode;

  final Function(bool) onThemeChanged;



  const SplashScreen({

    super.key,

    required this.isDarkMode,

    required this.onThemeChanged,

  });



  @override
  State<SplashScreen> createState() =>
      _SplashScreenState();

}






class _SplashScreenState
    extends State<SplashScreen>
    with SingleTickerProviderStateMixin {



  late AnimationController controller;

  late Animation<double> animation;





  @override
  void initState() {

    super.initState();



    controller = AnimationController(


      vsync: this,


      duration:
      const Duration(seconds:2),


    );



    animation = CurvedAnimation(


      parent: controller,


      curve: Curves.easeIn,


    );



    controller.forward();





    Timer(

      const Duration(seconds:3),

          (){


        Navigator.pushReplacement(


          context,


          MaterialPageRoute(


            builder:(context)=>

                QuoteScreen(


                  isDarkMode:
                  widget.isDarkMode,


                  onThemeChanged:
                  widget.onThemeChanged,


                ),


          ),


        );


      },


    );



  }







  @override
  void dispose(){


    controller.dispose();


    super.dispose();

  }







  @override
  Widget build(BuildContext context) {


    return Scaffold(



      body:

      Container(



        width:

        double.infinity,



        decoration:

        const BoxDecoration(



          gradient:

          LinearGradient(



            colors:[


              Color(0xff4A00E0),


              Color(0xff8E2DE2),



            ],



            begin:

            Alignment.topLeft,



            end:

            Alignment.bottomRight,



          ),



        ),





        child:

        Center(



          child:

          FadeTransition(



            opacity:

            animation,



            child:

            Column(



              mainAxisAlignment:

              MainAxisAlignment.center,



              children:[




                Container(



                  height:

                  100,



                  width:

                  100,



                  decoration:

                  BoxDecoration(



                    color:

                    Colors.white,



                    borderRadius:

                    BorderRadius.circular(30),



                  ),



                  child:

                  const Icon(



                    Icons.format_quote,



                    size:

                    60,



                    color:

                    Colors.deepPurple,



                  ),



                ),





                const SizedBox(height:30),





                const Text(



                  "Daily Inspiration",



                  style:

                  TextStyle(



                    color:

                    Colors.white,



                    fontSize:

                    32,



                    fontWeight:

                    FontWeight.bold,



                  ),



                ),





                const SizedBox(height:10),





                const Text(



                  "Read. Believe. Achieve.",



                  style:

                  TextStyle(



                    color:

                    Colors.white70,



                    fontSize:

                    16,



                  ),



                ),



              ],



            ),



          ),



        ),



      ),



    );


  }


}