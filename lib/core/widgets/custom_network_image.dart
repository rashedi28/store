import 'package:flutter/material.dart';

class CustomNetworkImage extends StatelessWidget {
  const CustomNetworkImage({
    super.key,
    required this.imageUrl,
  });

  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    return Image.network(imageUrl);
  }
}
//'https://images.pexels.com/photos/34350110/pexels-photo-34350110.jpeg'
// class CustomNetworkImage extends StatelessWidget {
//   const CustomNetworkImage({super.key, required this.imageUrl});

//   final String imageUrl;

//   @override
//   Widget build(BuildContext context) {
//     return Image.network(
//       imageUrl,
//       fit: BoxFit.cover,
//       loadingBuilder: (context, child, loadingProgress) {
//         if (loadingProgress == null) return child;
//         return const Center(child: CircularProgressIndicator());
//       },
//       errorBuilder: (context, error, stackTrace) {
//         return const Icon(Icons.broken_image, color: Colors.grey);
//       },
//     );
//   }
// }
