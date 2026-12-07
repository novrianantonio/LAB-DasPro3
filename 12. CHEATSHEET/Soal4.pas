program Soal4;
{ Record & Array of Record: deklarasi tipe record, pengolahan field, rekap data }

type
  Mahasiswa = record
    nim: string[15];
    nama: string[30];
    nilai: real;
  end;
  Daftar = array[1..50] of Mahasiswa;

var
  data: Daftar;
  n, i, jumlahLulus, idxTertinggi: integer;
  total, rata: real;

begin
  repeat
    write('Jumlah mahasiswa (1..50): ');
    readln(n);
  until (n >= 1) and (n <= 50);

  for i := 1 to n do
  begin
    writeln('--- Data mahasiswa ke-', i, ' ---');
    write('NIM   : ');
    readln(data[i].nim);
    write('Nama  : ');
    readln(data[i].nama);
    write('Nilai : ');
    readln(data[i].nilai);
  end;

  total := 0;
  jumlahLulus := 0;
  idxTertinggi := 1;
  for i := 1 to n do
  begin
    total := total + data[i].nilai;
    if data[i].nilai >= 60 then
      jumlahLulus := jumlahLulus + 1;
    if data[i].nilai > data[idxTertinggi].nilai then
      idxTertinggi := i;
  end;
  rata := total / n;

  writeln;
  writeln('===== REKAP =====');
  writeln('Rata-rata nilai : ', rata:0:2);
  writeln('Jumlah lulus    : ', jumlahLulus);
  writeln('Nilai tertinggi : ', data[idxTertinggi].nama, ' (',
          data[idxTertinggi].nilai:0:2, ')');
end.
