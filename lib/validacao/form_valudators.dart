// Valida o formulário de cadastro de tarefas

class FormValidators {
  static String? validateRequiredText(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return 'O campo $fieldName é obrigatório';
    }
    return null;
  }

  static String? validatePositiveNumber(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return 'O campo $fieldName é obrigatório';
    }
    final number = double.tryParse(value.replaceAll(',', '.'));
    if (number == null) {
      return 'Digite um número válido';
    }
    if (number <= 0) {
      return 'O valor deve ser maior que zero';
    }
    return null;
  }
}