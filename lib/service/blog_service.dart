

import 'package:frontend/dtos/blog_dto.dart';

class BlogService {
  final List<BlogDto> _blogs = [
    BlogDto(
      id: 1,
      title: "Rural Life",
      description: "Two farmers wearing straw hats standing in a doorway.",
      image_url: "https://images.unsplash.com/photo-1761839258623-e232e15f7ff3?q=80&w=800&auto=format&fit=crop"
    ),
    BlogDto(
      id: 2,
      title: "Delicious Breakfast",
      description: "Avocado toast with hard-boiled egg and sun-dried tomatoes.",
      image_url: "https://images.unsplash.com/photo-1770306925042-05987831cb6e?q=80&w=800&auto=format&fit=crop"
    ),
    BlogDto(
      id: 3,
      title: "Japanese Nights",
      description: "A cozy Japanese restaurant adorned with glowing red lanterns.",
      image_url: "https://images.unsplash.com/photo-1770371429870-96a5e63dc664?q=80&w=800&auto=format&fit=crop"
    ),
  ];

  Future<List<BlogDto>> fetchBlogs() async {
    return _blogs;
  }

  Future<void> fetchImage(String url) async {
    
  }
}