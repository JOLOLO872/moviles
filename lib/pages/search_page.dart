import 'package:flutter/material.dart';
import 'package:alethia/widgets/filtro_button.dart';
import 'package:alethia/widgets/movie_card.dart';

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:  const Color(0xff1c1c1c),
      appBar: AppBar(
        backgroundColor: const Color(0XFF33191C),
        title: const Text("Buscar"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //aqui insertamos la barra de busqueda
            TextField(
              decoration: InputDecoration(
                hintText: "Buscar Películas",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white10,
                hintStyle: const TextStyle(color: Colors.grey),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              style: const TextStyle(color: Colors.white),
            ),
            const SizedBox(height: 20),

            //filtros d buskeda
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  FiltroButton(titulo: "Género", onTap: () {}),
                  const SizedBox(width: 8),
                  FiltroButton(titulo: "Año", onTap: () {}),
                  const SizedBox(width: 8),
                  FiltroButton(titulo: "Rating",onTap: () {}),
                ],
              ),
            ),
            const SizedBox(height: 20),

            //Peliculas encontradas
            Expanded(
              child: GridView.builder(
                gridDelegate:const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.65,
                ),
                itemCount: 10,
                itemBuilder: (context, index) {
                  return MovieCard(
                    imageUrl:"https://picsum.photos/200/300?random=$index",
                    title: "Película $index",
                    onTap: (){

                    },
                  
                  );
                },
                ),
               ),
          ],
        ), 
      ),
      
    );
  }
}