import 'package:flutter/material.dart';


class QuoteCard extends StatelessWidget {


  final String quote;

  final String author;



  const QuoteCard({

    super.key,

    required this.quote,

    required this.author,

  });



  @override
  Widget build(BuildContext context) {



    return TweenAnimationBuilder<double>(



      tween:

      Tween(begin: 0, end: 1),



      duration:

      const Duration(milliseconds:700),



      curve:

      Curves.easeOut,



      builder:

          (context,value,child){



        return Transform.translate(



          offset:

          Offset(0,30 * (1-value)),



          child:

          Opacity(



            opacity:value,



            child:child,



          ),



        );



      },




      child:

      Container(



        width:

        double.infinity,



        padding:

        const EdgeInsets.all(28),




        decoration:

        BoxDecoration(



          color:

          Colors.white.withOpacity(0.18),



          borderRadius:

          BorderRadius.circular(30),




          border:

          Border.all(



            color:

            Colors.white.withOpacity(0.35),



            width:

            1.5,



          ),





          boxShadow:[



            BoxShadow(



              color:

              Colors.black.withOpacity(0.15),



              blurRadius:

              25,



              offset:

              const Offset(0,10),



            ),



          ],



        ),





        child:

        Column(



          mainAxisSize:

          MainAxisSize.min,



          children:[





            const Icon(



              Icons.format_quote,



              color:

              Colors.white,



              size:

              45,



            ),





            const SizedBox(height:20),





            Text(



              quote,



              textAlign:

              TextAlign.center,



              style:

              const TextStyle(



                color:

                Colors.white,



                fontSize:

                22,



                height:

                1.5,



                fontWeight:

                FontWeight.w600,



              ),



            ),





            const SizedBox(height:25),





            Text(



              author,



              textAlign:

              TextAlign.center,



              style:

              const TextStyle(



                color:

                Colors.white70,



                fontSize:

                16,



                fontStyle:

                FontStyle.italic,



              ),



            ),



          ],



        ),



      ),



    );

  }


}