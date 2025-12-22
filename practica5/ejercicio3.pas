{PlayStation Store requiere procesar las compras realizadas por sus clientes durante el año
2023.
a) Implementar un módulo que lea compras de videojuegos. De cada compra se lee
código del videojuego, código de cliente y mes. La lectura finaliza con el código de
cliente 0. Se sugiere utilizar el módulo leerCompra(). El módulo debe retornar un árbol
binario de búsqueda ordenado por código de videojuego. En el árbol, para cada código
de videojuego debe almacenarse una lista con código de cliente y mes perteneciente a
cada compra.
b) Implementar un módulo que reciba el árbol generado en a) y un código de videojuego.
El módulo debe retornar la lista de las compras de ese videojuego.
c) Implementar un módulo recursivo que reciba la lista generada en b) y un mes. El
módulo debe retorne la cantidad de clientes que compraron en el mes ingresado}
program ejercicio;
const
	corte=12;
type 
	sub_mes=1..corte;
	datosCompra = record
		mes:sub_mes;
		codCLiente:integer;
	end;
	lista = ^nodo;
	nodo = record
		dato:datosCompra;
		sig:lista;
	end;
	compra_videojuego = record
		compras:lista;
		cod_juego:integer;
	end;
	arbol = ^nodo_arbol;
	nodo_arbol = record
		dato:compra_videojuego;
		HI:arbol;
		HD:arbol;
	end;

procedure leerCompra(var d:datosCompra;var cod:integer);
begin
		writeln('escriba un codigo de video juego: ');
		readln(cod);
		if cod <> 0 then begin
			d.codCliente:=1 + random(101);
			d.mes:=1;
		end
end;

procedure crearLista(var l:lista;d:datosCompra);
var
	aux:lista;
begin
	new(aux);
	aux^.dato:=d;
	aux^.sig:=l;
	l:=aux;
end;

procedure cargarArbol(var a:arbol;cod:integer;d:datosCompra);
var
	aux:arbol;
begin
	if a = nil then begin
		new(aux);
		aux^.dato.cod_juego:=cod;
		aux^.dato.compras:=nil;
		crearLista(aux^.dato.compras, d);
		aux^.HI:=nil;
		aux^.HD:=nil;
		a:=aux;
	end
	else if a^.dato.cod_juego > cod then cargarArbol(a^.HI,cod,d)
	else if a^.dato.cod_juego < cod then cargarArbol(a^.HD,cod,d)
	else if a^.dato.cod_juego = cod then crearLista(a^.dato.compras, d)
end;

procedure imprimir(a:arbol);
begin
	if a <> nil then begin
		imprimir(a^.HI);
		writeln(a^.dato.cod_juego);
		imprimir(a^.HD);
	end
end;

{b) Implementar un módulo que reciba el árbol generado en a) y un código de videojuego.
El módulo debe retornar la lista de las compras de ese videojuego.}

function creaNuevaLista(a:arbol;cod:integer) : lista;
begin
	if a = nil then creaNuevaLista:=nil
	else begin
		if cod = a^.dato.cod_juego then creaNuevaLista:=a^.dato.compras
		else if cod < a^.dato.cod_juego then creaNuevaLista:=creaNuevaLista(a^.HI,cod)
		else
			creaNuevaLista:=creaNuevaLista(a^.HD,cod)
	end
end;

{c) Implementar un módulo recursivo que reciba la lista generada en b) y un mes. El
módulo debe retorne la cantidad de clientes que compraron en el mes ingresado}
function contar(l:lista; m:sub_mes) : integer;
begin
	if l = nil then contar:=0
	else if m = l^.dato.mes then  
		contar:=1 + contar(l^.sig,m)
	else 
		contar:=contar(l^.sig,m)
end;

function max(a:arbol) : integer;
begin
	if a^.HD = nil then
		max:=a^.dato.cod_juego
	else
		max:=max(a^.HD)
end;

var
	a:arbol; cod:integer; d:datosCompra; lNueva:lista; mes:sub_mes;
begin
	randomize;
	a:=nil;
	lNueva:=nil;
	leerCompra(d,cod);
	while cod <> 0 do begin
		cargarArbol(a,cod,d);
		leerCompra(d,cod);
	end;
	imprimir(a);
	writeln('escriba un codigo de juego a buscar: ');
	readln(cod);
	lNueva:=creaNuevaLista(a,cod);
	writeln('escriba un mes: ');
	readln(mes);
	cod:=contar(lNueva,mes);
	writeln(cod);
	cod:=max(a);
	writeln(cod);
end.
		
	
	 
