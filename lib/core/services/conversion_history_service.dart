class ConversionHistoryService {
  static final List<ConversionEntry> _history = [];

  static List<ConversionEntry> get history => List.unmodifiable(_history);

  static void addEntry(ConversionEntry entry) {
    _history.insert(0, entry);
    if (_history.length > 20) {
      _history.removeLast();
    }
  }

  static void clear() {
    _history.clear();
  }
}

class ConversionEntry {
  final double input;
  final String inputUnit;
  final String outputLabel;
  final double outputValue;
  final String secondaryLabel;
  final double secondaryValue;
  final DateTime timestamp;

  ConversionEntry({
    required this.input,
    required this.inputUnit,
    required this.outputLabel,
    required this.outputValue,
    required this.secondaryLabel,
    required this.secondaryValue,
    required this.timestamp,
  });
}
