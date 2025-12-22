{program factorial;
procedure factorial(num:integer; var fac:integer);
var
	i:integer;
begin
	fac:=1;
	for i:=num downto 1 do begin
		fac:=fac * i;
	end;
end;
var
	num,fac:integer;
begin
	writeln('ingrese un numero');
	readln(num);
	factorial(num,fac);
	writeln(fac);
end.
}

program ejemplo;

type
	lista=^nodo;
	nodo = record
		dato:integer;
		sig:lista;
	end;
procedure crearNodo(num:integer; var l:lista);
var
	aux:lista;
begin
	new(aux);
	aux^.dato:=num;
	aux^.sig:=l;
	l:=aux;
end;
procedure cargarLista(var l:lista);
var
	n:integer;
begin
	writeln('escriba un numero: ');
	readln(n);
	while(n <> 0)do begin
		crearNodo(n,l);
		writeln('escriba un numero: ');
		readln(n);
	end;
end;
procedure mostrarLista(l:lista);

begin
	while(l <> nil)do begin
		writeln(l^.dato);
		l:=l^.sig;
	end;
end;
procedure mostrarListaRecursivo ( l:lista);
begin
	if(l <> nil)then begin
		writeln(l^.dato);
		l:=l^.sig;
		mostrarListaRecursivo(l);
	end
	else begin
		writeln('se perdio');
	end;
end;
procedure mostrarListaRecursivo1 ( l:lista);
begin
	if(l <> nil)then begin
		l:=l^.sig;
		mostrarListaRecursivo1(l);
		writeln(l^.dato);
	end;
end;
procedure factorial(n:integer;var fac:integer);
var
	i:integer;
begin
	fac:=1;
	for i:=n downto 1 do begin
		
	end;
end;
var
	l:lista;
begin
	l:=nil;
	cargarLista(l);
	{mostrarLista(l);}
	{mostrarListaRecursivo(l);}
	{mostrarListaRecursivo1(l);}
end.
