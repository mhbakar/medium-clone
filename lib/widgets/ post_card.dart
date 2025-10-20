import 'package:flutter/material.dart';

class PostCard extends StatelessWidget {
  final String authorName;
  final String title;
  final String subtitle;
  final String imageUrl;
  final String date;
  final String views;
  final String comments;

  const PostCard({
    super.key,
    required this.authorName,
    required this.title,
    required this.subtitle,
    required this.imageUrl,
    required this.date,
    required this.views,
    required this.comments,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Author row
          Row(
            children: [
              const CircleAvatar(
                  radius: 14,
                  backgroundImage: AssetImage('images/pexels1.jpg')),
              const SizedBox(width: 8),
              Text(
                authorName,
                style: const TextStyle(color: Colors.white, fontSize: 14),
              ),
            ],
          ),
          const SizedBox(height: 8),

          // Title + image
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Text content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        height: 1.3,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        color: Colors.grey,
                        fontSize: 13,
                        height: 1.3,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),

              // Thumbnail
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  imageUrl,
                  width: 90,
                  height: 90,
                  fit: BoxFit.cover,
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          // Stats row
          Row(
            children: [
              const Icon(Icons.star_border, color: Colors.grey, size: 16),
              const SizedBox(width: 4),
              Text(date,
                  style: const TextStyle(color: Colors.grey, fontSize: 12)),
              const SizedBox(width: 12),
              const Icon(Icons.remove_red_eye_outlined,
                  color: Colors.grey, size: 16),
              const SizedBox(width: 4),
              Text(views,
                  style: const TextStyle(color: Colors.grey, fontSize: 12)),
              const SizedBox(width: 12),
              const Icon(Icons.comment_outlined, color: Colors.grey, size: 16),
              const SizedBox(width: 4),
              Text(comments,
                  style: const TextStyle(color: Colors.grey, fontSize: 12)),
            ],
          ),
          const SizedBox(height: 12),
          const Divider(color: Colors.white10, height: 1),
        ],
      ),
    );
  }
}
