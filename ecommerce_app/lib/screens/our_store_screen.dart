import 'package:flutter/material.dart';

class OurStoreScreen extends StatelessWidget {
  const OurStoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('Our Store'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'DBTK HISTORY',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              // One image only
              AspectRatio(
                aspectRatio: 16 / 9,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    'https://dbtkco.com/cdn/shop/articles/DBTK-Mini_1024x1024.jpg?v=1717065138',
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return const Center(
                        child: CircularProgressIndicator(
                          valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      );
                    },
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: Colors.grey.shade800,
                        alignment: Alignment.center,
                        child: const Icon(Icons.broken_image, color: Colors.white70, size: 48),
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Don’t Blame the Kids Apparel Co. (DBTK) is the by-product of a dream and vision of the brothers, Emil and Vince Javier. It is a lifestyle and streetwear brand that aims to continue changing the mindset of people towards the young generation around the world, with its timeless, positive, and goal-oriented messages and designs imprinted on every product created.',
                style: TextStyle(color: Colors.white, height: 1.5, fontSize: 14),
              ),
              const SizedBox(height: 24),
              const Text(
                'DREAM BIG, START SMALL',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'The streetwear scene has been part of the identity of Emil Javier and Vince Javier. This gave them the idea to push their boundaries, and look past their limits to create their own brand. It started as a passion project with a keen interest in streetwear and culture. With little to no knowledge and resources about the new venture, they persistently continued and learned various ways to design and produce a shirt. After conceptualizing and planning on creating a brand, Don’t Blame the Kids Apparel Co. (DBTK) was finally established in February 2012.',
                style: TextStyle(color: Colors.white, height: 1.6, fontSize: 14),
              ),
              const SizedBox(height: 12),
              const Text(
                'They built their very first pestle and mortar called DBTK Flagship Store, located at Shorthorn Street, Project 8, QC, in March 2014. Fast forward to 2020, the brand built its second store, the DBTK Satellite store, located in Ronac Art Center, San Juan. There will also be new stores coming soon!',
                style: TextStyle(color: Colors.white, height: 1.6, fontSize: 14),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


