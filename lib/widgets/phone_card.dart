import 'package:flutter/material.dart';
import '../models/phone_model.dart';
import '../pages/phone_detail_page.dart';

class PhoneCard extends StatelessWidget {
  final Phone phone;

  const PhoneCard({super.key, required this.phone});

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => PhoneDetailPage(phone: phone),
            ),
          );
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Phone Image
            Expanded(
              flex: 3,
              child: Container(
                width: double.infinity,
                color: Colors.grey[100],
                child: Image.asset(
                  phone.fullImagePath,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(
                      Icons.phone_android,
                      size: 60,
                      color: Colors.grey,
                    );
                  },
                ),
              ),
            ),

            // Phone Details
            Expanded(
              flex: 2,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Brand and Model (Bold)
                    Text(
                      '${phone.brand} ${phone.model}',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),

                    // Release Date
                    if (phone.releaseDate != null)
                      Text(
                        phone.formattedReleaseDate,
                        style: TextStyle(fontSize: 11, color: Colors.grey[600]),
                      ),

                    // RAM/Storage
                    if (phone.ram != null && phone.storage != null)
                      Text(
                        '${phone.ram}/${phone.storage}',
                        style: TextStyle(fontSize: 11, color: Colors.grey[600]),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),

                    // Operating System
                    if (phone.operatingSystem != null)
                      Text(
                        phone.operatingSystem!,
                        style: TextStyle(fontSize: 11, color: Colors.grey[600]),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),

                    // Battery
                    if (phone.battery != null)
                      Text(
                        phone.battery!,
                        style: TextStyle(fontSize: 11, color: Colors.grey[600]),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
