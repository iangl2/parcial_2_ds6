import 'package:flutter/material.dart';
import '../models/participant_data.dart';
import 'summary_page.dart';

/// Pantalla 2: Página de registro de participantes
class RegistrationPage extends StatefulWidget {
  const RegistrationPage({Key? key}) : super(key: key);

  @override
  State<RegistrationPage> createState() => _RegistrationPageState();
}

class _RegistrationPageState extends State<RegistrationPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  String? _participantType;
  List<String> _selectedTechs = [];

  // Lista de tecnologías disponibles
  final List<String> _allTechs = [
    'Flutter',
    'Inteligencia Artificial',
    'Ciberseguridad',
    'Desarrollo Web',
    'Bases de Datos',
  ];

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  /// Valida el email
  bool _isValidEmail(String email) {
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    return emailRegex.hasMatch(email);
  }

  /// Valida el teléfono
  bool _isValidPhone(String phone) {
    final phoneRegex = RegExp(r'^\d{7,}$');
    return phoneRegex.hasMatch(phone);
  }

  /// Valida y guarda el formulario
  void _validateAndSave() {
    if (_formKey.currentState!.validate()) {
      if (_participantType == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Debe seleccionar un tipo de participante'),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      if (_selectedTechs.isEmpty) {
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Validación'),
            content: const Text('Debe seleccionar al menos una tecnología'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('OK'),
              ),
            ],
          ),
        );
        return;
      }

      // Crear objeto ParticipantData
      final participantData = ParticipantData(
        fullName: _fullNameController.text,
        email: _emailController.text,
        phone: _phoneController.text,
        participantType: _participantType,
        technologies: _selectedTechs,
      );

      // Navegar a la pantalla de resumen
      Navigator.of(context).push<void>(
        MaterialPageRoute<void>(
          builder: (context) => SummaryPage(data: participantData),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isTablet = screenWidth > 600;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Registro de Participante'),
        elevation: 0,
      ),
      body: isTablet ? _buildTabletLayout() : _buildMobileLayout(),
    );
  }

  /// Layout para dispositivos móviles
  Widget _buildMobileLayout() {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildFormContent(),
              const SizedBox(height: 32),
              Center(
                child: ElevatedButton(
                  onPressed: _validateAndSave,
                  child: const Text('Continuar'),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  /// Layout para tablets
  Widget _buildTabletLayout() {
    return Row(
      children: [
        Expanded(
          flex: 1,
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildFormContent(),
                    const SizedBox(height: 32),
                    Center(
                      child: ElevatedButton(
                        onPressed: _validateAndSave,
                        child: const Text('Continuar'),
                      ),
                    ),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),
          ),
        ),
        Expanded(
          flex: 1,
          child: Container(
            color: Colors.blue.shade50,
            child: Center(
              child: Image.asset(
                'assets/image1.png',
                width: 220,
                height: 220,
                fit: BoxFit.contain,
              ),
            ),
          ),
        ),
      ],
    );
  }

  /// Contenido del formulario (reutilizable en ambos layouts)
  Widget _buildFormContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Sección: Datos Personales
        _buildSectionTitle('Datos Personales'),
        const SizedBox(height: 16),

        // Campo: Nombre Completo
        TextFormField(
          controller: _fullNameController,
          decoration: const InputDecoration(
            labelText: 'Nombre Completo',
            prefixIcon: Icon(Icons.person),
            hintText: 'Ej: Juan Pérez',
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'El nombre es obligatorio';
            }
            return null;
          },
        ),
        const SizedBox(height: 16),

        // Campo: Email
        TextFormField(
          controller: _emailController,
          keyboardType: TextInputType.emailAddress,
          decoration: const InputDecoration(
            labelText: 'Correo Electrónico',
            prefixIcon: Icon(Icons.email),
            hintText: 'Ej: juan@ejemplo.com',
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'El email es obligatorio';
            }
            if (!_isValidEmail(value)) {
              return 'Ingrese un email válido';
            }
            return null;
          },
        ),
        const SizedBox(height: 16),

        // Campo: Teléfono (opcional pero validado si se ingresa)
        TextFormField(
          controller: _phoneController,
          keyboardType: TextInputType.phone,
          decoration: const InputDecoration(
            labelText: 'Teléfono (Opcional)',
            prefixIcon: Icon(Icons.phone),
            hintText: 'Ej: 1234567890',
          ),
          validator: (value) {
            if (value != null && value.isNotEmpty && !_isValidPhone(value)) {
              return 'Ingrese un teléfono válido (mínimo 7 dígitos)';
            }
            return null;
          },
        ),
        const SizedBox(height: 32),

        // Sección: Tipo de Participante
        _buildSectionTitle('Tipo de Participante'),
        const SizedBox(height: 12),

        Column(
          children: [
            RadioListTile<String>(
              title: const Text('Estudiante'),
              value: 'Estudiante',
              groupValue: _participantType,
              onChanged: (value) => setState(() => _participantType = value),
              contentPadding: EdgeInsets.zero,
            ),
            RadioListTile<String>(
              title: const Text('Profesional'),
              value: 'Profesional',
              groupValue: _participantType,
              onChanged: (value) => setState(() => _participantType = value),
              contentPadding: EdgeInsets.zero,
            ),
            RadioListTile<String>(
              title: const Text('Docente'),
              value: 'Docente',
              groupValue: _participantType,
              onChanged: (value) => setState(() => _participantType = value),
              contentPadding: EdgeInsets.zero,
            ),
          ],
        ),
        const SizedBox(height: 32),

        // Sección: Tecnologías de Interés
        _buildSectionTitle('Tecnologías de Interés'),
        const SizedBox(height: 12),

        Column(
          children: _allTechs.map((tech) {
            return CheckboxListTile(
              title: Text(tech),
              value: _selectedTechs.contains(tech),
              onChanged: (value) {
                setState(() {
                  if (value ?? false) {
                    _selectedTechs.add(tech);
                  } else {
                    _selectedTechs.remove(tech);
                  }
                });
              },
              contentPadding: EdgeInsets.zero,
            );
          }).toList(),
        ),
      ],
    );
  }

  /// Widget auxiliar para títulos de secciones
  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: Colors.blue,
      ),
    );
  }
}
