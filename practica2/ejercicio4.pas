{
Desafío…
4.- Realizar un programa que lea números y que utilice un módulo recursivo que escriba el
equivalente en binario de un número decimal. El programa termina cuando el usuario ingresa
el número 0 (cero).
Ayuda: Analizando las posibilidades encontramos que: Binario (N) es N si el valor es menor a 2.
¿Cómo obtenemos los dígitos que componen al número? ¿Cómo achicamos el número para la
próxima llamada recursiva? Ejemplo: si se ingresa 23, el programa debe mostrar: 10111
}
program ejercicio4;
type
	lista=^nodo;
	nodo = record
		dato:integer;
		sig:lista;
	end;

procedure agregar_al_final(var l: lista; a: integer);
var
    aux, act: lista;
begin
    new(aux);
    aux^.dato := a;
    aux^.sig := nil;
    if l = nil then
        l := aux
    else
    begin
        act := l;
        while act^.sig <> nil do
            act := act^.sig;
        act^.sig := aux;
    end;
end;

procedure mostrar_lista(l:lista);
begin
	if l <> nil then begin
		writeln(l^.dato);
		mostrar_lista(l^.sig)
	end;
end;

procedure convertir_binario( a:integer; var l:lista);
var 
	coci,res:integer;
begin
	if a < 2 then
		agregar_al_final(l,a)
	else
	begin
		coci:= a div 2;
		res:= a mod 2;
		convertir_binario(coci,l);
		agregar_al_final(l,res);
	end;
end;


var
	a:integer; l:lista; 
begin
	l:=nil;
	writeln('escriba un numero: ');
	readln(a);
	while a <> 0 do begin
		convertir_binario(a,l);
		mostrar_lista(l);
		writeln('escriba un numero: ');
		readln(a);
	end;
end.
