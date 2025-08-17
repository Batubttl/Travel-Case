import 'package:flutter/material.dart';
import '../../../data/models/travel_model.dart';
import '../../../core/constants/app_colors.dart';

class TravelGrid extends StatelessWidget {
  final List<TravelModel> travels;

  const TravelGrid({super.key, required this.travels});

  @override
  Widget build(BuildContext context) {
    // Ekran boyutuna göre grid ayarları
    final screenWidth = MediaQuery.of(context).size.width;
    final crossAxisCount = screenWidth > 600 ? 3 : 2; // Tablet için 3, telefon için 2
    final childAspectRatio = screenWidth > 600 ? 0.85 : 0.8;
    
    return GridView.builder(
      padding: const EdgeInsets.all(12),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        childAspectRatio: childAspectRatio,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
      ),
      itemCount: travels.length,
      itemBuilder: (context, index) {
        return _buildGridItem(context, travels[index]);
      },
    );
  }

  Widget _buildGridItem(BuildContext context, TravelModel travel) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image
          Expanded(
            flex: 5, // Resim için daha fazla alan
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(8),
              ),
              child: Stack(
                children: [
                  _buildImage(travel),
                  // Favorite Button
                  Positioned(
                    top: 4,
                    right: 4,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.9),
                        shape: BoxShape.circle,
                      ),
                      child: IconButton(
                        onPressed: () {
                          // TODO: Toggle favorite
                        },
                        icon: Icon(
                          travel.isFavorite
                              ? Icons.favorite
                              : Icons.favorite_border,
                          color: travel.isFavorite
                              ? AppColors.favorite
                              : AppColors.textSecondary,
                          size: 16,
                        ),
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(
                          minWidth: 28,
                          minHeight: 28,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Content
          Expanded(
            flex: 3, // Content için daha az alan
            child: Padding(
              padding: const EdgeInsets.all(6), // Minimal padding
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title
                  Text(
                    travel.title,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),

                  const SizedBox(height: 1),

                  // Location
                  Row(
                    children: [
                      Icon(
                        Icons.location_on,
                        size: 8,
                        color: AppColors.textSecondary,
                      ),
                      const SizedBox(width: 1),
                      Expanded(
                        child: Text(
                          travel.location,
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(
                                color: AppColors.textSecondary,
                                fontSize: 10,
                              ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 1),

                  // Rating
                  Row(
                    children: [
                      Icon(Icons.star, size: 8, color: AppColors.rating),
                      const SizedBox(width: 1),
                      Text(
                        '${travel.rating}',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppColors.textSecondary,
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),

                  const Spacer(),

                  // Price
                  Text(
                    '${travel.price.toInt()}₺',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImage(TravelModel travel) {
    // Eğer imageUrl assets ile başlıyorsa, AssetImage kullan
    if (travel.imageUrl.startsWith('assets/')) {
      return Image.asset(
        travel.imageUrl,
        width: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return _buildErrorImage();
        },
      );
    }
    
    // Eğer network URL ise, Image.network kullan
    if (travel.imageUrl.startsWith('http')) {
      return Image.network(
        travel.imageUrl,
        width: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return _buildErrorImage();
        },
      );
    }
    
    // Default olarak asset image kullan
    return Image.asset(
      TravelModel.defaultImagePath,
      width: double.infinity,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return _buildErrorImage();
      },
    );
  }

  Widget _buildErrorImage() {
    return Container(
      color: AppColors.textSecondary,
      child: const Center(
        child: Icon(
          Icons.image,
          size: 30,
          color: Colors.white,
        ),
      ),
    );
  }
}
