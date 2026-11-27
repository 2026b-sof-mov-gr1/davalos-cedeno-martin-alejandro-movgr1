import 'package:flutter/foundation.dart';
import '../models/contact.dart';

/// Servicio en memoria para las operaciones CRUD de contactos ("Amigos rápidos").
/// Utiliza ChangeNotifier para actualizar reactivamente la interfaz de usuario.
class ContactService extends ChangeNotifier {
  static final ContactService _instance = ContactService._internal();
  factory ContactService() => _instance;

  ContactService._internal() {
    _initDefaultContacts();
  }

  // Lista privada interna que almacena el estado de los contactos
  final List<Contact> _contacts = [];

  // Inicializa los contactos con los valores exactos mostrados en el mockup (image.jpeg)
  void _initDefaultContacts() {
    _contacts.addAll([
      Contact(id: '1', name: 'Martin Paralez', phone: '+593 99 123 4567'),
      Contact(id: '2', name: 'Marton Contacto', phone: '+593 98 765 4321'),
      Contact(id: '3', name: 'Marton Paralez', phone: '+593 97 111 2233'),
      Contact(id: '4', name: 'Jestin Parales', phone: '+593 96 444 5566'),
    ]);
  }

  // ============================================================
  // 1. CREATE (Crear)
  // ============================================================
  /// Registra un nuevo contacto y notifica a la interfaz visual
  void createContact(String name, {String? phone}) {
    if (name.trim().isEmpty) return;

    final newContact = Contact(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: name.trim(),
      phone: phone?.trim(),
      isOnline: true,
    );

    _contacts.add(newContact);
    notifyListeners();
  }

  /// Alias de compatibilidad para creación
  void addContact(String name, {String? phone}) =>
      createContact(name, phone: phone);

  // ============================================================
  // 2. READ (Leer / Consultar)
  // ============================================================
  /// Operación READ principal: retorna la lista completa de contactos
  /// protegida como una lista inmutable (List.unmodifiable) para evitar
  /// mutaciones accidentales fuera del servicio.
  List<Contact> readContacts() {
    return List<Contact>.unmodifiable(_contacts);
  }

  /// Getter reactivo para la interfaz de usuario
  List<Contact> get contacts => readContacts();

  /// Operación READ unitaria: consulta un contacto por su identificador único
  Contact? readContactById(String id) {
    final index = _contacts.indexWhere((contact) => contact.id == id);
    if (index != -1) {
      return _contacts[index];
    }
    return null;
  }

  /// Alias de compatibilidad para búsqueda por ID
  Contact? getContactById(String id) => readContactById(id);

  // ============================================================
  // 3. UPDATE (Actualizar)
  // ============================================================
  /// Actualiza los datos de un contacto existente
  bool updateContact(String id, String newName, {String? newPhone}) {
    final index = _contacts.indexWhere((contact) => contact.id == id);
    if (index != -1 && newName.trim().isNotEmpty) {
      _contacts[index] = _contacts[index].copyWith(
        name: newName.trim(),
        phone: newPhone?.trim(),
      );
      notifyListeners();
      return true;
    }
    return false;
  }

  // ============================================================
  // 4. DELETE (Eliminar)
  // ============================================================
  /// Remueve un contacto de la lista según su identificador
  bool deleteContact(String id) {
    final index = _contacts.indexWhere((contact) => contact.id == id);
    if (index != -1) {
      _contacts.removeAt(index);
      notifyListeners();
      return true;
    }
    return false;
  }

  // ============================================================
  // Soporte para deshacer (Undo)
  // ============================================================
  /// Restaura un contacto en un índice determinado (para el botón Deshacer del SnackBar)
  void insertContactAt(int index, Contact contact) {
    if (index >= 0 && index <= _contacts.length) {
      _contacts.insert(index, contact);
      notifyListeners();
    }
  }
}
