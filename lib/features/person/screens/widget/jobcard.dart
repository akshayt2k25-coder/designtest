import 'package:design/utils/contstants/colors.dart';
import 'package:flutter/material.dart';

class JobCard extends StatelessWidget {
  final String role;
  final String company;
  final String dateRange;
  final String location;
  final List<String> responsibilities;
  final String? logoUrl; // optional logo

  const JobCard({
    Key? key,
    required this.role,
    required this.company,
    required this.dateRange,
    required this.location,
    required this.responsibilities,
    this.logoUrl,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Logo (if provided)
          if (logoUrl != null)
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                logoUrl!,
                width: 72,
                height: 72,
                fit: BoxFit.cover,
              ),
            ),
          if (logoUrl != null) const SizedBox(width: 12),

          // Text content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  role,
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                ),
                Text(
                  company,
                  style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                        color: UColors.black,
                      ),
                ),
                Text(
                  "$dateRange · $location",
                  style: Theme.of(context).textTheme.bodySmall!.copyWith(
                      color: Colors.grey[600],
                      fontSize: 12,
                      fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: responsibilities
                      .map((task) => Padding(
                            padding: const EdgeInsets.only(bottom: 4),
                            child: Text("• $task"),
                          ))
                      .toList(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
