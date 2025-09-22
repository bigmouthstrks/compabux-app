class GoogleBooksSearchResponse {
  final String kind;
  final int totalItems;
  final List<GoogleBooksVolume> items;

  const GoogleBooksSearchResponse({
    required this.kind,
    required this.totalItems,
    required this.items,
  });

  factory GoogleBooksSearchResponse.fromJson(Map<String, dynamic> json) {
    return GoogleBooksSearchResponse(
      kind: json['kind'] as String? ?? '',
      totalItems: json['totalItems'] as int? ?? 0,
      items: (json['items'] as List<dynamic>?)
              ?.map((item) =>
                  GoogleBooksVolume.fromJson(item as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'kind': kind,
      'totalItems': totalItems,
      'items': items.map((item) => item.toJson()).toList(),
    };
  }
}

class GoogleBooksVolume {
  final String kind;
  final String id;
  final String etag;
  final String selfLink;
  final GoogleBooksVolumeInfo volumeInfo;
  final GoogleBooksSaleInfo? saleInfo;
  final GoogleBooksAccessInfo? accessInfo;

  const GoogleBooksVolume({
    required this.kind,
    required this.id,
    required this.etag,
    required this.selfLink,
    required this.volumeInfo,
    this.saleInfo,
    this.accessInfo,
  });

  factory GoogleBooksVolume.fromJson(Map<String, dynamic> json) {
    return GoogleBooksVolume(
      kind: json['kind'] as String? ?? '',
      id: json['id'] as String? ?? '',
      etag: json['etag'] as String? ?? '',
      selfLink: json['selfLink'] as String? ?? '',
      volumeInfo: GoogleBooksVolumeInfo.fromJson(
        json['volumeInfo'] as Map<String, dynamic>? ?? {},
      ),
      saleInfo: json['saleInfo'] != null
          ? GoogleBooksSaleInfo.fromJson(
              json['saleInfo'] as Map<String, dynamic>)
          : null,
      accessInfo: json['accessInfo'] != null
          ? GoogleBooksAccessInfo.fromJson(
              json['accessInfo'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'kind': kind,
      'id': id,
      'etag': etag,
      'selfLink': selfLink,
      'volumeInfo': volumeInfo.toJson(),
      'saleInfo': saleInfo?.toJson(),
      'accessInfo': accessInfo?.toJson(),
    };
  }
}

class GoogleBooksVolumeInfo {
  final String title;
  final List<String> authors;
  final String? publisher;
  final String? publishedDate;
  final String? description;
  final List<GoogleBooksIndustryIdentifier>? industryIdentifiers;
  final GoogleBooksImageLinks? imageLinks;
  final String? language;
  final String? previewLink;
  final String? infoLink;
  final String? canonicalVolumeLink;
  final int? pageCount;
  final String? printType;
  final List<String>? categories;
  final double? averageRating;
  final int? ratingsCount;
  final String? maturityRating;
  final bool? allowAnonLogging;
  final String? contentVersion;
  final GoogleBooksPanelizationSummary? panelizationSummary;

  const GoogleBooksVolumeInfo({
    required this.title,
    required this.authors,
    this.publisher,
    this.publishedDate,
    this.description,
    this.industryIdentifiers,
    this.imageLinks,
    this.language,
    this.previewLink,
    this.infoLink,
    this.canonicalVolumeLink,
    this.pageCount,
    this.printType,
    this.categories,
    this.averageRating,
    this.ratingsCount,
    this.maturityRating,
    this.allowAnonLogging,
    this.contentVersion,
    this.panelizationSummary,
  });

  factory GoogleBooksVolumeInfo.fromJson(Map<String, dynamic> json) {
    return GoogleBooksVolumeInfo(
      title: json['title'] as String? ?? '',
      authors: (json['authors'] as List<dynamic>?)
              ?.map((author) => author as String)
              .toList() ??
          [],
      publisher: json['publisher'] as String?,
      publishedDate: json['publishedDate'] as String?,
      description: json['description'] as String?,
      industryIdentifiers: (json['industryIdentifiers'] as List<dynamic>?)
          ?.map((id) => GoogleBooksIndustryIdentifier.fromJson(
              id as Map<String, dynamic>))
          .toList(),
      imageLinks: json['imageLinks'] != null
          ? GoogleBooksImageLinks.fromJson(
              json['imageLinks'] as Map<String, dynamic>)
          : null,
      language: json['language'] as String?,
      previewLink: json['previewLink'] as String?,
      infoLink: json['infoLink'] as String?,
      canonicalVolumeLink: json['canonicalVolumeLink'] as String?,
      pageCount: json['pageCount'] as int?,
      printType: json['printType'] as String?,
      categories: (json['categories'] as List<dynamic>?)
          ?.map((category) => category as String)
          .toList(),
      averageRating: (json['averageRating'] as num?)?.toDouble(),
      ratingsCount: json['ratingsCount'] as int?,
      maturityRating: json['maturityRating'] as String?,
      allowAnonLogging: json['allowAnonLogging'] as bool?,
      contentVersion: json['contentVersion'] as String?,
      panelizationSummary: json['panelizationSummary'] != null
          ? GoogleBooksPanelizationSummary.fromJson(
              json['panelizationSummary'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'authors': authors,
      'publisher': publisher,
      'publishedDate': publishedDate,
      'description': description,
      'industryIdentifiers':
          industryIdentifiers?.map((id) => id.toJson()).toList(),
      'imageLinks': imageLinks?.toJson(),
      'language': language,
      'previewLink': previewLink,
      'infoLink': infoLink,
      'canonicalVolumeLink': canonicalVolumeLink,
      'pageCount': pageCount,
      'printType': printType,
      'categories': categories,
      'averageRating': averageRating,
      'ratingsCount': ratingsCount,
      'maturityRating': maturityRating,
      'allowAnonLogging': allowAnonLogging,
      'contentVersion': contentVersion,
      'panelizationSummary': panelizationSummary?.toJson(),
    };
  }

  /// Obtiene el ISBN-13 del libro
  String? get isbn13 {
    return industryIdentifiers
        ?.where((id) => id.type == 'ISBN_13')
        .firstOrNull
        ?.identifier;
  }

  /// Obtiene el ISBN-10 del libro
  String? get isbn10 {
    return industryIdentifiers
        ?.where((id) => id.type == 'ISBN_10')
        .firstOrNull
        ?.identifier;
  }

  /// Obtiene el autor principal (primer autor)
  String get primaryAuthor {
    return authors.isNotEmpty ? authors.first : 'Autor desconocido';
  }

  /// Obtiene la URL de la imagen de portada de mejor calidad
  String? get bestImageUrl {
    if (imageLinks == null) return null;

    // Prioridad: large > medium > small > thumbnail > smallThumbnail
    final imageUrl = imageLinks!.large ??
        imageLinks!.medium ??
        imageLinks!.small ??
        imageLinks!.thumbnail ??
        imageLinks!.smallThumbnail;

    if (imageUrl == null) return null;

    // Convertir HTTP a HTTPS para evitar problemas de carga
    String finalUrl = imageUrl.startsWith('http://')
        ? imageUrl.replaceFirst('http://', 'https://')
        : imageUrl;

    // Limpiar y optimizar la URL de Google Books
    finalUrl = _cleanGoogleBooksImageUrl(finalUrl);

    return finalUrl;
  }

  /// Limpia y optimiza URLs de imágenes de Google Books
  String _cleanGoogleBooksImageUrl(String url) {
    // Si es una URL de Google Books, optimizarla
    if (url.contains('books.google.com')) {
      // Remover parámetros problemáticos y agregar parámetros optimizados
      final uri = Uri.parse(url);
      final cleanUrl = Uri(
        scheme: uri.scheme,
        host: uri.host,
        path: uri.path,
        queryParameters: {
          'printsec': 'frontcover',
          'img': '1',
          'zoom': '1',
          'edge': 'curl',
          'source': 'gbs_api',
        },
      );
      return cleanUrl.toString();
    }

    return url;
  }
}

class GoogleBooksIndustryIdentifier {
  final String type;
  final String identifier;

  const GoogleBooksIndustryIdentifier({
    required this.type,
    required this.identifier,
  });

  factory GoogleBooksIndustryIdentifier.fromJson(Map<String, dynamic> json) {
    return GoogleBooksIndustryIdentifier(
      type: json['type'] as String? ?? '',
      identifier: json['identifier'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'type': type,
      'identifier': identifier,
    };
  }
}

class GoogleBooksImageLinks {
  final String? smallThumbnail;
  final String? thumbnail;
  final String? small;
  final String? medium;
  final String? large;
  final String? extraLarge;

  const GoogleBooksImageLinks({
    this.smallThumbnail,
    this.thumbnail,
    this.small,
    this.medium,
    this.large,
    this.extraLarge,
  });

  factory GoogleBooksImageLinks.fromJson(Map<String, dynamic> json) {
    return GoogleBooksImageLinks(
      smallThumbnail: json['smallThumbnail'] as String?,
      thumbnail: json['thumbnail'] as String?,
      small: json['small'] as String?,
      medium: json['medium'] as String?,
      large: json['large'] as String?,
      extraLarge: json['extraLarge'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'smallThumbnail': smallThumbnail,
      'thumbnail': thumbnail,
      'small': small,
      'medium': medium,
      'large': large,
      'extraLarge': extraLarge,
    };
  }
}

class GoogleBooksSaleInfo {
  final String? country;
  final String? saleability;
  final bool? isEbook;
  final GoogleBooksListPrice? listPrice;
  final GoogleBooksRetailPrice? retailPrice;
  final String? buyLink;
  final List<GoogleBooksOffer>? offers;

  const GoogleBooksSaleInfo({
    this.country,
    this.saleability,
    this.isEbook,
    this.listPrice,
    this.retailPrice,
    this.buyLink,
    this.offers,
  });

  factory GoogleBooksSaleInfo.fromJson(Map<String, dynamic> json) {
    return GoogleBooksSaleInfo(
      country: json['country'] as String?,
      saleability: json['saleability'] as String?,
      isEbook: json['isEbook'] as bool?,
      listPrice: json['listPrice'] != null
          ? GoogleBooksListPrice.fromJson(
              json['listPrice'] as Map<String, dynamic>)
          : null,
      retailPrice: json['retailPrice'] != null
          ? GoogleBooksRetailPrice.fromJson(
              json['retailPrice'] as Map<String, dynamic>)
          : null,
      buyLink: json['buyLink'] as String?,
      offers: (json['offers'] as List<dynamic>?)
          ?.map((offer) =>
              GoogleBooksOffer.fromJson(offer as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'country': country,
      'saleability': saleability,
      'isEbook': isEbook,
      'listPrice': listPrice?.toJson(),
      'retailPrice': retailPrice?.toJson(),
      'buyLink': buyLink,
      'offers': offers?.map((offer) => offer.toJson()).toList(),
    };
  }
}

class GoogleBooksListPrice {
  final double amount;
  final String currencyCode;

  const GoogleBooksListPrice({
    required this.amount,
    required this.currencyCode,
  });

  factory GoogleBooksListPrice.fromJson(Map<String, dynamic> json) {
    return GoogleBooksListPrice(
      amount: (json['amount'] as num?)?.toDouble() ?? 0.0,
      currencyCode: json['currencyCode'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'amount': amount,
      'currencyCode': currencyCode,
    };
  }
}

class GoogleBooksRetailPrice {
  final double amount;
  final String currencyCode;

  const GoogleBooksRetailPrice({
    required this.amount,
    required this.currencyCode,
  });

  factory GoogleBooksRetailPrice.fromJson(Map<String, dynamic> json) {
    return GoogleBooksRetailPrice(
      amount: (json['amount'] as num?)?.toDouble() ?? 0.0,
      currencyCode: json['currencyCode'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'amount': amount,
      'currencyCode': currencyCode,
    };
  }
}

class GoogleBooksOffer {
  final int finskyOfferType;
  final GoogleBooksListPrice? listPrice;
  final GoogleBooksRetailPrice? retailPrice;

  const GoogleBooksOffer({
    required this.finskyOfferType,
    this.listPrice,
    this.retailPrice,
  });

  factory GoogleBooksOffer.fromJson(Map<String, dynamic> json) {
    return GoogleBooksOffer(
      finskyOfferType: json['finskyOfferType'] as int? ?? 0,
      listPrice: json['listPrice'] != null
          ? GoogleBooksListPrice.fromJson(
              json['listPrice'] as Map<String, dynamic>)
          : null,
      retailPrice: json['retailPrice'] != null
          ? GoogleBooksRetailPrice.fromJson(
              json['retailPrice'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'finskyOfferType': finskyOfferType,
      'listPrice': listPrice?.toJson(),
      'retailPrice': retailPrice?.toJson(),
    };
  }
}

class GoogleBooksAccessInfo {
  final String? country;
  final String? viewability;
  final bool? embeddable;
  final bool? publicDomain;
  final String? textToSpeechPermission;
  final GoogleBooksEpub? epub;
  final GoogleBooksPdf? pdf;
  final String? webReaderLink;
  final String? accessViewStatus;
  final bool? quoteSharingAllowed;

  const GoogleBooksAccessInfo({
    this.country,
    this.viewability,
    this.embeddable,
    this.publicDomain,
    this.textToSpeechPermission,
    this.epub,
    this.pdf,
    this.webReaderLink,
    this.accessViewStatus,
    this.quoteSharingAllowed,
  });

  factory GoogleBooksAccessInfo.fromJson(Map<String, dynamic> json) {
    return GoogleBooksAccessInfo(
      country: json['country'] as String?,
      viewability: json['viewability'] as String?,
      embeddable: json['embeddable'] as bool?,
      publicDomain: json['publicDomain'] as bool?,
      textToSpeechPermission: json['textToSpeechPermission'] as String?,
      epub: json['epub'] != null
          ? GoogleBooksEpub.fromJson(json['epub'] as Map<String, dynamic>)
          : null,
      pdf: json['pdf'] != null
          ? GoogleBooksPdf.fromJson(json['pdf'] as Map<String, dynamic>)
          : null,
      webReaderLink: json['webReaderLink'] as String?,
      accessViewStatus: json['accessViewStatus'] as String?,
      quoteSharingAllowed: json['quoteSharingAllowed'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'country': country,
      'viewability': viewability,
      'embeddable': embeddable,
      'publicDomain': publicDomain,
      'textToSpeechPermission': textToSpeechPermission,
      'epub': epub?.toJson(),
      'pdf': pdf?.toJson(),
      'webReaderLink': webReaderLink,
      'accessViewStatus': accessViewStatus,
      'quoteSharingAllowed': quoteSharingAllowed,
    };
  }
}

class GoogleBooksEpub {
  final bool? isAvailable;
  final String? acsTokenLink;

  const GoogleBooksEpub({
    this.isAvailable,
    this.acsTokenLink,
  });

  factory GoogleBooksEpub.fromJson(Map<String, dynamic> json) {
    return GoogleBooksEpub(
      isAvailable: json['isAvailable'] as bool?,
      acsTokenLink: json['acsTokenLink'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'isAvailable': isAvailable,
      'acsTokenLink': acsTokenLink,
    };
  }
}

class GoogleBooksPdf {
  final bool? isAvailable;
  final String? acsTokenLink;

  const GoogleBooksPdf({
    this.isAvailable,
    this.acsTokenLink,
  });

  factory GoogleBooksPdf.fromJson(Map<String, dynamic> json) {
    return GoogleBooksPdf(
      isAvailable: json['isAvailable'] as bool?,
      acsTokenLink: json['acsTokenLink'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'isAvailable': isAvailable,
      'acsTokenLink': acsTokenLink,
    };
  }
}

class GoogleBooksPanelizationSummary {
  final bool? containsEpubBubbles;
  final bool? containsImageBubbles;

  const GoogleBooksPanelizationSummary({
    this.containsEpubBubbles,
    this.containsImageBubbles,
  });

  factory GoogleBooksPanelizationSummary.fromJson(Map<String, dynamic> json) {
    return GoogleBooksPanelizationSummary(
      containsEpubBubbles: json['containsEpubBubbles'] as bool?,
      containsImageBubbles: json['containsImageBubbles'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'containsEpubBubbles': containsEpubBubbles,
      'containsImageBubbles': containsImageBubbles,
    };
  }
}
