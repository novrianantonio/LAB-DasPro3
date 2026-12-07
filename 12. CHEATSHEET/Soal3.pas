program Soal3;
{ Subprogram: function dan procedure.
  Logika perhitungan ada di subprogram; main program hanya memanggil. }

var
  p, l: real;
  bil: integer;

function Luas(p, l: real): real;
begin
  Luas := p * l;
end;

function Keliling(p, l: real): real;
begin
  Keliling := 2 * (p + l);
end;

function IsPrima(n: integer): boolean;
var
  i: integer;
begin
  IsPrima := n >= 2;
  for i := 2 to trunc(sqrt(n)) do
    if n mod i = 0 then
      IsPrima := false;
end;

procedure Garis;
begin
  writeln('--------------------------------');
end;

procedure TampilkanPersegiPanjang(p, l: real);
begin
  Garis;
  writeln('Panjang  = ', p:0:2);
  writeln('Lebar    = ', l:0:2);
  writeln('Luas     = ', Luas(p, l):0:2);
  writeln('Keliling = ', Keliling(p, l):0:2);
  Garis;
end;

procedure CekPrima(n: integer);
begin
  if IsPrima(n) then
    writeln(n, ' adalah bilangan prima')
  else
    writeln(n, ' bukan bilangan prima');
end;

begin
  write('Masukkan panjang: ');
  readln(p);
  write('Masukkan lebar  : ');
  readln(l);
  TampilkanPersegiPanjang(p, l);

  write('Masukkan bilangan: ');
  readln(bil);
  CekPrima(bil);
end.
