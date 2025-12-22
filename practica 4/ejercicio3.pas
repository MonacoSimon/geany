{3. Implementar un programa modularizado para una librería. Implementar módulos para:
a. Almacenar los productos vendidos en una estructura eficiente para la búsqueda por
código de producto. De cada producto deben quedar almacenados su código, la
cantidad total de unidades vendidas y el monto total. De cada venta se lee código de
venta, código del producto vendido, cantidad de unidades vendidas y precio unitario. El
ingreso de las ventas finaliza cuando se lee el código de venta -1.
b. Imprimir el contenido del árbol ordenado por código de producto.
c. Retornar el código de producto con mayor cantidad de unidades vendidas.
d. Retornar la cantidad de códigos que existen en el árbol que son menores que un valor
que se recibe como parámetro.
e. Retornar el monto total entre todos los códigos de productos comprendidos entre dos
valores recibidos (sin incluir) como parámetros}

program ejercicio3;
type
	producto=record
		codigo_producto:integer;
		cant_unidades_vendidas:integer;
		monto:real;
	end;
	arbol=^nodo;
	nodo = record
		dato:producto;
		HI:arbol;
		HD:arbol;
	end;

procedure agregar(var a:arbol; p:producto; cod_produc:integer);
begin
	if(a = nil) then begin
		new(a);
		a^.dato:= p;
		a^.dato.codigo_producto:=cod_produc;
		a^.HD:=nil;
		a^.HI:=nil;
	end
	else if a^.dato.codigo_producto = cod_produc then begin
		a^.dato.cant_unidades_vendidas:=a^.dato.cant_unidades_vendidas + p.cant_unidades_vendidas;
		a^.dato.monto:=p.monto + a^.dato.monto;
	end
	else if (cod_produc <= a^.dato.codigo_producto) then agregar(a^.HI,p,cod_produc)
	else
		agregar(a^.HD,p,cod_produc)
end;

procedure pedirVenta(var a:arbol);
var
	codigoVenta,codigo_produc:integer; p:producto;
begin
	writeln('escriba el codigo de venta: ');
	readln(codigoVenta);
	while(codigoVenta <> -1) do begin
		writeln('escriba el codigo del producto: ');
		readln(codigo_produc);
		writeln('escriba la cantidad de productos vendida: ');
		readln(p.cant_unidades_vendidas);
		writeln('escriba el monto total de los productos comprados: ');
		readln(p.monto);
		
		agregar(a,p,codigo_produc);
		
		writeln('escriba el codigo de venta: ');
		readln(codigoVenta);
	end;
end;

procedure imprimir(a:arbol);
begin
	if a <> nil then begin
		imprimir(a^.HI);
		writeln(a^.dato.codigo_producto, ' ', a^.dato.cant_unidades_vendidas);
		imprimir(a^.HD);
	end
end;

procedure buscar_mayor(a:arbol;var cod_producto_mayor:integer;var cant_unidad:integer);
begin
	if a <> nil then begin
		buscar_mayor(a^.HI,cod_producto_mayor,cant_unidad);
		if (a^.dato.cant_unidades_vendidas > cant_unidad) then begin
			cant_unidad:=a^.dato.cant_unidades_vendidas;
			cod_producto_mayor := a^.dato.codigo_producto;
		end;
		buscar_mayor(a^.HD,cod_producto_mayor,cant_unidad);
	end;
end;

var
	a:arbol; cod_producto_mayor,cant_unidad:integer;
begin
	a:=nil;
	pedirVenta(a);
	imprimir(a);
	cant_unidad:=-1;
	cod_producto_mayor:=-1;
	buscar_mayor(a,cod_producto_mayor,cant_unidad);
	writeln('El producto con más unidades vendidas es: ', cod_producto_mayor,' con ', cant_unidad, ' unidades.');
end.
