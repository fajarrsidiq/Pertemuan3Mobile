import 'package:flutter/material.dart';

void main() {
  runApp(const KalkulatorApp());
}

class KalkulatorApp extends StatelessWidget {
  const KalkulatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Kalkulator BMI',
      debugShowCheckedModeBanner: false,
      home: KalkulatorScreen(),
    );
  }
}

class KalkulatorScreen extends StatefulWidget {
  const KalkulatorScreen({super.key});

  @override
  State<KalkulatorScreen> createState() => _KalkulatorScreenState();
}

class _KalkulatorScreenState extends State<KalkulatorScreen> {
  final _berat = TextEditingController();
  final _tinggi = TextEditingController();
  String _gender = 'Laki-laki';

  double? _hasil;
  String? _keterangan;
  String? _kategori;

  void hitungBMI() {
    final double weight = double.tryParse(_berat.text) ?? 0;
    final double height = double.tryParse(_tinggi.text) ?? 0;

    setState(() {
      if (weight > 0 && height > 0) {
        final double heightInM = height / 100;
        final double bmi = weight / (heightInM * heightInM);
        _hasil = bmi;

        // Perbedaan batas BMI pria dan wanita
        if (_gender == 'Laki-laki') {
          if (bmi < 18.5) {
            _kategori = "Kurus";
            _keterangan =
                "Berat badan Anda kurang dari ideal. Cobalah untuk menambah asupan kalori dan olahraga secara teratur.";
          } else if (bmi < 25) {
            _kategori = "Ideal";
            _keterangan =
                "Berat badan Anda ideal. Pertahankan pola makan sehat dan aktivitas fisik rutin.";
          } else if (bmi < 30) {
            _kategori = "Gemuk";
            _keterangan =
                "Berat badan Anda sedikit berlebih. Coba perhatikan pola makan dan tambahkan olahraga ringan.";
          } else {
            _kategori = "Obesitas";
            _keterangan =
                "Anda mengalami obesitas. Disarankan konsultasi ke ahli gizi untuk pola hidup lebih sehat.";
          }
        } else {
          if (bmi < 18) {
            _kategori = "Kurus";
            _keterangan =
                "Berat badan Anda kurang dari ideal. Tambahkan makanan bergizi dan latihan beban ringan.";
          } else if (bmi < 24) {
            _kategori = "Ideal";
            _keterangan =
                "Berat badan Anda ideal untuk wanita. Pertahankan gaya hidup sehat.";
          } else if (bmi < 29) {
            _kategori = "Gemuk";
            _keterangan =
                "Berat badan sedikit berlebih. Kurangi makanan tinggi lemak dan gula.";
          } else {
            _kategori = "Obesitas";
            _keterangan =
                "Anda mengalami obesitas. Disarankan melakukan pola makan sehat dan aktivitas fisik lebih sering.";
          }
        }
      } else {
        _hasil = null;
        _kategori = null;
        _keterangan = "Masukkan Data yang Valid";
      }
    });
  }

  void resetForm() {
    setState(() {
      _berat.clear();
      _tinggi.clear();
      _hasil = null;
      _kategori = null;
      _keterangan = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text('Kalkulator BMI'),
        centerTitle: true,
        backgroundColor: Colors.teal,
        elevation: 5,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Card(
          elevation: 6,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                const Text(
                  'Masukkan Data Anda',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.teal,
                  ),
                ),
                const SizedBox(height: 20),

                // Radio Jenis Kelamin
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      child: RadioListTile(
                        title: const Text('Laki-laki'),
                        value: 'Laki-laki',
                        groupValue: _gender,
                        onChanged: (value) {
                          setState(() {
                            _gender = value.toString();
                          });
                        },
                      ),
                    ),
                    Expanded(
                      child: RadioListTile(
                        title: const Text('Perempuan'),
                        value: 'Perempuan',
                        groupValue: _gender,
                        onChanged: (value) {
                          setState(() {
                            _gender = value.toString();
                          });
                        },
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                // Input Berat Badan
                TextField(
                  controller: _berat,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Icons.monitor_weight),
                    labelText: 'Berat Badan (Kg)',
                    border: OutlineInputBorder(),
                  ),
                ),

                const SizedBox(height: 15),

                // Input Tinggi Badan
                TextField(
                  controller: _tinggi,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Icons.height),
                    labelText: 'Tinggi Badan (Cm)',
                    border: OutlineInputBorder(),
                  ),
                ),

                const SizedBox(height: 20),

                // Tombol Hitung dan Reset
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    ElevatedButton.icon(
                      onPressed: hitungBMI,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.teal,
                        padding: const EdgeInsets.symmetric(
                            vertical: 12, horizontal: 20),
                      ),
                      icon: const Icon(Icons.calculate),
                      label: const Text(
                        'Hitung',
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                    ElevatedButton.icon(
                      onPressed: resetForm,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey,
                        padding: const EdgeInsets.symmetric(
                            vertical: 12, horizontal: 20),
                      ),
                      icon: const Icon(Icons.refresh),
                      label: const Text(
                        'Reset',
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                // Hasil BMI
                if (_hasil != null)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.teal.shade50,
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: Colors.teal),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Jenis Kelamin: $_gender',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'BMI Anda: ${_hasil!.toStringAsFixed(2)}',
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.teal,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Kategori: $_kategori',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: Colors.deepOrange,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          _keterangan ?? '',
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.black87,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
