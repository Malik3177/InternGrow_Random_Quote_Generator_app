import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';

import 'data/quotes.dart';
import 'models/quote.dart';
import 'services/favorite_service.dart';
import 'widgets/quote_card.dart';
import 'favorite_screen.dart';



class QuoteScreen extends StatefulWidget {


  final bool isDarkMode;

  final Function(bool) onThemeChanged;



  const QuoteScreen({

    super.key,

    required this.isDarkMode,

    required this.onThemeChanged,

  });



  @override
  State<QuoteScreen> createState() =>
      _QuoteScreenState();

}





class _QuoteScreenState extends State<QuoteScreen> {


  final Random random = Random();


  final FavoriteService favoriteService =
  FavoriteService();


  String selectedCategory = "All";


  String searchQuery = "";


  Quote? currentQuote;


  bool isFavorite = false;


  @override
  void initState() {
    super.initState();

    showRandomQuote();
  }


  List<Quote> get filteredQuotes {
    List<Quote> result = quotes;


    if (selectedCategory != "All") {
      result = result.where((quote) {
        return quote.category ==
            selectedCategory;
      }).toList();
    }


    if (searchQuery.isNotEmpty) {
      result = result.where((quote) {
        final text =
        quote.text.toLowerCase();


        final author =
        quote.author.toLowerCase();


        final query =
        searchQuery.toLowerCase();


        return text.contains(query)
            ||
            author.contains(query);
      }).toList();
    }


    return result;
  }


  void updateSearch(String value) {
    setState(() {
      searchQuery = value;


      final results =
          filteredQuotes;


      if (results.isEmpty) {
        currentQuote = null;
      }

      else {
        currentQuote =
            results.first;
      }
    });


    if (currentQuote != null) {
      loadFavoriteStatus();
    }
  }


  void showRandomQuote() {
    final list =
        filteredQuotes;


    if (list.isEmpty) {
      setState(() {
        currentQuote = null;
      });


      return;
    }


    Quote newQuote;


    do {
      newQuote =
      list[random.nextInt(list.length)];
    }

    while (

    list.length > 1 &&
        newQuote == currentQuote

    );


    setState(() {
      currentQuote =
          newQuote;
    });


    loadFavoriteStatus();
  }


  Future<void> loadFavoriteStatus() async {
    if (currentQuote == null)
      return;


    final value =
    await favoriteService.isFavorite(
        currentQuote!.text
    );


    if (mounted) {
      setState(() {
        isFavorite = value;
      });
    }
  }


  Future<void> toggleFavorite() async {
    if (currentQuote == null)
      return;


    await favoriteService.toggleFavorite(
        currentQuote!.text
    );


    await loadFavoriteStatus();
  }


  void copyQuote() {
    if (currentQuote == null)
      return;


    Clipboard.setData(

      ClipboardData(

        text:

        "${currentQuote!.text}\n\n- ${currentQuote!.author}",

      ),

    );


    ScaffoldMessenger.of(context)
        .showSnackBar(

      const SnackBar(

        content:

        Text("Quote copied successfully"),

      ),

    );
  }


  void shareQuote() {
    if (currentQuote == null)
      return;


    SharePlus.instance.share(


      ShareParams(


        text:

        "${currentQuote!.text}\n\n- ${currentQuote!.author}",


      ),


    );
  }


  void openFavorites() {
    Navigator.push(

      context,

      MaterialPageRoute(

        builder: (context) =>

        const FavoriteScreen(),

      ),

    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark =
        Theme
            .of(context)
            .brightness ==
            Brightness.dark;


    return Scaffold(


      floatingActionButton:

      FloatingActionButton(

        elevation: 12,

        backgroundColor: Colors.white,

        onPressed: openFavorites,

        child:

        const Icon(

          Icons.favorite,

          color: Colors.red,

          size:30,

        ),

      ),

      body:

      Container(


        width:
        double.infinity,


        decoration:

        const BoxDecoration(


          gradient:

          LinearGradient(


            colors: [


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

        SafeArea(


          child:

          Padding(


            padding:

            const EdgeInsets.all(20),


            child:

            Column(


              children: [


                Row(


                  mainAxisAlignment:

                  MainAxisAlignment.spaceBetween,


                  children: [


                    const SizedBox(width: 40),


                    const Text(


                      "✨ Daily Inspiration",


                      style:

                      TextStyle(


                        color:

                        Colors.white,


                        fontSize:

                        30,


                        fontWeight:

                        FontWeight.bold,


                      ),


                    ),


                    IconButton(


                      onPressed: () {
                        widget.onThemeChanged(

                            !widget.isDarkMode

                        );
                      },


                      icon:

                      Icon(


                        widget.isDarkMode

                            ? Icons.light_mode

                            : Icons.dark_mode,


                        color:

                        Colors.white,


                      ),


                    ),


                  ],


                ),


                const SizedBox(height: 10),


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


                const SizedBox(height: 20),


                // SEARCH BAR

                Container(


                  decoration:

                  BoxDecoration(


                    color:

                    isDark

                        ? Colors.black54

                        : Colors.white,


                    borderRadius:

                    BorderRadius.circular(16),


                  ),


                  child:

                  TextField(


                    onChanged:

                    updateSearch,


                    style:

                    TextStyle(


                      color:

                      isDark

                          ? Colors.white

                          : Colors.black,


                    ),


                    decoration:

                    InputDecoration(


                      hintText:

                      "Search quotes...",


                      hintStyle:

                      TextStyle(


                        color:

                        isDark

                            ? Colors.white70

                            : Colors.black54,


                      ),


                      prefixIcon:

                      Icon(


                        Icons.search,


                        color:

                        isDark

                            ? Colors.white

                            : Colors.deepPurple,


                      ),


                      border:

                      InputBorder.none,


                      contentPadding:

                      const EdgeInsets.all(16),


                    ),


                  ),


                ),


                const SizedBox(height: 20),


                SizedBox(


                  height: 45,


                  child:

                  ListView.builder(


                    scrollDirection:

                    Axis.horizontal,


                    itemCount:

                    categories.length,


                    itemBuilder:

                        (context, index) {
                      final category =
                      categories[index];


                      final selected =
                          category ==
                              selectedCategory;


                      return Padding(


                        padding:

                        const EdgeInsets.only(
                            right: 10),


                        child:

                        ChoiceChip(


                          label:

                          Text(category),


                          selected:

                          selected,


                          onSelected: (_) {
                            setState(() {
                              selectedCategory =
                                  category;
                            });


                            showRandomQuote();
                          },


                          selectedColor:

                          Colors.white,


                          backgroundColor:


                          isDark

                              ? Colors.white24

                              : Colors.black12,




                          labelStyle:

                          TextStyle(

                          color:

                          selected

                          ? Colors.deepPurple

                              :

                          isDark

                          ? Colors.white

                          : Colors.black87,


                          fontWeight:

                          FontWeight.bold,

                        ),


                        side:

                        const BorderSide(

                          color:

                          Colors.white38,

                        ),


                        elevation:

                        3,


                      ),

                      );
                    },


                  ),


                ),


                const Spacer(),


                currentQuote == null


                    ? const Text(


                  "No quotes found",


                  style:


                  TextStyle(


                    color:

                    Colors.white,


                    fontSize:

                    22,


                    fontWeight:

                    FontWeight.bold,


                  ),


                )


                    : AnimatedSwitcher(


                  duration:

                  const Duration(
                      milliseconds: 500),


                  child:

                  QuoteCard(


                    key:

                    ValueKey(
                        currentQuote!.text),


                    quote:

                    currentQuote!.text,


                    author:

                    "- ${currentQuote!.author}",


                  ),


                ),


                const SizedBox(height: 30),


                Row(


                  mainAxisAlignment:

                  MainAxisAlignment.center,


                  children: [


                    _button(

                        Icons.copy,

                        copyQuote

                    ),


                    const SizedBox(width: 20),


                    _button(


                        isFavorite

                            ? Icons.favorite

                            : Icons.favorite_border,


                        toggleFavorite

                    ),


                    const SizedBox(width: 20),


                    _button(

                        Icons.share,

                        shareQuote

                    ),


                  ],


                ),


                const Spacer(),


                SizedBox(


                  width:

                  double.infinity,


                  height:

                  58,


                  child:

                  ElevatedButton.icon(


                    onPressed:

                    showRandomQuote,


                    icon:

                    const Icon(
                        Icons.refresh
                    ),


                    label:

                    const Text(
                      "New Quote",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),


                    style:

                    ElevatedButton.styleFrom(

                      backgroundColor:
                      Colors.white,

                      foregroundColor:
                      Colors.deepPurple,

                      elevation:
                      12,

                      shadowColor:
                      Colors.black45,

                      shape:

                      RoundedRectangleBorder(

                        borderRadius:

                        BorderRadius.circular(22),

                      ),

                    ),

                  ),
                ),

                const SizedBox(height: 20),


              ],


            ),


          ),


        ),


      ),


    );
  }


  Widget _button(IconData icon,

      VoidCallback action) {
    return GestureDetector(


      onTap: action,


      child:

      AnimatedContainer(


        duration:

        const Duration(milliseconds: 300),


        curve:

        Curves.easeInOut,


        height:

        52,


        width:

        52,


        decoration:

        BoxDecoration(


          color:

          Colors.white,


          shape:

          BoxShape.circle,


          boxShadow: [


            BoxShadow(


              blurRadius: 10,


              color:

              Colors.black26,


              offset:

              Offset(0, 4),


            ),


          ],


        ),


        child:

        AnimatedSwitcher(


          duration:

          const Duration(milliseconds: 300),


          child:

          Icon(


            icon,


            key:

            ValueKey(icon),


            color:

            Colors.red,


            size:

            28,


          ),


        ),


      ),


    );
  }
}