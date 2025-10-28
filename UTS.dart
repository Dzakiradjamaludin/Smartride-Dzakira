abstract class Transportasi {
  String id;
  double _tarifDasar;

  Transportasi(this.id, this._tarifDasar);

  double get tarifDasar => _tarifDasar;
  double hitungTarif(int penumpang);
  void tampilInfo();
}

class Taksi extends Transportasi {
  double jarak;

  Taksi(String id, double tarif, this.jarak) : super(id, tarif);

  @override
  double hitungTarif(int penumpang) => _tarifDasar * jarak;

  @override
  void tampilInfo() => print('Taksi $id - Jarak: $jarak km');
}

class Bus extends Transportasi {
  bool adaWifi;

  Bus(String id, double tarif, this.adaWifi) : super(id, tarif);

  @override
  double hitungTarif(int penumpang) {
    return _tarifDasar * penumpang + (adaWifi ? 5000 : 0);
  }

  @override
  void tampilInfo() => print('Bus $id - WiFi : $adaWifi');
}

class Pesawat extends Transportasi {
  String kelas;

  Pesawat(String id, double tarif, this.kelas) : super(id, tarif);

  @override
  double hitungTarif(int penumpang) {
    double kali = kelas == "Bisnis" ? 1.5 : 1.0;
    return _tarifDasar * penumpang * kali;
  }

  @override
  void tampilInfo() => print('Pesawat $id - Kelas: $kelas');
}

class Pemesanan {
  String id;
  String nama;
  Transportasi transport;
  int penumpang;
  double total;

  Pemesanan(this.id, this.nama, this.transport, this.penumpang, this.total);
  
  void cetakStruk() {
    print('$id | ${penumpang} penumpang');
    print('Total : Rp ${total.toStringAsFixed(0)}');
    transport.tampilInfo();
    print('---');
  }
  Map<String, dynamic> toMap() {
    return {'id' : id, 'total' : total};
  }
}

Pemesanan buatPesan(Transportasi t, String nama, int penumpang) {
  double total = t.hitungTarif(penumpang);
  String id = 'P${DateTime.now().millisecond}';
  return Pemesanan(id, nama, t, penumpang, total);
}
void tampilSemua(List<Pemesanan>List){
  print('\n===RIWAYAT PEMESANAN===');
  for (var p in List) {
    p.cetakStruk();
  }
}

void main() {
  var taksi = Taksi('T001', 5000, 10);
  var bus = Bus('B001', 10000, true);
  var pesawat = Pesawat('P001', 5000000, 'Bisnis');

  var pesan1 = buatPesan(taksi, 'Kira', 2);
  var pesan2 = buatPesan(bus, 'Ira', 3);
  var pesan3 = buatPesan(pesawat, 'Ahmad', 2);

  tampilSemua([pesan1, pesan2, pesan3]);


}