program satu;
uses crt;

var
    n, i, h : integer;

begin
    clrscr;
    h:=0;
    repeat
        write('Masukkan n (1..20) : '); readln(n);
        if (n<1) or (n>20) then writeln('Input tidak valid, ulagi!'); 
    until (n>=1) and (n<=20);

    write('Deret Bilangan Genap : ');
    for i:=1 to n do 
    begin
        write(i*2);
        if i<n then write(' + ');
        h:=h+(i*2); 
    end;
    writeln(' = ', h);
    writeln;

    write('masukkan digit bilangan : '); readln(n);
    while n>0 do
    begin
        i:=n mod 10;
        h:=h*i;
    end;

    writeln('hasil kali setiap digit : ', h);
end.