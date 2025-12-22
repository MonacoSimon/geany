{El administrador de un edificio de oficinas tiene la información del pago de las expensas
de dichas oficinas. Implementar un programa con:
a) Un módulo que retorne un vector, sin orden, con a lo sumo las 300 oficinas que
administra. Se deben cargar, para cada oficina, el código de identificación, DNI del
propietario y valor de la expensa. La lectura finaliza cuando llega el código de
identificación 0.
b) Un módulo que reciba el vector retornado en a) y retorne dicho vector ordenado por
código de identificación de la oficina. Ordenar el vector aplicando uno de los métodos
vistos en la cursada.
c) Un módulo que realice una búsqueda dicotómica. Este módulo debe recibir el vector
generado en b) y un código de identificación de oficina. En caso de encontrarlo, debe
retornar la posición del vector donde se encuentra y en caso contrario debe retornar 0.
Luego el programa debe informar el DNI del propietario o un cartel indicando que no
se encontró la oficina.
d) Un módulo recursivo que retorne el monto total acumulado de las expensa}

program ejercicio1;
const
	dimf=5;
type
	oficina = record
		cod_identificacion : integer;
		dni:integer;
		valor:real;
	end;
	vector = array[1..dimf] of oficina;

{a) Un módulo que retorne un vector, sin orden, con a lo sumo las 300 oficinas que
administra. Se deben cargar, para cada oficina, el código de identificación, DNI del
propietario y valor de la expensa. La lectura finaliza cuando llega el código de
identificación 0.}

procedure leerOficina(var o:oficina);
begin
	{writeln('escriba el codigo de identificacion: ');
	readln(o.cod_identificacion);}
	o.cod_identificacion:=1000 + random(9001);
	o.dni:= 1000 + random(9000);
	o.valor:=1000 + random(9000);
end;

procedure cargarVector(var v:vector;var diml:integer);
var
	o:oficina; 
begin
	leerOficina(o);
	while ((diml < dimf) and (o.cod_identificacion <> 0)) do begin
		diml:=diml+1;
		v[diml]:=o;
		leerOficina(o);
	end
end;

{b) Un módulo que reciba el vector retornado en a) y retorne dicho vector ordenado por
código de identificación de la oficina. Ordenar el vector aplicando uno de los métodos
vistos en la cursada.}

procedure ordenarVector(var v:vector;diml:integer);
var
	i,j,pos :integer; item:oficina;
begin
	for i:=1 to diml - 1 do begin
		pos:=i;
		for j:= i+1 to diml do
			if v[j].cod_identificacion < v[pos].cod_identificacion then pos:=j;
		item:=v[pos];
		v[pos]:=v[i];
		v[i]:=item;
	end;
end;

procedure imprimir(v:vector;diml:integer);
var
	i:integer;
begin
	for i:=1 to diml do
		writeln(v[i].cod_identificacion);
end;

procedure imprimir_seleccion(var v:vector; diml:integer);
var
	i,j:integer; actual:oficina;
begin
	for i:=2 to diml do begin
		actual:=v[i];
		j:=i-1;
		while ((j < 0) and (v[j].cod_identificacion > actual.cod_identificacion)) do begin
			v[j+1]:=v[j];
			j:=j-1;
		end;
		v[j+1]:=actual;
	end;
end;

{c) Un módulo que realice una búsqueda dicotómica. Este módulo debe recibir el vector
generado en b) y un código de identificación de oficina. En caso de encontrarlo, debe
retornar la posición del vector donde se encuentra y en caso contrario debe retornar 0.
Luego el programa debe informar el DNI del propietario o un cartel indicando que no
se encontró la oficina.}
function busqueda_dicotomica(v:vector;ini,fin:integer; cod:integer) : integer;
var
	medio:integer;
begin
	if ini > fin then
		busqueda_dicotomica:=0
	else begin
		medio:= (INI + FIN) DIV 2;
		if v[medio].cod_identificacion = cod then busqueda_dicotomica:=medio
		else if cod < v[medio].cod_identificacion then busqueda_dicotomica:=busqueda_dicotomica(v,ini,medio - 1,cod)
		else
			busqueda_dicotomica:=busqueda_dicotomica(v,medio + 1,fin,cod)
	end;
end;
function sumar(v:vector;diml:integer) : integer;
var
	i:integer;
begin
	
end;

var
	v:vector; diml:integer; ini,fin:integer; resul:integer; cod:integer;
begin
	randomize;
	diml:=0;
	cargarVector(v,diml);
	imprimir(v,diml);
	writeln();
	ordenarVector(v,diml);
	imprimir(v,diml);
	ini:=1;
	fin:=diml;
	writeln('escriba el codigo a buscar: ');
	readln(cod);
	resul:=busqueda_dicotomica(v,ini,fin,cod);
	writeln(resul);
	resul:=sumar(v,diml);
end.
