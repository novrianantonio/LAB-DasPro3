program Soal1;
{ Perulangan & Validasi Input: repeat-until, for, while }

var
  n, i, bil, total, angka, temp, jumlahDigit: integer;

begin
  { 1. Validasi input dengan repeat-until }
  repeat
    write('Masukkan jumlah suku (1..10): ');
    readln(n);
    if (n < 1) or (n > 10) then
      writeln('Input tidak valid, coba lagi.');
  until (n >= 1) and (n <= 10);

  { 2. Pola deret bilangan ganjil dengan for }
  writeln;
  writeln('Deret bilangan ganjil:');
  total := 0;
  for i := 1 to n do
  begin
    bil := 2 * i - 1;
    write(bil);
    if i < n then
      write(' + ');
    total := total + bil;
  end;
  writeln(' = ', total);

  { 3. Jumlah digit dengan while }
  writeln;
  write('Masukkan bilangan bulat positif: ');
  readln(angka);
  temp := angka;
  jumlahDigit := 0;
  while temp > 0 do
  begin
    jumlahDigit := jumlahDigit + (temp mod 10);
    temp := temp div 10;
  end;
  writeln('Jumlah digit dari ', angka, ' = ', jumlahDigit);
end.
