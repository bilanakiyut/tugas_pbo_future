import 'dart:convert';
import 'package:flutter/services.dart';
import '../model/buku.dart';

class BukuService {
  List<Buku> _bukuList = [];

  Future<List<Buku>> fetchBuku() async {
    if (_bukuList.isNotEmpty) return _bukuList; // cache

    final String response = await rootBundle.loadString('assets/buku.json');
    final data = jsonDecode(response) as List;
    _bukuList = data.map((e) => Buku.fromJson(e)).toList();
    return _bukuList;
  }

  Future<void> addBuku(Buku buku) async {
    _bukuList.add(buku);
  }

  Future<List<Buku>> searchBuku(String keyword) async {
    return _bukuList
        .where((b) => b.judul.toLowerCase().contains(keyword.toLowerCase()))
        .toList();
  }

  Future<void> updateBuku(int index, Buku buku) async {
    _bukuList[index] = buku;
  }

  Future<void> deleteBuku(int index) async {
    _bukuList.removeAt(index);
  }
}
