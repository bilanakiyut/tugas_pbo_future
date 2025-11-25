class Buku {
  String judul;
  String kategori;
  String penulis;
  String tahun;

  Buku({
    required this.judul,
    required this.kategori,
    required this.penulis,
    required this.tahun,
  });

  factory Buku.fromJson(Map<String, dynamic> json) {
    return Buku(
      judul: json['judul'],
      kategori: json['kategori'],
      penulis: json['penulis'],
      tahun: json['tahun'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'judul': judul,
      'kategori': kategori,
      'penulis': penulis,
      'tahun': tahun,
    };
  }
}
