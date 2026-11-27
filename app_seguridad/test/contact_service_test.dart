import 'package:flutter_test/flutter_test.dart';
import 'package:app_seguridad/services/contact_service.dart';

void main() {
  group('ContactService CRUD Tests', () {
    late ContactService service;

    setUp(() {
      service = ContactService();
    });

    test('READ: Verifica que los contactos iniciales del mockup estén cargados', () {
      expect(service.contacts.length, greaterThanOrEqualTo(4));
      expect(service.contacts.any((c) => c.name == 'Martin Paralez'), isTrue);
      expect(service.contacts.any((c) => c.name == 'Jestin Parales'), isTrue);
    });

    test('CREATE: Agrega un nuevo contacto a la lista', () {
      final initialCount = service.contacts.length;
      service.addContact('Carlos Ruiz', phone: '+593 99 999 8888');

      expect(service.contacts.length, initialCount + 1);
      expect(service.contacts.any((c) => c.name == 'Carlos Ruiz'), isTrue);
    });

    test('UPDATE: Modifica el nombre de un contacto existente', () {
      final firstId = service.contacts.first.id;
      final updated = service.updateContact(firstId, 'Martin Paralez Editado');

      expect(updated, isTrue);
      expect(service.getContactById(firstId)?.name, 'Martin Paralez Editado');
    });

    test('DELETE: Elimina un contacto por ID', () {
      final contactToDelete = service.contacts.first;
      final countBefore = service.contacts.length;
      final deleted = service.deleteContact(contactToDelete.id);

      expect(deleted, isTrue);
      expect(service.contacts.length, countBefore - 1);
      expect(service.getContactById(contactToDelete.id), isNull);
    });
  });
}
