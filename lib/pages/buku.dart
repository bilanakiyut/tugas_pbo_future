import 'package:flutter/material.dart';
import '../model/buku.dart';
import '../services/buku_services.dart';

class BukuPage extends StatefulWidget {
  const BukuPage({super.key});

  @override
  State<BukuPage> createState() => _BukuPageState();
}

class _BukuPageState extends State<BukuPage> {
  final BukuService _service = BukuService();
  late Future<List<Buku>> _futureBuku;
  String searchQuery = "";

  final TextEditingController judulC = TextEditingController();
  final TextEditingController kategoriC = TextEditingController();
  final TextEditingController penulisC = TextEditingController();
  final TextEditingController tahunC = TextEditingController();

  @override
  void initState() {
    super.initState();
    _futureBuku = _service.fetchBuku();
  }

  void _refresh() {
    setState(() {
      _futureBuku = _service.fetchBuku();
    });
  }

  void _showAddDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Tambah Buku'),
          content: SingleChildScrollView(
            child: Column(
              children: [
                TextField(controller: judulC, decoration: const InputDecoration(labelText: 'Judul')),
                TextField(controller: kategoriC, decoration: const InputDecoration(labelText: 'Kategori')),
                TextField(controller: penulisC, decoration: const InputDecoration(labelText: 'Penulis')),
                TextField(controller: tahunC, decoration: const InputDecoration(labelText: 'Tahun'), keyboardType: TextInputType.number),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Batal')),
            TextButton(onPressed: () {
              final buku = Buku(
                judul: judulC.text,
                kategori: kategoriC.text,
                penulis: penulisC.text,
                tahun: tahunC.text,
              );
              _service.addBuku(buku).then((_) {
                _refresh();
                Navigator.pop(context);
              });
            }, child: const Text('Simpan')),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Data Buku (JSON)'),
        backgroundColor: Colors.teal,
        actions: [
          IconButton(icon: const Icon(Icons.refresh), onPressed: _refresh),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddDialog,
        child: const Icon(Icons.add),
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              decoration: const InputDecoration(
                hintText: 'Cari buku...',
                prefixIcon: Icon(Icons.search, color: Colors.teal),
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                setState(() {
                  searchQuery = value;
                });
              },
            ),
            const SizedBox(height: 16),
            Expanded(
              child: FutureBuilder<List<Buku>>(
                future: _futureBuku,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator(color: Colors.teal));
                  }
                  if (snapshot.hasError) {
                    return Center(child: Text('Error: ${snapshot.error}'));
                  }
                  final bukuList = snapshot.data!
                      .where((b) => b.judul.toLowerCase().contains(searchQuery.toLowerCase()))
                      .toList();
                  if (bukuList.isEmpty) return const Center(child: Text('Tidak ada data'));
                  return ListView.builder(
                    itemCount: bukuList.length,
                    itemBuilder: (context, index) {
                      final buku = bukuList[index];
                      return Card(
                        color: Colors.teal[50],
                        margin: const EdgeInsets.symmetric(vertical: 6),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        child: ListTile(
                          title: Text(buku.judul, style: const TextStyle(fontWeight: FontWeight.bold)),
                          subtitle: Text('Kategori: ${buku.kategori}\nPenulis: ${buku.penulis}\nTahun: ${buku.tahun}'),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
