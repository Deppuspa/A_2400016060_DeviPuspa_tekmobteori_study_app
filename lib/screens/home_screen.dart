import 'package:flutter/material.dart';
import '../models/tugas.dart';
import 'tambah_tugas_screen.dart';
import 'detail_tugas_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Tugas> daftarTugas = [
    Tugas(
      id: '1',
      judul: 'Tugas Pemrograman Flutter',
      deskripsi: 'Membuat aplikasi Reminder Tugas menggunakan Flutter. '
          'Fitur meliputi tambah tugas, detail tugas, dan pengingat deadline.',
      deadline: DateTime(2024, 5, 25, 23, 59),
      prioritas: 'Tinggi',
      selesai: false,
    ),
    Tugas(
      id: '2',
      judul: 'Tugas Arsitektur Enterprise',
      deskripsi: 'Membuat matrix CU, CUR, ERD, dan Class Diagram',
      deadline: DateTime(2026, 5, 18, 10, 00),
      prioritas: 'Sedang',
      selesai: true,
    ),
    Tugas(
      id: '3',
      judul: 'Tugas Riset dan Desain Pengalaman Pengguna',
      deskripsi: 'Membuat laporan transkrip hasil wawancara dan observasi',
      deadline: DateTime(2026, 5, 13, 08, 00),
      prioritas: 'Rendah',
      selesai: false,
    ),
  ];

  String filterDipilih = 'Semua';
  List<Tugas> get tugasTerfilter {
    if (filterDipilih == 'Belum Selesai') {
      return daftarTugas.where((t) => !t.selesai).toList();
    } else if (filterDipilih == 'Selesai') {
      return daftarTugas.where((t) => t.selesai).toList();
    }
    return daftarTugas;
  }

  String formatTanggal(DateTime tanggal) {
    const bulan = [
      '', 'Jan', 'Feb', 'Mar', 'Apr', 'Mei', 'Jun',
      'Jul', 'Agu', 'Sep', 'Okt', 'Nov', 'Des'
    ];
    return '${tanggal.day} ${bulan[tanggal.month]} ${tanggal.year} '
        '${tanggal.hour.toString().padLeft(2, '0')}:'
        '${tanggal.minute.toString().padLeft(2, '0')}';
  }

  Color warnaPrioritas(String prioritas) {
    switch (prioritas) {
      case 'Tinggi':
        return const Color(0xFFE91E63); 
      case 'Sedang':
        return const Color(0xFFFF9800); 
      default:
        return const Color(0xFF4CAF50); 
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF0F5), 
      appBar: AppBar(
        title: const Text(
          'Reminder Tugas',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        leading: const Icon(Icons.menu),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 12),
            child: Icon(Icons.search),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final tugasBaru = await Navigator.push<Tugas>(
            context,
            MaterialPageRoute(builder: (context) => const TambahTugasScreen()),
          );
          if (tugasBaru != null) {
            setState(() {
              daftarTugas.add(tugasBaru);
            });
          }
        },
        backgroundColor: const Color(0xFFF48FB1),
        foregroundColor: Colors.white,
        child: const Icon(Icons.add),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(),
          _buildFilterButtons(),
          Expanded(child: _buildDaftarTugas()),
        ],
      ),
    );
  }

 
  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
      decoration: const BoxDecoration(
        color: Color(0xFFF48FB1),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Halo, Mahasiswa! 👋',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Jangan lupa selesaikan tugas hari ini!',
            style: TextStyle(
              fontSize: 14,
              color: Colors.white.withOpacity(0.9),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _buildStatCard(
                '${daftarTugas.where((t) => !t.selesai).length}',
                'Belum Selesai',
              ),
              const SizedBox(width: 12),
              _buildStatCard(
                '${daftarTugas.where((t) => t.selesai).length}',
                'Selesai',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String angka, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.25),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Text(
            angka,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(fontSize: 13, color: Colors.white),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterButtons() {
    final filters = ['Semua', 'Belum Selesai', 'Selesai'];
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Row(
        children: filters.map((filter) {
          final dipilih = filterDipilih == filter;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: GestureDetector(
              onTap: () => setState(() => filterDipilih = filter),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: dipilih ? const Color(0xFFF48FB1) : Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: const Color(0xFFF48FB1),
                  ),
                ),
                child: Text(
                  filter,
                  style: TextStyle(
                    color: dipilih ? Colors.white : const Color(0xFFF48FB1),
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildDaftarTugas() {
    if (tugasTerfilter.isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.task_alt, size: 64, color: Color(0xFFF48FB1)),
            SizedBox(height: 16),
            Text(
              'Tidak ada tugas',
              style: TextStyle(
                fontSize: 16,
                color: Color(0xFFF48FB1),
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 80),
      itemCount: tugasTerfilter.length,
      itemBuilder: (context, index) {
        final tugas = tugasTerfilter[index];
        return _buildKartuTugas(tugas);
      },
    );
  }

  Widget _buildKartuTugas(Tugas tugas) {
    return GestureDetector(
      onTap: () async {
        final hasil = await Navigator.push<Map<String, dynamic>>(
          context,
          MaterialPageRoute(
            builder: (context) => DetailTugasScreen(tugas: tugas),
          ),
        );
        if (hasil != null) {
          setState(() {
            if (hasil['aksi'] == 'hapus') {
              daftarTugas.removeWhere((t) => t.id == tugas.id);
            } else if (hasil['aksi'] == 'update') {
              final idx = daftarTugas.indexWhere((t) => t.id == tugas.id);
              if (idx != -1) {
                daftarTugas[idx] = hasil['tugas'] as Tugas;
              }
            }
          });
        }
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFF48FB1).withOpacity(0.15),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: tugas.selesai
                    ? const Color(0xFFF48FB1)
                    : Colors.transparent,
                border: Border.all(
                  color: const Color(0xFFF48FB1),
                  width: 2,
                ),
              ),
              child: tugas.selesai
                  ? const Icon(Icons.check, size: 16, color: Colors.white)
                  : null,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    tugas.judul,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                      color: tugas.selesai
                          ? Colors.grey
                          : const Color(0xFF4A4A4A),
                      decoration: tugas.selesai
                          ? TextDecoration.lineThrough
                          : null,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    tugas.deskripsi,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Colors.grey,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Icon(
                        Icons.calendar_today,
                        size: 13,
                        color: Color(0xFFF48FB1),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        formatTanggal(tugas.deadline),
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: warnaPrioritas(tugas.prioritas).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          tugas.prioritas,
                          style: TextStyle(
                            fontSize: 11,
                            color: warnaPrioritas(tugas.prioritas),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.chevron_right,
              color: Color(0xFFF48FB1),
            ),
          ],
        ),
      ),
    );
  }
}