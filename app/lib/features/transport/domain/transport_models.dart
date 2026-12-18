class FrequentRoute {
  const FrequentRoute({
    required this.fromLocationId,
    required this.fromName,
    required this.toLocationId,
    required this.toName,
    this.methodId,
    this.methodName,
    required this.tripCount,
    required this.avgAmountPaisa,
  });

  final String fromLocationId;
  final String fromName;
  final String toLocationId;
  final String toName;
  final String? methodId;
  final String? methodName;
  final int tripCount;
  final int avgAmountPaisa;
}
