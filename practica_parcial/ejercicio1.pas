program ejercicio;
type 
	arbol = ^nodo;
	nodo = record
		dato:integer;
		HI:arbol;
		HD:arbol;
	end;
	
procedure agregar_arbol(var a:arbol; b:integer);
begin
	if (a = nil) then begin 
		new(a);
		a^.dato:=b;
		a^.HD:=nil;
		a^.HI:=nil;
	end
	else if (b <= a^.dato) then
		agregar_arbol(a^.HI,b)
	else
		agregar_arbol(a^.HD,b)
end;

procedure imprimir_in_orden(a:arbol);
begin
	if a <> nil then begin
		imprimir_in_orden(a^.HI);
		writeln(a^.dato);
		imprimir_in_orden(a^.HD);
	end;
end;

function buscar(a:arbol; buscado:integer): boolean;
begin
	if(a = nil) then buscar:=false
	else if (a^.dato = buscado) then buscar:=true
	else if(buscado < a^.dato) then buscar:=buscar(a^.HI, buscado)
	else
		buscar:=buscar(a^.HD,buscado)
		
end;

function minim(a:arbol): integer;
begin
	if(a^.HI = nil) then minim:=a^.dato
	else minim:=minim(a^.HI)
end;

function maxim(a:arbol): integer;
begin
	if(a^.HD = nil) then maxim:=a^.dato
	else maxim:=maxim(a^.HD)
end;

var
	a:arbol; b:integer; buscado:integer; resul:boolean; minimo:integer; maximo:integer;
begin
	a := nil;
	writeln('escriba un numero: ');
	readln(b);
	while(b <> 0) do begin
		agregar_arbol(a,b);
		writeln('escriba un numero: ');
		readln(b)
	end;
	imprimir_in_orden(a);
	writeln('escriba un numero a buscar: ');
	readln(buscado);
	resul:=buscar(a,buscado);
	writeln(resul);
	minimo:= minim(a);
	writeln('el menor numero es: ', minimo);
	maximo:=maxim(a);
	writeln('el mayor numero es: ', maximo);
end.
