class Variable {
  String id;
  String name;
  List<int> namePositions;
  String value;
  List<int> valuePositions;
  String variableType;

  Variable({
    required this.id,
    required this.name,
    required this.namePositions,
    required this.value,
    required this.valuePositions,
    required this.variableType,
  });
}
