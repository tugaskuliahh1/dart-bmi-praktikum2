import 'dart:io';

void main() {
  while (true) {
    stdout.writeln("\n=== MENU PRAKTIKUM DART ===");
    stdout.writeln("1. Hitung BMI");
    stdout.writeln("2. Konversi Suhu");
    stdout.writeln("3. Konversi Mata Uang");
    stdout.writeln("0. Keluar");
    stdout.write("Pilih menu: ");
    String? pilihan = stdin.readLineSync();

    switch (pilihan) {
      case "1":
        hitungBMI();
        break;
      case "2":
        konversiSuhu();
        break;
      case "3":
        konversiUang();
        break;
      case "0":
        stdout.writeln("Terima kasih, program selesai.");
        return;
      default:
        stdout.writeln("Pilihan tidak valid.");
    }
  }
}

// ===== Program BMI =====
void hitungBMI() {
  double berat = _readPositiveDouble("Masukkan berat (kg): ");
  double tinggi = _readPositiveDouble("Masukkan tinggi (cm): ");
  double tinggiM = tinggi / 100;
  double bmi = berat / (tinggiM * tinggiM);
  stdout.writeln("BMI = ${bmi.toStringAsFixed(2)}");
  stdout.writeln("Kategori: ${_kategoriBMI(bmi)}");
}

String _kategoriBMI(double bmi) {
  if (bmi < 18.5) return "Kurus";
  if (bmi < 25) return "Normal";
  if (bmi < 30) return "Overweight";
  return "Obesitas";
}

// ===== Program Konversi Suhu =====
void konversiSuhu() {
  double celsius = _readPositiveDouble("Masukkan suhu (°C): ");
  double fahrenheit = (celsius * 9 / 5) + 32;
  double kelvin = celsius + 273.15;
  stdout.writeln("$celsius °C = ${fahrenheit.toStringAsFixed(2)} °F");
  stdout.writeln("$celsius °C = ${kelvin.toStringAsFixed(2)} K");
}

// ===== Program Konversi Mata Uang =====
void konversiUang() {
  double rupiah = _readPositiveDouble("Masukkan jumlah Rupiah: ");
  double kursUsd = 15500;
  double kursEur = 17000;

  double usd = rupiah / kursUsd;
  double eur = rupiah / kursEur;

  stdout.writeln(
    "Rp${rupiah.toStringAsFixed(0)} = ${usd.toStringAsFixed(2)} USD",
  );
  stdout.writeln(
    "Rp${rupiah.toStringAsFixed(0)} = ${eur.toStringAsFixed(2)} EUR",
  );
}

// ===== Fungsi Input =====
double _readPositiveDouble(String prompt) {
  while (true) {
    stdout.write(prompt);
    String? input = stdin.readLineSync();
    double? val = double.tryParse(input ?? "");
    if (val != null && val > 0) return val;
    stdout.writeln("Input tidak valid.");
  }
}
