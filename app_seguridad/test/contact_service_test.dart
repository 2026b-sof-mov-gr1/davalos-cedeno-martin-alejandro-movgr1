import 'package:flutter_test/flutter_test.dart';
import 'package:app_seguridad/services/contact_service.dart';

void main() {
  group('ContactService CRUD Tests', () {
    late ContactService service;

    setUp(() {
      service = ContactService();
    });

    test('READ: readContacts() retorna una lista inmutable con los contactos iniciales', () {
      final list = service.readContacts();
      expect(list.length, greaterThanOrEqualTo(4));
      expect(list.any((c) => c.name == 'Martin Paralez'), isTrue);
      expect(list.any((c) => c.name == 'Jestin Parales'), isTrue);

      // Verifica que sea verdaderamente inmutable (List.unmodifiable lanza UnsupportedError al intentar modificarla)
      expect(() => list.clear(), throwsUnsupportedError);
    });

    test('READ: readContactById() consulta un contacto específico por su ID', () {
      final firstContact = service.readContacts().first;
      final found = service.readContactById(firstContact.id);

      expect(found, isNotNull);
      expect(found?.name, firstContact.name);
      expect(service.readContactById('id_inexistente'), isNull);
    });

    test('CREATE: createContact() agrega un nuevo contacto a la lista', () {
      final initialCount = service.readContacts().length;
      service.createContact('Carlos Ruiz', phone: '+593 99 999 8888');

      final updatedList = service.readContacts();
      expect(updatedList.length, initialCount + 1);
      expect(updatedList.any((c) => c.name == 'Carlos Ruiz'), isTrue);
    });

    test('UPDATE: updateContact() modifica los datos de un contacto existente', () {
      final firstId = service.readContacts().first.id;
      final updated = service.updateContact(firstId, 'Martin Paralez Editado');

      expect(updated, isTrue);
      expect(service.readContactById(firstId)?.name, 'Martin Paralez Editado');
    });

    test('DELETE: deleteContact() elimina un contacto por su ID', () {
      final contactToDelete = service.readContacts().first;
      final countBefore = service.readContacts().length;
      final deleted = service.deleteContact(contactToDelete.id);

      expect(deleted, isTrue);
      expect(service.readContacts().length, countBefore - 1);
      expect(service.readContactById(contactToDelete.id), isNull);
    });
  });
}
