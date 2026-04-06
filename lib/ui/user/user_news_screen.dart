import 'package:flutter/material.dart';

class UserNewsScreen extends StatelessWidget {
  const UserNewsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Placeholder for curated news from verified media partners.
    // In a real app, this will be backed by APIs / RSS feeds.
    final items = [
      {
        'title': 'DepEd issues advisory on upcoming typhoon preparations',
        'source': 'ABS-CBN News',
      },
      {
        'title':
            'PAGASA: Above-normal rainfall expected in several provinces this week',
        'source': 'GMA News',
      },
      {
        'title': 'NDRRMC reminds LGUs to update contingency plans',
        'source': 'Philippine Daily Inquirer',
      },
    ];

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Verified News Feed',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Curated updates from trusted media partners only.',
            style: TextStyle(fontSize: 13, color: Colors.grey),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.separated(
              itemCount: items.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final item = items[index];
                return ListTile(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  tileColor: Colors.white,
                  title: Text(item['title']!),
                  subtitle: Text(item['source']!),
                  leading: const Icon(Icons.public_rounded,
                      color: Colors.teal, size: 24),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}


