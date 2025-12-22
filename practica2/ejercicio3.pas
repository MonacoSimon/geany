{- Implementar un programa que invoque a los siguientes módulos.
a. Un módulo recursivo que retorne un vector de 20 números enteros “random” mayores a 300
y menores a 1550 (incluidos ambos).
b. Un módulo que reciba el vector generado en a) y lo retorne ordenado. (Utilizar lo realizado
en la práctica anterior)
c. Un módulo que realice una búsqueda dicotómica en el vector, utilizando el siguiente
encabezado:
Procedure busquedaDicotomica (v: vector; ini,fin: indice; dato:integer; var pos: indice);
Nota: El parámetro “pos” debe retornar la posición del dato o -1 si el dato no se encuentra
en el vector.}

program ejercicio3;
const
	dimf=20;
	base=300;
	tope=1550;
type
	indice=1..50;
	vector= array[1..dimf] of integer;

procedure generar_aleatorio (var v:vector; var diml:integer);
var 
	a :integer; 
	{i:integer;}
begin
	
	if diml <= dimf then begin
		a:=random(tope - base + 1) + base;
		v[diml]:=a;
		diml:=diml+1;
		generar_aleatorio(v,diml{+1});
	end;
	writeln(a);
end;
procedure ordenar_insercion(var v:vector; diml:integer);
var
	i,j,pos:integer;
	item:integer;
begin
	for i:=1 to diml - 1 do begin
		pos:=i;
		for j:=i +1 to diml do
			if(v[j]< v[pos]) then
				pos:=j;
		item:=v[pos];
		v[pos]:=v[i];
		v[i]:=item;
	end;
end;

{c. Un módulo que realice una búsqueda dicotómica en el vector, utilizando el siguiente
encabezado:
Procedure busquedaDicotomica (v: vector; ini,fin: indice; dato:integer; var pos: indice);
Nota: El parámetro “pos” debe retornar la posición del dato o -1 si el dato no se encuentra
en el vector.}
procedure busqueda_dicotomica_recursiva(v:vector; ini,fin:indice; dato:integer; var pos:integer{indice});
var
	medio:integer;
begin
	if (ini <= fin) then begin
		medio := (ini + fin) div 2;
		if dato = v[medio] then
			pos := medio
		else if dato < v[medio] then 
			busqueda_dicotomica_recursiva(v,ini,medio -1,dato,pos)
		else 
			busqueda_dicotomica_recursiva(v,medio + 1,fin,dato,pos)
	end;
		
end;

{
procedure busqueda_dicotomica_normal(v:vector; ini,fin:integer; dato:integer; var pos:integer);
var
	medio:integer;
begin
	pos := -1;
	while ((ini <= fin) and (pos = -1)) do begin
		medio := (ini + fin) div 2;
		if dato = v[medio] then
			pos := medio
		else if dato < v[medio] then
			fin:= medio -1
		else
			ini:= medio +1;
	end;
		
end;
}
var
	v:vector; diml:integer; ini,fin, pos,num_buscar:integer;
begin
	pos:=-1;
	diml:=1;
	randomize;
	generar_aleatorio(v,diml);
	ordenar_insercion(v, diml);
	ini:=1;
	fin:=diml;
	writeln('escriba un numero a buscar: ');
	readln(num_buscar);
	{busqueda_dicotomica_normal(v,ini,fin,num_buscar,pos);}
	
	pos:=-1;
	busqueda_dicotomica_recursiva(v,ini,fin,num_buscar,pos);
	if pos = -1 then
		writeln('numero no encontrado')
	else
		writeln('numero ', num_buscar, ' encontrado en la pos ', pos);
end.
