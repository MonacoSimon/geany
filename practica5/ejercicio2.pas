{Una agencia dedicada a la venta de autos ha organizado su stock y, tiene la información de
los autos en venta. Implementar un programa que:
a) Genere la información de los autos (patente, año de fabricación (2015..2024), marca,
color y modelo, finalizando con marca ‘MMM’) y los almacene en dos estructuras de
datos:
i. Una estructura eficiente para la búsqueda por patente.
ii. Una estructura eficiente para la búsqueda por marca. Para cada marca se deben
almacenar juntas las patentes y colores de los autos pertenecientes a ella.
b) Invoque a un módulo que reciba la estructura generado en a) i y una marca y retorne la
cantidad de autos de dicha marca que posee la agencia.
c) Invoque a un módulo que reciba la estructura generado en a) ii y una marca y retorne
la cantidad de autos de dicha marca que posee la agencia.
d) Invoque a un módulo que reciba el árbol generado en a) i y retorne una estructura con
la información de los autos agrupados por año de fabricación.
e) Invoque a un módulo que reciba el árbol generado en a) i y una patente y devuelva el
modelo del auto con dicha patente.
f) Invoque a un módulo que reciba el árbol generado en a) ii y una patente y devuelva el
color del auto con dicha patente.}
program ejercicio2;
type
	{sub_anio=2015..2024;
	auto = record
		patente:integer;
		anio:sub_anio;
		marca:string;
		color:string;
		modelo:string;
	end;}
	{arbol = ^nodo;
	nodo = record
		dato:auto;
		HI:arbol;
		HD:arbol;
	end;}
	
	sub_auto = record
		patente:integer;
		color:string;
	end;
	
	lista = ^nodo_lista;
	nodo_lista = record
		dato:sub_auto;
		sig:lista;
	end;
	
	auto = record
		marca:string;
		autos:lista;
	end;
	
	arbol = ^nodo;
	nodo = record
		dato:auto;
		HI:arbol;
		HD:arbol;
	end;
	
{procedure leerAuto(var a:auto);
begin
	writeln('escriba la marca: ');
	readln(a.marca);
	if (a.marca <> 'mmm') then begin
		a.patente:=1000 + random(1001);
		a.anio:=2015 + random(10);
		writeln('escriba el color: ');
		readln(a.color);
		writeln('escriba el modelo: ');
		readln(a.modelo);
	end
end;}

procedure leerAuto(var a:sub_auto);
begin
	a.patente:=1000 + random(1001);
	writeln('escriba el color: ');
	readln(a.color);
end;


{procedure cargar(var a:arbol;aut:auto);
var
	aux:arbol;
begin
	if a = nil then begin
		new(aux);
		aux^.dato:=aut;
		aux^.HI:=nil;
		aux^.HD:=nil;
		a:=aux;
	end
	else begin
		if a^.dato.patente > aut.patente then cargar(a^.HI,aut)
		else
			cargar(a^.HD,aut)
	end
end;}

procedure cargarLista(var l:Lista; a:sub_auto);
var
	aux:lista;
begin
	new(aux);
	aux^.dato:=a;
	aux^.sig:=l;
	l:=aux;
end;

procedure cargar(var a:arbol;aut:sub_auto; marca:string);
var
	aux:arbol;
begin
	if a = nil then begin
		new(aux);
		aux^.dato.marca:=marca;
		aux^.dato.autos :=nil;
		cargarLista(aux^.dato.autos,aut);
		aux^.HI:=nil;
		aux^.HD:=nil;
		a:=aux;
	end
	else begin
		if a^.dato.marca > marca then cargar(a^.HI,aut,marca)
		else if a^.dato.marca < marca then cargar(a^.HD,aut,marca)
		else
			cargarLista(aux^.dato.autos,aut);
	end
end;

procedure imprimir(a:arbol);
begin
	if a <> nil then begin
		imprimir(a^.HI);
		writeln(a^.dato.marca);
		imprimir(a^.HD);
	end
end;

{b) Invoque a un módulo que reciba la estructura generado en a) i y una marca y retorne la
cantidad de autos de dicha marca que posee la agencia.}

function recorrerLista(l:Lista): integer;
begin
	recorrerLista:=0;
	while l <> nil do begin
		recorrerLista:=recorrerLista+1;
		l:=l^.sig;
	end
end;

function contar(a:arbol;m:string): integer;
begin
	if a = nil then
		contar:=0
	else if a^.dato.marca = m then
		contar:=recorrerLista(a^.dato.autos)
	else if a^.dato.marca < m then
		contar:=contar(a^.HI,m)
	else
		contar:=contar(a^.HD,m)
end;


var
	a:arbol; aut:sub_auto; marca:string; resul:integer;
begin
	resul:=0;
	a:=nil;
	writeln('escriba la marca: ');
	readln(marca);
	while(marca <> 'mmm') do begin
		leerAuto(aut);
		cargar(a,aut,marca);
		writeln('escriba la marca: ');
		readln(marca);
	end;
	imprimir(a);
	writeln('escriba la marca a buscar: ');
	readln(marca);
	resul:=contar(a,marca);
	writeln(resul);
	
end.
