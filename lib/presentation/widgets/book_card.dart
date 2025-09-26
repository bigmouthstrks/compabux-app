import 'package:flutter/material.dart';
import '../../domain/entities/book.dart';
import 'safe_network_image.dart';

class BookCard extends StatelessWidget {
  final Book book;
  final VoidCallback onTap;

  const BookCard({
    super.key,
    required this.book,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // Función para formatear precio con formato chileno
    String formatPrice(int price) {
      // Formatear con separadores de miles en formato chileno
      final formatted = price.toString().replaceAllMapped(
            RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
            (Match match) => '${match[1]}.',
          );
      return '\$$formatted';
    }

    // Obtener el mejor precio de las ediciones
    final bestPrice = _getBestPrice();

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            children: [
              // Portada del libro
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: SafeNetworkImage(
                  imageUrl: book.coverUrl,
                  width: 80,
                  height: 120,
                ),
              ),
              const SizedBox(width: 12),
              // Información del libro
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      book.title,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      book.author,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Colors.grey[600],
                          ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    // Mostrar editorial de la primera edición
                    if (book.editions.isNotEmpty &&
                        book.editions.first.publisher.isNotEmpty)
                      Text(
                        book.editions.first.publisher,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: Colors.grey[500],
                            ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    const SizedBox(height: 8),
                    if (bestPrice != null)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFE8F5E8), // Verde claro
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                              color: const Color(0xFF43A047).withOpacity(0.3)),
                        ),
                        child: Text(
                          'Desde ${formatPrice(bestPrice)}',
                          style: const TextStyle(
                            color: Color(0xFF43A047), // Verde secundario
                            fontWeight: FontWeight.w600,
                            fontSize: 12,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              // Icono de navegación
              Icon(
                Icons.chevron_right,
                color: Colors.grey[400],
              ),
            ],
          ),
        ),
      ),
    );
  }

  int? _getBestPrice() {
    // Por simplicidad, retornamos null por ahora
    // En una implementación real, esto vendría de las ofertas
    return null;
  }
}
