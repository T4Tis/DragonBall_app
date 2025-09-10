import 'package:cached_network_image/cached_network_image.dart';
import 'package:dragon_ball_app/models/character.dart';
import 'package:flutter/material.dart';


class CharacterCarouselItem extends StatelessWidget {
  final Character character;
  const CharacterCarouselItem({super.key, required this.character});

  @override
  Widget build(BuildContext context) {
      return Container(
        margin: const EdgeInsets.symmetric(
          horizontal: 15,
          vertical: 12,
        ),
        width: double.infinity,

        child: Card(
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          child: Padding(padding: const EdgeInsets.all(15),
          child: Column(children: [
            Expanded(
              child: Hero(tag: 'character_${character.id}',
               child: CachedNetworkImage(imageUrl: 
               character.image.isNotEmpty ? character.image : 
               'https://placehold.co/600x400?text=No%20Image',
               fit: BoxFit.contain,
               placeholder: (context, url) => const Center(child: CircularProgressIndicator()),
               errorWidget: (context, url, error) => const Icon(Icons.error), 
              )
              )
            )
          ]),
        ),
      ),
    );
  }
}