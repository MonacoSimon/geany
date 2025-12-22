
program ehemplo1;
const
	corte=1000;
type
	sub_codigo=1..corte;
	cliente = record
		codigo:sub_codigo;
		email:string;
		cant_correos_sin_leer:integer;
	end;
	arbol=^nodo;
	nodo = record
		dato:cliente;
		HI:arbol;
		HD:arbol;
	end;

procedure leer_cliente(var p:cliente);
begin
	writeln('escriba el codigo de cliente: ');
	readln(p.codigo);
	writeln('escriba la direccion de email del cliente: ');
	readln(p.email);
	writeln('escriba la cantidad de correos sin leer: ');
	readln(p.cant_correos_sin_leer);
end;

procedure cargar_arbol(var a:arbol; p:cliente);
var
	aux:arbol;
begin
	if a = nil then begin
		new(aux);
		aux^.dato:=p;
		aux^.HI:=nil;
		aux^.HD:=nil;
		a:=aux;
	end
	else if (p.codigo > a^.dato.codigo) then 
		cargar_arbol(a^.HD,p)
	else
		cargar_arbol(a^.HI,p)
end;

procedure almacenar_cliente(var a:arbol;var p:cliente);
begin
	repeat
		leer_cliente(p);
		cargar_arbol(a,p);
	until(p.codigo = 1000);
end;

procedure imprimir_inorden(a:arbol);
begin
	if a <> nil then begin
		imprimir_inorden(a^.HD);
		writeln(a^.dato.codigo);
		imprimir_inorden(a^.HI);
	end;
end;

function buscar(a:arbol;cod:integer): integer;
begin
	if a = nil then buscar:=-1
	else if(a^.dato.codigo = cod) then buscar:=a^.dato.cant_correos_sin_leer
	else if (cod < a^.dato.codigo) then buscar:=buscar(a^.HI,cod)
	else
		buscar:=buscar(a^.HD,cod)
end;

function buscar_dir(a:arbol; dir:string): boolean;
var
	existe:boolean;
begin
	if (a = nil) then buscar_dir:=false
	else begin
		if a^.dato.email = dir then buscar_dir:=true
		else begin
			existe:=buscar_dir(a^.HI,dir);
			if not existe then
				buscar_dir := buscar_dir(a^.HD,dir);
		end
	end;
		
end;

var
	a:arbol; p:cliente; codigo_buscar:integer; resul:integer; dir_correo:string; resul_correo:boolean;
begin
	resul:=-1;
	almacenar_cliente(a,p);
	writeln('escriba un codigo de cliente a buscar: ');
	readln(codigo_buscar);
	resul:=buscar(a,codigo_buscar);
	if resul <> -1 then begin
		writeln('codigo encontrado');
		writeln(resul);
	end
	else 
		writeln('codigo no encontrado');
	writeln('escriba un correo de cliente a buscar: ');
	readln(dir_correo);
	resul_correo:=buscar_dir(a,dir_correo);
	writeln(resul_correo);
	imprimir_inorden(a);
end.
