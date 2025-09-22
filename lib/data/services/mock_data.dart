import '../models/book_model.dart';
import '../models/offer_model.dart';

class MockData {
  static final List<BookModel> mockBooks = [
    const BookModel(
      id: '1',
      title: 'Cien años de soledad',
      author: 'Gabriel García Márquez',
      coverUrl:
          'https://images-na.ssl-images-amazon.com/images/I/91p6N3Yz7bL.jpg',
      description:
          'La historia épica de la familia Buendía a lo largo de siete generaciones en el pueblo ficticio de Macondo. Una obra maestra del realismo mágico que explora temas de soledad, amor, poder y destino.',
      isbn: ['9780307474728', '9780061120091'],
      editions: [
        EditionModel(
          id: 'ed1',
          format: 'Tapa blanda',
          publisher: 'Editorial Sudamericana',
          publishedDate: '1967-06-05',
          pageCount: 360,
        ),
        EditionModel(
          id: 'ed2',
          format: 'Tapa dura',
          publisher: 'Editorial Sudamericana',
          publishedDate: '1967-06-05',
          pageCount: 360,
        ),
      ],
    ),
    const BookModel(
      id: '2',
      title: '1984',
      author: 'George Orwell',
      coverUrl:
          'https://images-na.ssl-images-amazon.com/images/I/81WStQ5HNLL.jpg',
      description:
          'Una distopía que describe un mundo totalitario donde el Gran Hermano vigila constantemente a los ciudadanos. Winston Smith trabaja en el Ministerio de la Verdad, alterando documentos históricos.',
      isbn: ['9780451524935', '9780141036144'],
      editions: [
        EditionModel(
          id: 'ed3',
          format: 'Tapa blanda',
          publisher: 'Signet Classics',
          publishedDate: '1949-06-08',
          pageCount: 328,
        ),
      ],
    ),
    const BookModel(
      id: '3',
      title: 'El Quijote',
      author: 'Miguel de Cervantes',
      coverUrl:
          'https://images.cdn1.buscalibre.com/fit-in/360x360/a6/18/a618be10eae5c2a608ec6e22e6917e29.jpg',
      description:
          'Las aventuras de Don Quijote de la Mancha y su fiel escudero Sancho Panza. Una obra fundamental de la literatura universal que combina humor, aventura y reflexión sobre la condición humana.',
      isbn: ['9788491051092', '9788420412146'],
      editions: [
        EditionModel(
          id: 'ed4',
          format: 'Tapa blanda',
          publisher: 'Real Academia Española',
          publishedDate: '1605-01-16',
          pageCount: 863,
        ),
      ],
    ),
    const BookModel(
      id: '4',
      title: 'Crimen y Castigo',
      author: 'Fiódor Dostoyevski',
      coverUrl:
          'https://images-na.ssl-images-amazon.com/images/I/81L1zQ6hP2L.jpg',
      description:
          'La historia de Rodión Raskólnikov, un estudiante empobrecido que comete un asesinato y debe enfrentar las consecuencias morales y psicológicas de sus actos.',
      isbn: ['9780486415871', '9780143058144'],
      editions: [
        EditionModel(
          id: 'ed5',
          format: 'Tapa blanda',
          publisher: 'Dover Publications',
          publishedDate: '1866-01-01',
          pageCount: 430,
        ),
      ],
    ),
    const BookModel(
      id: '5',
      title: 'Orgullo y Prejuicio',
      author: 'Jane Austen',
      coverUrl:
          'https://images-na.ssl-images-amazon.com/images/I/91Hx6Qh6Q2L.jpg',
      description:
          'La historia de Elizabeth Bennet y Mr. Darcy, donde el orgullo y los prejuicios iniciales dan paso al amor verdadero en la Inglaterra del siglo XIX.',
      isbn: ['9780141439518', '9780486284736'],
      editions: [
        EditionModel(
          id: 'ed6',
          format: 'Tapa blanda',
          publisher: 'Penguin Classics',
          publishedDate: '1813-01-28',
          pageCount: 432,
        ),
      ],
    ),
  ];

  static final Map<String, List<OfferModel>> mockOffers = {
    'ed1': [
      const OfferModel(
        id: 'offer1',
        storeName: 'Antártica',
        price: 12990,
        storeUrl: 'https://www.antartica.cl/libro/cien-anos-de-soledad',
        inStock: true,
        editionId: 'ed1',
      ),
      const OfferModel(
        id: 'offer2',
        storeName: 'BuscaLibre',
        price: 14200,
        storeUrl: 'https://www.buscalibre.cl/libro/cien-anos-de-soledad',
        inStock: true,
        editionId: 'ed1',
      ),
    ],
    'ed2': [
      const OfferModel(
        id: 'offer3',
        storeName: 'Antártica',
        price: 18990,
        storeUrl:
            'https://www.antartica.cl/libro/cien-anos-de-soledad-tapa-dura',
        inStock: true,
        editionId: 'ed2',
      ),
      const OfferModel(
        id: 'offer4',
        storeName: 'BuscaLibre',
        price: 19500,
        storeUrl:
            'https://www.buscalibre.cl/libro/cien-anos-de-soledad-tapa-dura',
        inStock: false,
        editionId: 'ed2',
      ),
    ],
    'ed3': [
      const OfferModel(
        id: 'offer5',
        storeName: 'Antártica',
        price: 8900,
        storeUrl: 'https://www.antartica.cl/libro/1984',
        inStock: true,
        editionId: 'ed3',
      ),
      const OfferModel(
        id: 'offer6',
        storeName: 'BuscaLibre',
        price: 9500,
        storeUrl: 'https://www.buscalibre.cl/libro/1984',
        inStock: true,
        editionId: 'ed3',
      ),
    ],
    'ed4': [
      const OfferModel(
        id: 'offer7',
        storeName: 'Antártica',
        price: 15990,
        storeUrl: 'https://www.antartica.cl/libro/el-quijote',
        inStock: true,
        editionId: 'ed4',
      ),
      const OfferModel(
        id: 'offer8',
        storeName: 'BuscaLibre',
        price: 16500,
        storeUrl: 'https://www.buscalibre.cl/libro/el-quijote',
        inStock: true,
        editionId: 'ed4',
      ),
    ],
    'ed5': [
      const OfferModel(
        id: 'offer9',
        storeName: 'Antártica',
        price: 11990,
        storeUrl: 'https://www.antartica.cl/libro/crimen-y-castigo',
        inStock: true,
        editionId: 'ed5',
      ),
      const OfferModel(
        id: 'offer10',
        storeName: 'BuscaLibre',
        price: 12500,
        storeUrl: 'https://www.buscalibre.cl/libro/crimen-y-castigo',
        inStock: false,
        editionId: 'ed5',
      ),
    ],
    'ed6': [
      const OfferModel(
        id: 'offer11',
        storeName: 'Antártica',
        price: 10990,
        storeUrl: 'https://www.antartica.cl/libro/orgullo-y-prejuicio',
        inStock: true,
        editionId: 'ed6',
      ),
      const OfferModel(
        id: 'offer12',
        storeName: 'BuscaLibre',
        price: 11500,
        storeUrl: 'https://www.buscalibre.cl/libro/orgullo-y-prejuicio',
        inStock: true,
        editionId: 'ed6',
      ),
    ],
  };
}
