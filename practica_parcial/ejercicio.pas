{necesita un sistema para procesar la informacion de ventas. de 
cada venta se conoce: dni del cleinte, codigo de sucursal edl (1 al 10), numero de factura y monto. 
a)implementar un modulo que lea informacion de las ventas (la lectura finaliza al ingresar dni 0 del cleinte) y retorno: 
i. una estructura eficiente de datos para la busqueda por dni de cliente. para cada 
dni debe almacenarse una lista de todas sus compras (numero de factura y monto).
ii. una estructura de datos que almacena la cantidad de ventas de cada sucursal
b) retornar un modulo que reciba la estructura generada en el insico a) i, un monto, un dni. el modulo debe 
retornar la cantidad de facturas cuyo monto es superior al monto ingresado para el dni ingresado
c)realizar un modulo recursivo que reciba la estructura generada en el inciso a) ii. y retorne el codigo de sucursal con mas cantidad}


program ejercicio;
const
	dimf=10;
type
	sub_cod=1..dimf;
	venta = record
		dni:integer;
		cod:sub_cod;
		numFac:integer;
		monto:real;
	end;
	compra = record
		numFac:integer;
		monto:real;
	end;
	
	lista=^nodoLista;
	nodoLista = record
		dato:compra;
		sig:lista;
	end;
	
	arbol = ^nodo;
	nodo = record
		dni:integer;
		compras:lista;
		HI:arbol;
		HD:arbol;
	end;
	vector = array[1..dimf] of integer;
	
procedure inicializarVector(var v:vector);
var
	i:integer;
begin
	for i:=1 to dimf do begin
		v[i]:=0;
	end
end;
	
procedure leerVenta(var v:venta);
begin
	writeln('escriba el dni del cliente: ');
	readln(v.dni);
	if v.dni <> 0 then begin
		writeln('escriba el codigo de sucursal: ');
		readln(v.cod);
		writeln('escriba el numero de factura: ');
		readln(v.numFac);
		writeln('escriba el monto: ');
		readln(v.monto);
	end	
end;

procedure cargarLista(var l:lista; c:compra);
var
	aux:lista;
begin
	new(aux);
	aux^.dato:=c;
	aux^.sig:=l;
	l:=aux;
end;

procedure cargarArbol(var a:arbol; v:venta);
var
	c:compra; aux:arbol;
begin
	if a = nil then begin
		new(aux);
		c.numFac:=v.numFac;
		c.monto:=v.monto;
		aux^.compras:=nil;
		cargarLista(aux^.compras,c);
		aux^.dni:=v.dni;
		aux^.HI:=nil;
		aux^.HD:=nil;
		a:=aux;
	end
	else if v.dni = a^.dni then begin
		c.numFac:=v.numFac;
		c.monto:=v.monto;
		cargarLista(a^.compras,c);
	end
	else if v.dni < a^.dni then cargarArbol(a^.HI,v)
	else if v.dni > a^.dni then cargarArbol(a^.HD,v)
end;

procedure crearVenta(var a:arbol; var v:vector);
var
	ven:venta;
begin
	leerVenta(ven);
	while ven.dni <> 0 do begin
		cargarArbol(a,ven);
		v[ven.cod]:=v[ven.cod] + 1;
		leerVenta(ven);
	end
end;

{b) retornar un modulo que reciba la estructura generada en el insico a) i, un monto, un dni. el modulo debe 
retornar la cantidad de facturas cuyo monto es superior al monto ingresado para el dni ingresado}
function contar(l:lista; m:real) : integer;
begin
	if l <> nil then begin
		if l^.dato.monto > m then contar:=1 + contar(l^.sig,m)
		else if l^.dato.monto < m then contar:=contar(l^.sig,m)
		else if l^.dato.monto < m then contar:=contar(l^.sig,m)
	end
end;

function contarFac(a:arbol; monto:real;dni:integer) : integer;
begin
	if a = nil then contarFac:=0
	else begin
		if dni = a^.dni then contarFac:=contar(a^.compras, monto)
		else if dni < a^.dni then contarFac:=contarFac(a^.HI,monto,dni)
		else if dni > a^.dni then contarFac:=contarFac(a^.HD,monto,dni)
	end
end;

{c)realizar un modulo recursivo que reciba la estructura generada en el inciso a) ii. y retorne el codigo de sucursal con mas cantidad}
function max(v:vector) : integer;
var
	i:integer; maxi:integer; maxCod:integer;
begin
	maxi:=v[1];
	maxCod:=1;
	for i:=2 to dimf do begin
		if v[i] > maxi then begin
			maxi:=v[i];
			maxCod:=i;
		end
	end
end;
procedure ordenar(var v:vector; diml:integer);
i,j,temp:integer;
begin
	for i:=2 to diml do begin
		temp:=v[i];
		j := i-1;
		while ((j >= 1) and (v[j]> temp)) de begin
			v[j+1]:=v[j];
			j:=j+1;
		end;
		v[j+1]:=temp;
	end;
end;

var
	v:vector; a:arbol; dni,resul:integer; monto:real; maxAct:integer;
begin
	a:=nil;
	inicializarVector(v);
	crearVenta(a,v);
	
	writeln('escriba un dni: ');
	readln(dni);
	writeln('escriba un monto: ');
	readln(monto);
	resul:=contarfac(a,monto,dni);
	writeln(resul);
	
	maxAct:=v[1];
	resul:=max(v,maxAct);
	writeln(resul);
end.
		
		
