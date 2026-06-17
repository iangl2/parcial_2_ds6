/// Modelo de datos para almacenar la información del participante
class ParticipantData {
  String? fullName;
  String? email;
  String? phone;
  String? participantType; // 'Estudiante', 'Profesional', 'Docente'
  List<String> technologies; // 'Flutter', 'IA', 'Ciberseguridad', etc.

  ParticipantData({
    this.fullName,
    this.email,
    this.phone,
    this.participantType,
    List<String>? technologies,
  }) : technologies = technologies ?? [];
}
