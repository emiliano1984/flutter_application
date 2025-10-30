class FormData {
  final String name;
  final String email;
  final String phone;

  const FormData({
    required this.name,
    required this.email,
    required this.phone,
  });

  // Factory constructor para crear desde Map (ej: SharedPreferences)
  factory FormData.fromMap(Map<String, dynamic> map) {
    return FormData(
      name: map['name'] as String? ?? '',
      email: map['email'] as String? ?? '',
      phone: map['phone'] as String? ?? '',
    );
  }

  // Convertir a Map para almacenamiento
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'email': email,
      'phone': phone,
    };
  }

  // Copiar con cambios
  FormData copyWith({
    String? name,
    String? email,
    String? phone,
  }) {
    return FormData(
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
    );
  }

  @override
  String toString() => 'FormData(name: $name, email: $email, phone: $phone)';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is FormData &&
        other.name == name &&
        other.email == email &&
        other.phone == phone;
  }

  @override
  int get hashCode => name.hashCode ^ email.hashCode ^ phone.hashCode;
}