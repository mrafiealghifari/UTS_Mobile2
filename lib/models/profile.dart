enum StudentStatus {
  active,
  onLeave,
  graduated,
}

class Profile {
  String nama;
  String nim;
  String jurusan;
  String email;
  String telepon;

  List<String> hobi;
  List<String> skill;

  StudentStatus status;

  Profile({
    required this.nama,
    required this.nim,
    required this.jurusan,
    required this.email,
    required this.telepon,
    required this.hobi,
    required this.skill,
    required this.status,
  });

  String get statusText {
    switch (status) {
      case StudentStatus.active:
      return 'Mahasiswa Aktif';

      case StudentStatus.onLeave:
      return 'Cuti';

      case StudentStatus.graduated:
      return 'Lulus';

    }
  }

  void tambahHobi(String hobiBaru) {
    if (hobiBaru.trim().isNotEmpty) {
      hobi.add(hobiBaru);
    }
  }

  void hapusHobi(String hobi) {
    this.hobi.remove(hobi);
  }

  

}
