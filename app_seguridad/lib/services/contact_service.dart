import 'package:flutter/foundation.dart';
import '../models/contact.dart';

/// Servicio en memoria para operaciones CRUD de la lista "Amigos rápidos"
class ContactService extends ChangeNotifier {
  static final ContactService _instance = ContactService._internal();
  factory ContactService() => _instance;
  ContactService._internal() {
    _initDefaultContacts();
  }

  final List<Contact> _contacts = [];

  List<Contact> get contacts => List.unmodifiable(_contacts);

  void _initDefaultContacts() {
    // Contactos originales del mockup (image.jpeg)
    _contacts.addAll([
      Contact(id: '1', name: 'Martin Paralez', phone: '+593 99 123 4567'),
      Contact(id: '2', name: 'Marton Contacto', phone: '+593 98 765 4321'),
      Contact(id: '3', name: 'Marton Paralez', phone: '+593 97 111 2233'),
      Contact(id: '4', name: 'Jestin Parales', phone: '+593 96 444 5566'),
    ]);
  }

  // CREATE
  void addContact(String name, {String? phone}) {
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

  // READ (buscar por id)
  Contact? getContactById(String id) {
    try {
      return _contacts.firstWhere((c) => c.id == id);
    } catch (_) {
      return null;
    }
  }

  // UPDATE
  bool updateContact(String id, String newName, {String? newPhone}) {
    final index = _contacts.indexWhere((c) => c.id == id);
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

  // DELETE
  bool deleteContact(String id) {
    final index = _contacts.indexWhere((c) => c.id == id);
    if (index != -1) {
      _contacts.removeAt(index);
      notifyListeners();
      return true;
    }
    return false;
  }

  // Restaurar contacto (para acción de deshacer)
  void insertContactAt(int index, Contact contact) {
    if (index >= 0 && index <= _contacts.length) {
      _contacts.insert(index, contact);
      notifyListeners();
    }
  }
}
