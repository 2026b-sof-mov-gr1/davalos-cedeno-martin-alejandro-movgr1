import 'dart:ui';
import 'package:flutter/material.dart';
import '../models/contact.dart';
import '../services/contact_service.dart';
import '../theme/app_theme.dart';

/// Widget de la tarjeta "Amigos rápidos" con soporte completo para CRUD:
/// - Create: Botón circular verde '+' abre diálogo de nuevo contacto.
/// - Read: Lista vertical de contactos cercanos.
/// - Update / Delete: Gesto de mantener presionado (Long Press) en cualquier contacto abre diálogo/modal de edición y eliminación.
class QuickContactsCard extends StatefulWidget {
  const QuickContactsCard({super.key});

  @override
  State<QuickContactsCard> createState() => _QuickContactsCardState();
}

class _QuickContactsCardState extends State<QuickContactsCard> {
  final ContactService _contactService = ContactService();

  @override
  void initState() {
    super.initState();
    _contactService.addListener(_onContactsChanged);
  }

  @override
  void dispose() {
    _contactService.removeListener(_onContactsChanged);
    super.dispose();
  }

  void _onContactsChanged() {
    if (mounted) setState(() {});
  }

  // --- C (CREATE): Diálogo para añadir contacto ---
  void _showAddContactDialog() {
    final nameController = TextEditingController();
    final phoneController = TextEditingController();
    final formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppTheme.cardDark,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        title: const Row(
          children: [
            Icon(Icons.person_add_alt_1_rounded, color: AppTheme.greenAdd),
            SizedBox(width: 10),
            Text(
              'Añadir a Amigos Rápidos',
              style: TextStyle(color: AppTheme.textPrimary, fontSize: 18),
            ),
          ],
        ),
        content: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: nameController,
                autofocus: true,
                style: const TextStyle(color: AppTheme.textPrimary),
                decoration: InputDecoration(
                  labelText: 'Nombre y Apellido',
                  labelStyle: const TextStyle(color: AppTheme.textSecondary),
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: AppTheme.cardBorder),
                  ),
                  focusedBorder: const UnderlineInputBorder(
                    borderSide: BorderSide(color: AppTheme.accentPink),
                  ),
                ),
                validator: (val) =>
                    (val == null || val.trim().isEmpty) ? 'Ingresa un nombre' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: phoneController,
                keyboardType: TextInputType.phone,
                style: const TextStyle(color: AppTheme.textPrimary),
                decoration: InputDecoration(
                  labelText: 'Teléfono (Opcional)',
                  labelStyle: const TextStyle(color: AppTheme.textSecondary),
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: AppTheme.cardBorder),
                  ),
                  focusedBorder: const UnderlineInputBorder(
                    borderSide: BorderSide(color: AppTheme.accentPink),
                  ),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancelar', style: TextStyle(color: AppTheme.textSecondary)),
          ),
          ElevatedButton(
            onPressed: () {
              if (formKey.currentState?.validate() ?? false) {
                _contactService.addContact(
                  nameController.text,
                  phone: phoneController.text,
                );
                Navigator.pop(ctx);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Contacto "${nameController.text.trim()}" agregado'),
                    backgroundColor: AppTheme.greenAdd.withOpacity(0.9),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.greenAdd,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text('Guardar'),
          ),
        ],
      ),
    );
  }

  // --- U & D (UPDATE & DELETE): Modal activado con Long Press ---
  void _showContactOptionsModal(Contact contact) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        decoration: BoxDecoration(
          color: AppTheme.cardDark,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          border: Border.all(color: AppTheme.cardBorder),
        ),
        child: SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 20,
                    backgroundColor: AppTheme.accentPink.withOpacity(0.2),
                    child: Text(
                      contact.name.isNotEmpty ? contact.name[0].toUpperCase() : '?',
                      style: const TextStyle(
                        color: AppTheme.accentPink,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          contact.name,
                          style: const TextStyle(
                            color: AppTheme.textPrimary,
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          contact.phone ?? 'Contacto rápido de confianza',
                          style: const TextStyle(
                            color: AppTheme.textSecondary,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const Divider(color: AppTheme.cardBorder, height: 28),

              // Opción Editar (UPDATE)
              ListTile(
                leading: const Icon(Icons.edit_outlined, color: AppTheme.radarBlue),
                title: const Text(
                  'Editar contacto',
                  style: TextStyle(color: AppTheme.textPrimary, fontWeight: FontWeight.w600),
                ),
                subtitle: const Text(
                  'Modificar nombre o número telefónico',
                  style: TextStyle(color: AppTheme.textSecondary, fontSize: 12),
                ),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                onTap: () {
                  Navigator.pop(ctx);
                  _showEditContactDialog(contact);
                },
              ),

              // Opción Eliminar (DELETE)
              ListTile(
                leading: const Icon(Icons.delete_outline_rounded, color: AppTheme.accentPink),
                title: const Text(
                  'Eliminar de rápidos',
                  style: TextStyle(color: AppTheme.accentPink, fontWeight: FontWeight.w600),
                ),
                subtitle: const Text(
                  'Quitar este amigo de la lista de acceso directo',
                  style: TextStyle(color: AppTheme.textSecondary, fontSize: 12),
                ),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                onTap: () {
                  Navigator.pop(ctx);
                  _confirmDeleteContact(contact);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Diálogo para editar contacto
  void _showEditContactDialog(Contact contact) {
    final nameController = TextEditingController(text: contact.name);
    final phoneController = TextEditingController(text: contact.phone ?? '');
    final formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppTheme.cardDark,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        title: const Text(
          'Editar Contacto',
          style: TextStyle(color: AppTheme.textPrimary, fontSize: 18),
        ),
        content: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: nameController,
                autofocus: true,
                style: const TextStyle(color: AppTheme.textPrimary),
                decoration: const InputDecoration(
                  labelText: 'Nombre',
                  labelStyle: TextStyle(color: AppTheme.textSecondary),
                ),
                validator: (val) =>
                    (val == null || val.trim().isEmpty) ? 'El nombre no puede estar vacío' : null,
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: phoneController,
                keyboardType: TextInputType.phone,
                style: const TextStyle(color: AppTheme.textPrimary),
                decoration: const InputDecoration(
                  labelText: 'Teléfono',
                  labelStyle: TextStyle(color: AppTheme.textSecondary),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancelar', style: TextStyle(color: AppTheme.textSecondary)),
          ),
          ElevatedButton(
            onPressed: () {
              if (formKey.currentState?.validate() ?? false) {
                _contactService.updateContact(
                  contact.id,
                  nameController.text,
                  newPhone: phoneController.text,
                );
                Navigator.pop(ctx);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Contacto actualizado exitosamente'),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              }
            },
            style: ElevatedButton.styleFrom(backgroundColor: AppTheme.radarBlue),
            child: const Text('Actualizar'),
          ),
        ],
      ),
    );
  }

  // Confirmar eliminación con soporte para deshacer
  void _confirmDeleteContact(Contact contact) {
    final index = _contactService.contacts.indexOf(contact);
    _contactService.deleteContact(contact.id);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Contacto "${contact.name}" eliminado'),
        backgroundColor: AppTheme.cardDark,
        behavior: SnackBarBehavior.floating,
        action: SnackBarAction(
          label: 'Deshacer',
          textColor: AppTheme.accentPink,
          onPressed: () {
            _contactService.insertContactAt(index, contact);
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final contacts = _contactService.contacts;

    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          width: 175,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          decoration: BoxDecoration(
            color: AppTheme.cardDarkTranslucent,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: AppTheme.cardBorder.withOpacity(0.8),
              width: 1.1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.35),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              // Encabezado "Amigos rápidos" + Botón circular verde '+'
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Amigos rápidos',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                  InkWell(
                    onTap: _showAddContactDialog,
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      width: 24,
                      height: 24,
                      decoration: const BoxDecoration(
                        color: AppTheme.greenAdd,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Color(0x6634C759),
                            blurRadius: 6,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.add,
                        color: Colors.white,
                        size: 16,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              // Lista vertical de contactos interactiva (R - Read)
              if (contacts.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 8.0),
                  child: Text(
                    'No hay amigos agregados. Pulsa + para añadir.',
                    style: TextStyle(color: AppTheme.textSecondary, fontSize: 11),
                  ),
                )
              else
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: contacts.map((contact) {
                    return Tooltip(
                      message: 'Mantén presionado para editar o eliminar',
                      child: InkWell(
                        // Gesto solicitado: MANTENER APLASTADO (Long Press) para opciones de edición y eliminación
                        onLongPress: () => _showContactOptionsModal(contact),
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Ubicación compartida con ${contact.name}'),
                              duration: const Duration(seconds: 1),
                              behavior: SnackBarBehavior.floating,
                            ),
                          );
                        },
                        borderRadius: BorderRadius.circular(6),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4.0),
                          child: Row(
                            children: [
                              Container(
                                width: 5,
                                height: 5,
                                margin: const EdgeInsets.only(right: 6),
                                decoration: const BoxDecoration(
                                  color: AppTheme.radarBlue,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              Expanded(
                                child: Text(
                                  contact.name,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 12.5,
                                    color: AppTheme.textPrimary.withOpacity(0.9),
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
