
class FuelEntry {
  const FuelEntry(this.date, this.litres, this.price, this.odo);

  final DateTime date;
  final double litres;
  final double price;
  final int odo;

  double get total => litres * price;
}
