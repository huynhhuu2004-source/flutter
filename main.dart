import 'dart:io';

class sinhVien{
    int id;
    String name;
    int age;
    String grade;

    SinhVien() {
    id = 0;
    name = '';
    age = 0;
    grade = '';
  }

    sinhVien(this.id,this.name,this.age,this.grade);
 
    void inforSinhVien(){
      print('ID : $id');
      print('Name : $name');
      print('Age : $age');
      print('Grade : $grade');
    }

    void inputSinhVien(){
      stdout.write('Nhap id :');
      id=int.parse(stdin.readLineSync()??'');
      stdout.write('Nhap name :');
      name=stdin.readLineSync()??'';
      stdout.write('Nhap tuoi :');
      age=int.parse(stdin.readLineSync()??'');
      stdout.write('Nhap khoi :');
      grade=stdin.readLineSync()??'';
    }
}

void main() {
    List<sinhVien> sv=[]; 
    print('Nhap thong tin sinh vien ');
    sv.add(sinhVien(1, 'huu', 20, '12'));
    sv.add(sinhVien(2, 'a', 21, '12'));
    sv.add(sinhVien(3, 'b', 22, '12'));

    // for(int i=0;i<2;i++){
    //   print('----------------');
    //   print('Thong tin Sinh vien $i');
    //   sinhVien s=sinhVien(0, '', 0, '');
    //   s.inputSinhVien();
    //   sv.add(s);
    //   print('----------------');
    // }

    for(sinhVien s in sv){
      s.inforSinhVien();
    }

    //tim sinh vien lon tuoi nhat
    int maxTuoi=sv[0].age;
    sinhVien max=sinhVien(0, '', 0, '');
    for(sinhVien s in sv){
      if(s.age > maxTuoi){
        maxTuoi=s.age;
        max=s;
      }
    }
    max.inforSinhVien();

    
}