program Soal2;
{ Array 1 Dimensi: input data, total, rata-rata, nilai maks/min }

const
  MAKS = 50;

var
  nilai: array[1..MAKS] of real;
  n, i: integer;
  total, rata, nilaiMaks, nilaiMin: real;

begin
  repeat
    write('Banyak data (1..', MAKS, '): ');
    readln(n);
  until (n >= 1) and (n <= MAKS);

  for i := 1 to n do
  begin
    write('Nilai ke-', i, ': ');
    readln(nilai[i]);
  end;

  total := 0;
  nilaiMaks := nilai[1];
  nilaiMin := nilai[1];
  for i := 1 to n do
  begin
    total := total + nilai[i];
    if nilai[i] > nilaiMaks then
      nilaiMaks := nilai[i];
    if nilai[i] < nilaiMin then
      nilaiMin := nilai[i];
  end;
  rata := total / n;

  writeln;
  writeln('Total          = ', total:0:2);
  writeln('Rata-rata      = ', rata:0:2);
  writeln('Nilai maksimum = ', nilaiMaks:0:2);
  writeln('Nilai minimum  = ', nilaiMin:0:2);
end.
