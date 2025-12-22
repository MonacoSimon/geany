{Escribir un programa que:
a. Implemente un módulo recursivo que genere y retorne una lista de números enteros
“random” en el rango 100-200. Finalizar con el número 100.
b. Un módulo recursivo que reciba la lista generada en a) e imprima los valores de la lista en el
mismo orden que están almacenados.
c. Implemente un módulo recursivo que reciba la lista generada en a) e imprima los valores de
la lista en orden inverso al que están almacenados.
d. Implemente un módulo recursivo que reciba la lista generada en a) y devuelva el mínimo
valor de la lista.
e. Implemente un módulo recursivo que reciba la lista generada en a) y un valor y devuelva
verdadero si dicho valor se encuentra en la lista o falso en caso contrario.
}
program ejercicio2.pas;
type
	lista=^nodo;
	nodo=record
		dato:integer;
		sig:lista;
	end;
procedure crearNodo(var l:lista; n:integer);
var
	aux:lista;
begin
	new(aux);
	aux^.dato:=n;
	aux^.sig:=l;
	l:=aux;
end;

procedure crear_numero_aleatorio;
var
	ale:integer;
begin
	randomize;
	ale:=random(100);
	writeln(ale);
end;
procedure crear_numero_aleatorio1(n:integer;b:integer; var l:lista);
var
	a:integer; 
begin
	
	a:=random(b-n+1)+n;
	crearNodo(l,a);
	while a <> 100 do begin
		a:=random(b-n+1)+n;
		crearNodo(l,a);
	end;
end;

procedure MostrarLista(l:Lista);
begin
	while l<>nil do begin
		writeln(l^.dato);
		l:=l^.sig;
	end;
end;

procedure MostrarLista_recursivo(l:lista);
begin
	if l<>nil then begin
		writeln(l^.dato);
		l:=l^.sig;
		MostrarLista_recursivo(l);
	end;
end;

{c. Implemente un módulo recursivo que reciba la lista generada en a) e imprima los valores de
la lista en orden inverso al que están almacenados.}
procedure MostrarLista_recursivo_inverso(l:lista);
begin
	if l<>nil then begin
		MostrarLista_recursivo_inverso(l^.sig);
		writeln(l^.dato);
	end;
end;
{d. Implemente un módulo recursivo que reciba la lista generada en a) y devuelva el mínimo
valor de la lista.}
function menor(l:lista):integer;
var
	men:integer; resul:integer;
begin
	if l = nil then 
		men := 9999
	else
	begin
		resul:=menor(l^.sig);
		men:=l^.dato;
		if resul < men then
			men:=resul;
	end;
	menor:=men;
end;

{e. Implemente un módulo recursivo que reciba la lista generada en a) y un valor y devuelva
verdadero si dicho valor se encuentra en la lista o falso en caso contrario.
}
function encontrar(l:lista; c:integer): boolean;
begin
	if l = nil then 
		encontrar:=false
	else if l^.dato = c then
		encontrar:=true
	else
		encontrar(l^.sig, c);
end;

var
	n,b,menr,c:integer; l:lista; encontrado:boolean;
begin
	l:=nil;
	randomize;
	{crear_numero_aleatorio;}
	{writeln('escriba la base del rango: ');
	readln(n);
	writeln('escriba el tope del rango: ');
	readln(b);}
	n:=100;
	b:=200;
	crear_numero_aleatorio1(n,b,l);
	{MostrarLista(l);}
	{MostrarLista_recursivo(l);}
	MostrarLista_recursivo_inverso(l);
	menr:=menor(l);
	writeln('el minimo es: ', menr);
	writeln;
	writeln('escriba un numero a encontrar: ');
	readln(c);
	encontrado:=encontrar(l,c);
	writeln(encontrado);
	
end.
