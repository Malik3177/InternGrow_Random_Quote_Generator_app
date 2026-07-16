import 'package:flutter/material.dart';
import 'services/favorite_service.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}


class _FavoriteScreenState extends State<FavoriteScreen> {

  final FavoriteService service = FavoriteService();

  List<String> favorites = [];

  @override
  void initState() {
    super.initState();
    loadFavorites();
  }


  Future<void> loadFavorites() async {

    final data = await service.getFavorites();

    setState(() {
      favorites = data;
    });

  }



  Future<void> removeFavorite(String quote) async {

    await service.toggleFavorite(quote);

    loadFavorites();

  }



  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          "Favorite Quotes ❤️",
        ),
      ),


      body: favorites.isEmpty

          ? const Center(
        child: Text(
          "No Favorite Quotes Yet",
          style: TextStyle(
            fontSize: 18,
          ),
        ),
      )


          : ListView.builder(

        padding: const EdgeInsets.all(16),

        itemCount: favorites.length,

        itemBuilder: (context,index){


          final quote = favorites[index];


          return Card(

            elevation: 4,

            margin: const EdgeInsets.only(
              bottom: 15,
            ),


            child: ListTile(

              leading: const Icon(
                Icons.format_quote,
                color: Colors.blue,
              ),


              title: Text(
                quote,
                style: const TextStyle(
                  fontSize: 16,
                ),
              ),


              trailing: IconButton(

                icon: const Icon(
                  Icons.favorite,
                  color: Colors.red,
                ),


                onPressed: (){

                  removeFavorite(quote);

                },

              ),

            ),

          );

        },

      ),

    );

  }
}