import 'dart:async';

void main() async {
        int totalBelanja = 37200;
        int uangDibayar = 50000;

        print("=== Kalkulator Uang Kembalian ===\n");
        await Future.delayed(Duration(milliseconds: 300));

        print("Total belanja : Rp$totalBelanja");
        print("Uang dibayar  : Rp$uangDibayar");

        int kembalian = uangDibayar - totalBelanja;
        print("Kembalian     : Rp$kembalian\n");

List<int> pecahan = [
        100000,
        50000,
        20000,
        10000,
        5000,
        2000,
        1000,
        500,
        200,
        100,
];

print("Rincian pecahan kembalian:\n");

for (int uang in pecahan) {
        int jumlahLembar = kembalian ~/ uang;
        if (jumlahLembar > 0) {
                print("Rp$uang x $jumlahLembar lembar");
                kembalian %= uang;
                await Future.delayed(Duration(milliseconds: 200));
        }
}

if (kembalian > 0) {
        print("\nSisa kembalian yang tidak dapat dipecah: Rp$kembalian");
} else {
        print("\nKembalian pas, tidak ada sisa. ");
        }
}

