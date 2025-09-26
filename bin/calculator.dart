import 'dart:io';

double _readNumber(String label)
{
  while(true){
    stdout.write('$label: ');
    final input = stdin.readLineSync();
    if(input == null) continue;
    final value = double.tryParse(input.trim());
    if (value != null) return value;
    print('Input tidak valid. Tolong masukan angka');
  }
}

void main()
{
  while(true)
  {
    print('\nKALKULATOR ZEIN\n');
    print('1) tambah');
    print('2) kurang');
    print('3) kali');
    print('4) bagi');
    print('5) keluar');
    stdout.write('\nPILIH 1-5 : ');
    final pilih = stdin.readLineSync()?.trim();

    if (pilih == '5'){
      print('\nanda keluar.');
      return;
    }


    final a = _readNumber('\nmasukkan angka pertama');
    final b = _readNumber('masukkan angka kedua');

    switch(pilih)
    {
      case '1':
        double hasil = plus(a, b);
        print('\n$a + $b = $hasil');
      break;

      case '2':
        double hasil = min(a, b);
        print('\n$a - $b = $hasil');
      break;

      case '3':
        double hasil = kali(a, b);
        print('\n$a * $b = $hasil');
      break;

      case '4':
        double hasil = bagi(a, b);
        if (b == 0){
          print('\n$a tidak bisa dibagi dengan $b');
        } else {
        print('\n$a / $b = $hasil');
        }
      break;

      default:
        print('\nanda tidak memilih menu.');
      break;
    }
  }
}

double plus(double a, double b) => a + b;
double min(double a, double b) => a - b;
double kali(double a, double b) => a * b;
double bagi(double a, double b) => a / b;