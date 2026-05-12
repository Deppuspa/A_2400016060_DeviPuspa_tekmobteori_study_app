import 'package:flutter/material.dart';
import '../models/tugas.dart';

class TambahTugasScreen extends StatefulWidget {
  final Tugas? tugasEdit;

  const TambahTugasScreen({super.key, this.tugasEdit});

  @override
  State<TambahTugasScreen> createState() => _TambahTugasScreenState();
}

class _TambahTugasScreenState extends State<TambahTugasScreen> {
  final _judulController = TextEditingController();
  final _deskripsiController = TextEditingController();

  
  final _formKey = GlobalKey<FormState>();

  DateTime? _deadlineDipilih;
  String _prioritasDipilih = 'Sedang';

  final List<String> _opsiPrioritas = ['Tinggi', 'Sedang', 'Rendah'];

  @override
  void initState() {
    super.initState();
    if (widget.tugasEdit != null) {
      _judulController.text = widget.tugasEdit!.judul;
      _deskripsiController.text = widget.tugasEdit!.deskripsi;
      _deadlineDipilih = widget.tugasEdit!.deadline;
      _prioritasDipilih = widget.tugasEdit!.prioritas;
    }
  }

  @override
  void dispose() {
    _judulController.dispose();
    _deskripsiController.dispose();
    super.dispose();
  }

  String formatTanggal(DateTime tanggal) {
    const bulan = [
      '', 'Januari', 'Februari', 'Maret', 'April', 'Mei', 'Juni',
      'Juli', 'Agustus', 'September', 'Oktober', 'November', 'Desember'
    ];
    return '${tanggal.day} ${bulan[tanggal.month]} ${tanggal.year} '
        '${tanggal.hour.toString().padLeft(2, '0')}:'
        '${tanggal.minute.toString().padLeft(2, '0')}';
  }

  Future<void> _pilihDeadline() async {
    final tanggal = await showDatePicker(
      context: context,
      initialDate: _deadlineDipilih ?? DateTime.now().add(const Duration(days: 1)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Color(0xFFF48FB1),
            ),
          ),
          child: child!,
        );
      },
    );

    if (tanggal == null) return;
    final waktu = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(
        _deadlineDipilih ?? DateTime.now(),
      ),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Color(0xFFF48FB1),
            ),
          ),
          child: child!,
        );
      },
    );

    if (waktu == null) return;
    setState(() {
      _deadlineDipilih = DateTime(
        tanggal.year,
        tanggal.month,
        tanggal.day,
        waktu.hour,
        waktu.minute,
      );
    });
  }

  void _simpanTugas() {
    if (!_formKey.currentState!.validate()) return;
    if (_deadlineDipilih == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Harap pilih deadline tugas!'),
          backgroundColor: Color(0xFFF48FB1),
        ),
      );
      return;
    }

    
    final tugasBaru = Tugas(
      id: widget.tugasEdit?.id ??
          DateTime.now().millisecondsSinceEpoch.toString(),
      judul: _judulController.text.trim(),
      deskripsi: _deskripsiController.text.trim(),
      deadline: _deadlineDipilih!,
      prioritas: _prioritasDipilih,
      selesai: widget.tugasEdit?.selesai ?? false,
    );

    Navigator.pop(context, tugasBaru);
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.tugasEdit != null;

    return Scaffold(
      backgroundColor: const Color(0xFFFFF0F5),
      appBar: AppBar(
        title: Text(isEdit ? 'Edit Tugas' : 'Tambah Tugas'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildLabel('Judul Tugas'),
              const SizedBox(height: 8),
              TextFormField(
                controller: _judulController,
                decoration: const InputDecoration(
                  hintText: 'Masukkan judul tugas',
                  prefixIcon: Icon(Icons.title, color: Color(0xFFF48FB1)),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Judul tugas tidak boleh kosong';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              _buildLabel('Deskripsi'),
              const SizedBox(height: 8),
              TextFormField(
                controller: _deskripsiController,
                maxLines: 4,
                decoration: const InputDecoration(
                  hintText: 'Masukkan deskripsi tugas',
                  prefixIcon: Padding(
                    padding: EdgeInsets.only(bottom: 60),
                    child: Icon(Icons.description, color: Color(0xFFF48FB1)),
                  ),
                  alignLabelWithHint: true,
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Deskripsi tidak boleh kosong';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),
              _buildLabel('Deadline'),
              const SizedBox(height: 8),
              GestureDetector(
                onTap: _pilihDeadline,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 14),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF9FB),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: const Color(0xFFF48FB1)),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.calendar_today,
                        color: Color(0xFFF48FB1),
                        size: 20,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          _deadlineDipilih != null
                              ? formatTanggal(_deadlineDipilih!)
                              : 'Pilih tanggal & waktu',
                          style: TextStyle(
                            fontSize: 15,
                            color: _deadlineDipilih != null
                                ? const Color(0xFF4A4A4A)
                                : Colors.grey,
                          ),
                        ),
                      ),
                      const Icon(
                        Icons.arrow_drop_down,
                        color: Color(0xFFF48FB1),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),
              _buildLabel('Prioritas'),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF9FB),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFF48FB1)),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: _prioritasDipilih,
                    isExpanded: true,
                    icon: const Icon(
                      Icons.arrow_drop_down,
                      color: Color(0xFFF48FB1),
                    ),
                    items: _opsiPrioritas.map((prioritas) {
                      return DropdownMenuItem<String>(
                        value: prioritas,
                        child: Row(
                          children: [
                            Icon(
                              Icons.flag,
                              color: _warnaPrioritas(prioritas),
                              size: 18,
                            ),
                            const SizedBox(width: 8),
                            Text(prioritas),
                          ],
                        ),
                      );
                    }).toList(),
                    onChanged: (nilai) {
                      if (nilai != null) {
                        setState(() => _prioritasDipilih = nilai);
                      }
                    },
                  ),
                ),
              ),

              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _simpanTugas,
                  icon: Icon(isEdit ? Icons.save : Icons.add_task),
                  label: Text(
                    isEdit ? 'Simpan Perubahan' : 'Simpan Tugas',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(String teks) {
    return Text(
      teks,
      style: const TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w600,
        color: Color(0xFF4A4A4A),
      ),
    );
  }

  Color _warnaPrioritas(String prioritas) {
    switch (prioritas) {
      case 'Tinggi':
        return const Color(0xFFE91E63);
      case 'Sedang':
        return const Color(0xFFFF9800);
      default:
        return const Color(0xFF4CAF50);
    }
  }
}