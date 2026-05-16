class FormValidators {
  static String? requiredField(String? value, {required String label}) {
    if (value == null || value.trim().isEmpty) {
      return 'El campo $label es obligatorio';
    }
    return null;
  }

  static String? minLength(
    String? value, {
    required String label,
    required int min,
  }) {
    if (value == null || value.trim().isEmpty) {
      return 'El campo $label es obligatorio';
    }
    if (value.trim().length < min) {
      return 'El campo $label debe tener al menos $min caracteres';
    }
    return null;
  }

  static String? numeric(String? value, {required String label}) {
    if (value == null || value.trim().isEmpty) {
      return 'El campo $label es obligatorio';
    }
    final regExp = RegExp(r'^\d+$');
    if (!regExp.hasMatch(value.trim())) {
      return 'El campo $label debe contener solo números';
    }
    return null;
  }

  static String? year(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'El año es obligatorio';
    }
    final regExp = RegExp(r'^\d{4}$');
    if (!regExp.hasMatch(value.trim())) {
      return 'Ingresa un año válido de 4 dígitos';
    }
    return null;
  }

  static String? plate(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'La placa es obligatoria';
    }
    final regExp = RegExp(r'^[A-Z]{3}\d{3}$');
    if (!regExp.hasMatch(value.trim().toUpperCase())) {
      return 'Usa formato ABC123';
    }
    return null;
  }

  static String? imageUrl(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'La URL de la imagen es obligatoria';
    }

    final uri = Uri.tryParse(value.trim());
    if (uri == null || !uri.hasScheme) {
      return 'Ingresa una URL válida';
    }

    if (!uri.isScheme('http') && !uri.isScheme('https')) {
      return 'La URL debe empezar por http o https';
    }

    return null;
  }

  static String formatThousands(String value) {
    final clean = value.replaceAll(RegExp(r'\D'), '');
    if (clean.isEmpty) return '';

    final reversed = clean.split('').reversed.toList();
    final buffer = StringBuffer();

    for (var i = 0; i < reversed.length; i++) {
      if (i != 0 && i % 3 == 0) {
        buffer.write('.');
      }
      buffer.write(reversed[i]);
    }

    return buffer.toString().split('').reversed.join();
  }
}
