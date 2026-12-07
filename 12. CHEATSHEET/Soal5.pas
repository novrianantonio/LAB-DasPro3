program Soal5;
{ Menu Interaktif: perulangan menu repeat-until dan percabangan case-of }

var
  pilihan: integer;
  a, b, hasil: real;

begin
  repeat
    writeln;
    writeln('===== MENU KALKULATOR =====');
    writeln('1. Penjumlahan');
    writeln('2. Pengurangan');
    writeln('3. Perkalian');
    writeln('4. Pembagian');
    writeln('0. Keluar');
    write('Pilih menu: ');
    readln(pilihan);

    case pilihan of
      1:
        begin
          write('Bilangan pertama: ');
          readln(a);
          write('Bilangan kedua  : ');
          readln(b);
          hasil := a + b;
          writeln('Hasil = ', hasil:0:2);
        end;
      2:
        begin
          write('Bilangan pertama: ');
          readln(a);
          write('Bilangan kedua  : ');
          readln(b);
          hasil := a - b;
          writeln('Hasil = ', hasil:0:2);
        end;
      3:
        begin
          write('Bilangan pertama: ');
          readln(a);
          write('Bilangan kedua  : ');
          readln(b);
          hasil := a * b;
          writeln('Hasil = ', hasil:0:2);
        end;
      4:
        begin
          write('Bilangan pertama: ');
          readln(a);
          write('Bilangan kedua  : ');
          readln(b);
          if b = 0 then
            writeln('Error: pembagian dengan nol tidak diizinkan')
          else
          begin
            hasil := a / b;
            writeln('Hasil = ', hasil:0:2);
          end;
        end;
      0:
        writeln('Terima kasih, program selesai.');
    else
      writeln('Pilihan tidak tersedia!');
    end;
  until pilihan = 0;
end.
