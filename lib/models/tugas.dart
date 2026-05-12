
class Tugas {
  String id;          
  String judul;       
  String deskripsi;   
  DateTime deadline;  
  String prioritas;   
  bool selesai;       

  Tugas({
    required this.id,
    required this.judul,
    required this.deskripsi,
    required this.deadline,
    required this.prioritas,
    this.selesai = false,
  });
}