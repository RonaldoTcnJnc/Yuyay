enum UserRole {
  patient('Paciente'),
  caregiver('Cuidador');

  const UserRole(this.label);

  final String label;
}
