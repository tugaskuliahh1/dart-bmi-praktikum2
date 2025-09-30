import 'dart:io';

void main() {
  stdout.writeln("=== Program Penghitung BMI ===");
  double berat = _readPositiveDouble("Masukkan berat badan (kg): ");
  double tinggi = _readPositiveDouble("Masukkan tinggi badan (cm): ");
  double tinggiM = tinggi / 100;
  double bmi = berat / (tinggiM * tinggiM);

  stdout.writeln("BMI = ${bmi.toStringAsFixed(2)}");
  stdout.writeln("Kategori: ${_kategoriBMI(bmi)}");
}

double _readPositiveDouble(String prompt) {
  while (true) {
    stdout.write(prompt);
    String? input = stdin.readLineSync();
    double? val = double.tryParse(input ?? "");
    if (val != null && val > 0) return val;
    stdout.writeln("Input tidak valid, coba lagi.");
  }
}

String _kategoriBMI(double bmi) {
  if (bmi < 18.5) return "Kurus";
  if (bmi < 25) return "Normal";
  if (bmi < 30) return "Overweight";
  return "Obesitas";
}
