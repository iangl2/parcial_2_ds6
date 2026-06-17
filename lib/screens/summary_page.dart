import 'package:flutter/material.dart';
import 'dart:math';
import '../models/participant_data.dart';

/// Pantalla 3: Resumen del registro con gestos interactivos
class SummaryPage extends StatefulWidget {
  final ParticipantData data;

  const SummaryPage({Key? key, required this.data}) : super(key: key);

  @override
  State<SummaryPage> createState() => _SummaryPageState();
}

class _SummaryPageState extends State<SummaryPage> {
  late Color _cardColor = Colors.white;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Resumen del Registro'), elevation: 0),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // TARJETA INTERACTIVA CON GESTOS (10 puntos)
            Center(child: _buildInteractiveCard()),
            const SizedBox(height: 24),

            // TARJETA: Datos Personales
            _buildSection('Datos Personales', [
              _buildDataRow(
                'Nombre:',
                widget.data.fullName ?? 'No proporcionado',
              ),
              _buildDataRow('Correo:', widget.data.email ?? 'No proporcionado'),
              _buildDataRow(
                'Teléfono:',
                widget.data.phone?.isNotEmpty ?? false
                    ? widget.data.phone!
                    : 'No proporcionado',
              ),
            ]),
            const SizedBox(height: 16),

            // TARJETA: Tipo de Participante
            _buildSection('Tipo de Participante', [
              _buildDataRow(
                'Tipo:',
                widget.data.participantType ?? 'No seleccionado',
              ),
            ]),
            const SizedBox(height: 16),

            // TARJETA: Tecnologías Seleccionadas
            _buildSection(
              'Tecnologías Seleccionadas',
              widget.data.technologies.isNotEmpty
                  ? widget.data.technologies
                        .map(
                          (tech) => Padding(
                            padding: const EdgeInsets.symmetric(vertical: 4),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.check,
                                  size: 20,
                                  color: Colors.green.shade600,
                                ),
                                const SizedBox(width: 8),
                                Text(tech),
                              ],
                            ),
                          ),
                        )
                        .toList()
                  : [
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Text(
                          'No seleccionó tecnologías',
                          style: TextStyle(color: Colors.grey.shade600),
                        ),
                      ),
                    ],
            ),
            const SizedBox(height: 32),

            // Botón para volver al inicio
            Center(
              child: ElevatedButton(
                onPressed: () {
                  Navigator.of(context).popUntil((route) => route.isFirst);
                },
                child: const Text('Volver al Inicio'),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  /// Tarjeta interactiva con gestos (tap, doubleTap, longPress)
  Widget _buildInteractiveCard() {
    return GestureDetector(
      // Gesto: Toque simple
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('¡Tarjeta tocada! Intenta otras opciones.'),
            duration: Duration(milliseconds: 800),
          ),
        );
      },
      // Gesto: Doble toque para cambiar color
      onDoubleTap: () {
        setState(() {
          _cardColor = Color(
            (Random().nextDouble() * 0xFFFFFF).toInt(),
          ).withOpacity(1.0);
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('¡Color cambiado!'),
            backgroundColor: _cardColor,
            duration: const Duration(milliseconds: 800),
          ),
        );
      },
      // Gesto: Pulsación larga
      onLongPress: () {
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Información de Gestos'),
            content: const Text(
              'Esta es la tarjeta de resumen de tu registro.\n\n'
              '📱 Toque simple: Muestra un mensaje\n'
              '👆 Doble toque: Cambia el color\n'
              '🎯 Pulsación larga: Muestra esta información',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('OK'),
              ),
            ],
          ),
        );
      },
      child: Card(
        color: _cardColor,
        elevation: 8,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        child: Container(
          width: 340,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: Colors.blue.shade200, width: 2),
          ),
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.blue.shade100, width: 4),
                  image: const DecorationImage(
                    image: AssetImage('assets/image2.jpeg'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Bienvenido ${widget.data.fullName ?? 'Participante'}',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Toca, doble-toca o mantén presionada esta tarjeta',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey.shade600,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Construye una sección con título y contenido
  Widget _buildSection(String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.blue,
          ),
        ),
        const SizedBox(height: 8),
        Card(
          elevation: 4,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(children: children),
          ),
        ),
      ],
    );
  }

  /// Construye una fila de datos (etiqueta - valor)
  Widget _buildDataRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(color: Colors.black87),
            ),
          ),
        ],
      ),
    );
  }
}
