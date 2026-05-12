import 'package:flutter/material.dart';
import '../models/tugas.dart';
import 'tambah_tugas_screen.dart';

class DetailTugasScreen extends StatefulWidget {
  final Tugas tugas;

  const DetailTugasScreen({super.key, required this.tugas});

  @override
  State<DetailTugasScreen> createState() => _DetailTugasScreenState();
}

class _DetailTugasScreenState extends State<DetailTugasScreen> {
  late Tugas tugasSekarang;

  @override
  void initState() {
    super.initState();
    tugasSekarang = widget.tugas;
  }

  String formatTanggal(DateTime tanggal) {
    const hari = [
      '', 'Senin', 'Selasa', 'Rabu', 'Kamis', 'Jumat', 'Sabtu', 'Minggu'
    ];
    const bulan = [
      '', 'Januari', 'Februari', 'Maret', 'April', 'Mei', 'Juni',
      'Juli', 'Agustus', 'September', 'Oktober', 'November', 'Desember'
    ];
    return '${hari[tanggal.weekday]}, ${tanggal.day} ${bulan[tanggal.month]} '
        '${tanggal.year} pukul ${tanggal.hour.toString().padLeft(2, '0')}:'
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


  void _konfirmasiHapus() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: const Text('Hapus Tugas?'),
        content: Text(
          'Apakah kamu yakin ingin menghapus "${tugasSekarang.judul}"?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'Batal',
              style: TextStyle(color: Colors.grey),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context); 
              Navigator.pop(context, {'aksi': 'hapus'});
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
  }

  void _editTugas() async {
    final tugasEdited = await Navigator.push<Tugas>(
      context,
      MaterialPageRoute(
        builder: (context) => TambahTugasScreen(tugasEdit: tugasSekarang),
      ),
    );

    if (tugasEdited != null) {
      setState(() {
        tugasSekarang = tugasEdited;
      });
      Navigator.pop(context, {'aksi': 'update', 'tugas': tugasSekarang});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF0F5),
      appBar: AppBar(
        title: const Text('Detail Tugas'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context, {'aksi': 'update', 'tugas': tugasSekarang});
          },
        ),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            onSelected: (value) {
              if (value == 'edit') _editTugas();
              if (value == 'hapus') _konfirmasiHapus();
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'edit',
                child: Row(
                  children: [
                    Icon(Icons.edit, color: Color(0xFFF48FB1), size: 20),
                    SizedBox(width: 8),
                    Text('Edit Tugas'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'hapus',
                child: Row(
                  children: [
                    Icon(Icons.delete, color: Colors.red, size: 20),
                    SizedBox(width: 8),
                    Text('Hapus Tugas', style: TextStyle(color: Colors.red)),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeaderTugas(),

            const SizedBox(height: 16),

            _buildKartuInfo(),

            const SizedBox(height: 16),

            _buildKartuStatus(),

            const SizedBox(height: 24),

            _buildTombolAksi(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderTugas() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFF48FB1).withOpacity(0.15),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: const Color(0xFFFCE4EC),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(
              Icons.assignment,
              color: Color(0xFFF48FB1),
              size: 28,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  tugasSekarang.judul,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF4A4A4A),
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: tugasSekarang.selesai
                        ? const Color(0xFFE8F5E9)
                        : const Color(0xFFFCE4EC),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: tugasSekarang.selesai
                          ? const Color(0xFF4CAF50)
                          : const Color(0xFFF48FB1),
                    ),
                  ),
                  child: Text(
                    tugasSekarang.selesai ? '✓ Selesai' : '• Belum Selesai',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: tugasSekarang.selesai
                          ? const Color(0xFF4CAF50)
                          : const Color(0xFFF48FB1),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildKartuInfo() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFF48FB1).withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        children: [
          _buildBarisDukungan(
            icon: Icons.calendar_today,
            label: 'Deadline',
            nilai: formatTanggal(tugasSekarang.deadline),
          ),

          const Divider(height: 24, color: Color(0xFFFCE4EC)),
          _buildBarisDukungan(
            icon: Icons.flag,
            label: 'Prioritas',
            nilai: tugasSekarang.prioritas,
            warnaIcon: warnaPrioritas(tugasSekarang.prioritas),
            warnaNilai: warnaPrioritas(tugasSekarang.prioritas),
          ),

          const Divider(height: 24, color: Color(0xFFFCE4EC)),
          _buildBarisDukungan(
            icon: Icons.description,
            label: 'Deskripsi',
            nilai: tugasSekarang.deskripsi,
          ),
        ],
      ),
    );
  }


  Widget _buildBarisDukungan({
    required IconData icon,
    required String label,
    required String nilai,
    Color warnaIcon = const Color(0xFFF48FB1),
    Color warnaNilai = const Color(0xFF4A4A4A),
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: warnaIcon, size: 22),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                nilai,
                style: TextStyle(
                  fontSize: 15,
                  color: warnaNilai,
                  fontWeight: FontWeight.w500,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildKartuStatus() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFF48FB1).withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          const Icon(Icons.task_alt, color: Color(0xFFF48FB1)),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Status Tugas',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
                Text(
                  tugasSekarang.selesai ? 'Selesai' : 'Belum Selesai',
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF4A4A4A),
                  ),
                ),
              ],
            ),
          ),
      
          Switch(
            value: tugasSekarang.selesai,
            activeColor: const Color(0xFFF48FB1),
            onChanged: (nilai) {
              setState(() {
                tugasSekarang = Tugas(
                  id: tugasSekarang.id,
                  judul: tugasSekarang.judul,
                  deskripsi: tugasSekarang.deskripsi,
                  deadline: tugasSekarang.deadline,
                  prioritas: tugasSekarang.prioritas,
                  selesai: nilai,
                );
              });
            },
          ),
        ],
      ),
    );
  }

  Widget _buildTombolAksi() {
    return Row(
      children: [
        // Tombol Hapus
        Expanded(
          child: OutlinedButton.icon(
            onPressed: _konfirmasiHapus,
            icon: const Icon(Icons.delete_outline, color: Colors.red),
            label: const Text(
              'Hapus Tugas',
              style: TextStyle(color: Colors.red),
            ),
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: Colors.red),
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),

        const SizedBox(width: 12),
        Expanded(
          child: ElevatedButton.icon(
            onPressed: _editTugas,
            icon: const Icon(Icons.edit),
            label: const Text('Edit Tugas'),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
          ),
        ),
      ],
    );
  }
}