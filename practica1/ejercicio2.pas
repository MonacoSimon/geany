program repaso;
const
	dimf=9;
type 
	num=0..dimf;
	registro_prueba= array [1..dimf] of integer;
procedure cargar_vector(var v:registro_prueba; var diml:integer);
var
	numero:integer;
begin
	while diml<dimf do begin
		writeln('escriba un numero: ');
		readln(numero);
		v[diml]:= numero;
		readln(numero);
	end;
end;
var 
	v:registro_prueba; i:integer; diml:integer;
begin
	diml:=0;
	cargar_vector(v, diml);
	for i:=1 to diml do begin
		writeln(v[i]);
	end;
end.
