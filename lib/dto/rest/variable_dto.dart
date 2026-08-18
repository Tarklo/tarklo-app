import '../../models/variable.dart';

class VariableDto {
  VariableDto._();

  static Variable fromJson(Map<String, dynamic> json) {
    return Variable(
      id: json['id'],
      name: json['name'],
      namePositions: List<int>.from(json['namePositions']),
      value: json['value'],
      valuePositions: List<int>.from(json['valuePositions']),
      variableType: json['variableType'],
    );
  }

  static Map<String, dynamic> toJson(Variable variable) {
    return {
      'id': variable.id,
      'name': variable.name,
      'namePositions': variable.namePositions,
      'value': variable.value,
      'valuePositions': variable.valuePositions,
      'variableType': variable.variableType,
    };
  }
}
