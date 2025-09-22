import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter/foundation.dart';
import '../../domain/entities/book.dart';
import '../providers/book_detail_provider.dart';
import '../widgets/expandable_text.dart';

class BookDetailPage extends ConsumerStatefulWidget {
  final String bookId;

  const BookDetailPage({
    super.key,
    required this.bookId,
  });

  @override
  ConsumerState<BookDetailPage> createState() => _BookDetailPageState();
}

class _BookDetailPageState extends ConsumerState<BookDetailPage> {
  String? selectedEditionId;

  /// Navegación hacia atrás que funciona en web y móvil
  void _goBack() {
    if (kIsWeb) {
      // En web, usar go_router para navegar a la ruta de búsqueda
      context.go('/');
    } else {
      // En móvil, usar pop normal
      context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final bookAsync = ref.watch(bookDetailProvider(widget.bookId));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalles del Libro'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: _goBack,
        ),
      ),
      body: bookAsync.when(
        data: (book) {
          if (book.editions.isNotEmpty && selectedEditionId == null) {
            selectedEditionId = book.editions.first.id;
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _BookHeader(
                  book: book,
                  selectedEditionId: selectedEditionId,
                ),
                const SizedBox(height: 24),
                _BookDescription(description: book.description),
                const SizedBox(height: 24),
                _EditionSelector(
                  editions: book.editions,
                  selectedEditionId: selectedEditionId,
                  onEditionSelected: (editionId) {
                    setState(() {
                      selectedEditionId = editionId;
                    });
                  },
                ),
                const SizedBox(height: 24),
                if (selectedEditionId != null)
                  _OffersSection(
                    editionId: selectedEditionId!,
                    bookTitle: book.title,
                    isbn: book.isbn.isNotEmpty ? book.isbn.first : null,
                  ),
              ],
            ),
          );
        },
        loading: () => const Center(
          child: CircularProgressIndicator(),
        ),
        error: (error, stack) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 64, color: Colors.red),
              const SizedBox(height: 16),
              Text('Error al cargar el libro'),
              const SizedBox(height: 8),
              Text(
                error.toString(),
                style: TextStyle(color: Colors.grey[600]),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BookHeader extends StatelessWidget {
  final Book book;
  final String? selectedEditionId;

  const _BookHeader({
    required this.book,
    this.selectedEditionId,
  });

  @override
  Widget build(BuildContext context) {
    // Obtener la edición seleccionada o la primera disponible
    Edition? selectedEdition;

    if (selectedEditionId != null) {
      try {
        selectedEdition = book.editions.firstWhere(
          (edition) => edition.id == selectedEditionId,
        );
      } catch (e) {
        // Si no se encuentra la edición, usar la primera disponible
        selectedEdition = book.editions.isNotEmpty ? book.editions.first : null;
      }
    } else {
      selectedEdition = book.editions.isNotEmpty ? book.editions.first : null;
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: _BookImage(
            imageUrl: book.coverUrl,
            width: 120,
            height: 180,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                book.title,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 8),
              Text(
                book.author,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: Colors.grey[600],
                    ),
              ),
              const SizedBox(height: 12),
              if (book.isbn.isNotEmpty) ...[
                Text(
                  'ISBN: ${book.isbn.first}',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Colors.grey[500],
                      ),
                ),
                const SizedBox(height: 8),
              ],
              // Metadatos de la edición seleccionada
              if (selectedEdition != null) ...[
                _MetadataItem(
                  icon: Icons.business,
                  label: 'Editorial',
                  value: selectedEdition.publisher,
                ),
                const SizedBox(height: 4),
                _MetadataItem(
                  icon: Icons.calendar_today,
                  label: 'Año',
                  value: _formatPublishedDate(selectedEdition.publishedDate),
                ),
                const SizedBox(height: 4),
                _MetadataItem(
                  icon: Icons.book,
                  label: 'Formato',
                  value: selectedEdition.format,
                ),
                if (selectedEdition.pageCount > 0) ...[
                  const SizedBox(height: 4),
                  _MetadataItem(
                    icon: Icons.pages,
                    label: 'Páginas',
                    value: '${selectedEdition.pageCount}',
                  ),
                ],
              ],
            ],
          ),
        ),
      ],
    );
  }

  String _formatPublishedDate(String? publishedDate) {
    if (publishedDate == null || publishedDate.isEmpty) {
      return 'No disponible';
    }

    // Intentar extraer el año de la fecha
    final yearMatch = RegExp(r'\d{4}').firstMatch(publishedDate);
    if (yearMatch != null) {
      return yearMatch.group(0)!;
    }

    return publishedDate;
  }
}

class _MetadataItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _MetadataItem({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          icon,
          size: 16,
          color: Colors.grey[600],
        ),
        const SizedBox(width: 8),
        Text(
          '$label: ',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Colors.grey[600],
                fontWeight: FontWeight.w500,
              ),
        ),
        Expanded(
          child: Text(
            value,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Colors.grey[700],
                ),
          ),
        ),
      ],
    );
  }
}

class _BookDescription extends StatelessWidget {
  final String description;

  const _BookDescription({required this.description});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Descripción',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 8),
        ExpandableText(
          text: description,
          maxLines: 3,
        ),
      ],
    );
  }
}

class _EditionSelector extends StatelessWidget {
  final List<Edition> editions;
  final String? selectedEditionId;
  final Function(String) onEditionSelected;

  const _EditionSelector({
    required this.editions,
    required this.selectedEditionId,
    required this.onEditionSelected,
  });

  @override
  Widget build(BuildContext context) {
    if (editions.length <= 1) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Ediciones disponibles',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: editions.map((edition) {
            final isSelected = edition.id == selectedEditionId;
            return FilterChip(
              label: Text(edition.format),
              selected: isSelected,
              onSelected: (selected) {
                if (selected) {
                  onEditionSelected(edition.id);
                }
              },
              selectedColor:
                  Theme.of(context).colorScheme.primary.withOpacity(0.2),
            );
          }).toList(),
        ),
      ],
    );
  }
}

class _OffersSection extends ConsumerWidget {
  final String editionId;
  final String bookTitle;
  final String? isbn;

  const _OffersSection({
    required this.editionId,
    required this.bookTitle,
    this.isbn,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final offersAsync = ref.watch(
      offersWithTitleProvider(
        (editionId: editionId, bookTitle: bookTitle, isbn: isbn),
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Ofertas disponibles',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 16),
        offersAsync.when(
          data: (offers) {
            if (offers.isEmpty) {
              return const Center(
                child: Text('No hay ofertas disponibles'),
              );
            }

            // Ordenar por precio
            final sortedOffers = [...offers];
            sortedOffers.sort((a, b) => a.price.compareTo(b.price));

            return ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: sortedOffers.length,
              separatorBuilder: (context, index) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final offer = sortedOffers[index];
                return _OfferCard(offer: offer);
              },
            );
          },
          loading: () => const Center(
            child: CircularProgressIndicator(),
          ),
          error: (error, stack) => Center(
            child: Text('Error al cargar ofertas: ${error.toString()}'),
          ),
        ),
      ],
    );
  }
}

class _OfferCard extends StatelessWidget {
  final dynamic offer;

  const _OfferCard({required this.offer});

  @override
  Widget build(BuildContext context) {
    final currencyFormat = NumberFormat.currency(
      locale: 'es_CL',
      symbol: '\$',
      decimalDigits: 0,
    );

    // Función para formatear precio con símbolo al inicio
    String formatPrice(int price) {
      final formatted = currencyFormat.format(price);
      // Remover el símbolo del final y ponerlo al inicio
      return '\$${formatted.replaceAll('\$', '').replaceAll('.', '')}';
    }

    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: offer.inStock ? Colors.green[200]! : Colors.grey[300]!,
          width: 1,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    offer.storeName,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    formatPrice(offer.price),
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          color: Colors.green[700],
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  if (!offer.inStock)
                    Text(
                      'Sin stock',
                      style: TextStyle(
                        color: Colors.red[600],
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                ],
              ),
            ),
            ElevatedButton(
              onPressed: offer.inStock
                  ? () {
                      print(
                        '🛒 Botón presionado - URL: ${offer.storeUrl}, inStock: ${offer.inStock}',
                      );
                      _launchUrl(context, offer.storeUrl);
                    }
                  : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.primary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text('Ir a tienda'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _launchUrl(BuildContext context, String url) async {
    print('🔗 Intentando abrir URL: $url'); // Debug log
    if (url.isEmpty) {
      print('❌ URL está vacía');
      if (context.mounted) {
        _showUrlError(context, 'URL no disponible');
      }
      return;
    }

    try {
      final uri = Uri.parse(url);
      if (await canLaunchUrl(uri)) {
        print('✅ Abriendo URL: $url');
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        print('❌ No se puede abrir la URL: $url');
        if (context.mounted) {
          _showUrlError(context, 'No se puede abrir la URL');
        }
      }
    } catch (e) {
      print('❌ Error al abrir URL: $e');
      if (context.mounted) {
        _showUrlError(context, 'Error al abrir la URL: $e');
      }
    }
  }

  void _showUrlError(BuildContext context, String message) {
    // Mostrar un snackbar con el error
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
      ),
    );
  }
}

class _BookImage extends StatelessWidget {
  final String imageUrl;
  final double width;
  final double height;

  const _BookImage({
    required this.imageUrl,
    required this.width,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl: imageUrl,
      width: width,
      height: height,
      fit: BoxFit.cover,
      placeholder: (context, url) => _buildPlaceholder(),
      errorWidget: (context, url, error) => _buildErrorWidget(),
      // Configuraciones adicionales para mejorar la carga
      memCacheWidth: (width * 2).round(), // Cache de alta resolución
      memCacheHeight: (height * 2).round(),
      fadeInDuration: const Duration(milliseconds: 300),
      fadeOutDuration: const Duration(milliseconds: 100),
    );
  }

  Widget _buildPlaceholder() {
    return Container(
      width: width,
      height: height,
      color: Colors.grey[300],
      child: const Icon(
        Icons.book,
        size: 60,
        color: Colors.grey,
      ),
    );
  }

  Widget _buildErrorWidget() {
    return Container(
      width: width,
      height: height,
      color: Colors.grey[300],
      child: const Icon(
        Icons.broken_image,
        size: 60,
        color: Colors.grey,
      ),
    );
  }
}
