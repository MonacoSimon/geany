program ejercicio2;
const
	corte=1000;
type
	mensaje = record
		dir_emisor:string;
		fecha:string;
		asunto:string;
		texto:string;
		leido:boolean;
	end;
	
	lista=^nodo_lista;
	
	nodo_lista = record
		dato:mensaje;
		sig:lista;
	end;
	
	sub_codigo=1..corte;
	
	cliente = record
		codigo:sub_codigo;
		dir_email:string;
	end;
	
	mensajeLeido = record
		msj:mensaje;
		cli:cliente;
	end;
	
	datoCliente = record
		cli:cliente;
		mensajes:lista;
	end;
	
	arbol=^nodo;
	nodo = record
		dato:datoCliente;
		HI:arbol;
		HD:arbol;
	end;
	
procedure leerMensaje(var m:mensajeLeido);
var 
	i:integer;
begin
	writeln('escriba el codigo del cliente: ');
	readln(m.cli.codigo);
	writeln('escriba la dir de email: ');
	readln(m.cli.dir_email);
	writeln('escriba la direccion del emisor: ');
	readln(m.msj.dir_emisor);
	writeln('escriba la fecha: ');
	readln(m.msj.fecha);
	writeln('escriba el asunto: ');
	readln(m.msj.asunto);
	writeln('escriba el texto: ');
	readln(m.msj.texto);
	writeln('escriba 1 si fue leido u otra cosa si no lo fue: ');
	readln(i);
	m.msj.leido:=(i=1);
	writeln(m.msj.leido);
end;	

procedure agregarAdelante(var l:lista;m:mensaje);
var
	aux:lista;
begin
	new(aux);
	aux^.dato:=m;
	aux^.sig:=l;
	l:=aux;
end;

procedure agregar(var a:arbol; m:mensajeLeido);
var
	aux:arbol;
begin
	if a = nil then begin
		new(aux);
		aux^.dato.cli:=m.cli;
		aux^.dato.mensajes:=nil;
		agregarAdelante(aux^.dato.mensajes,m.msj);
		aux^.HD:=nil;
		aux^.HI:=nil;
		a:=aux;
	end
	else begin
		if(a^.dato.cli.codigo > m.cli.codigo) then agregar(a^.HI,m)
		else
			agregar(a^.HD,m)
	end
end;

procedure imprimir_inorden(a:arbol);
begin
	if a <> nil then begin
		imprimir_inorden(a^.HI);
		writeln(a^.dato.cli.dir_email);
		imprimir_inorden(a^.HD);
	end
end;

var
	m:mensajeLeido; a:arbol;
begin
	leerMensaje(m);
	while m.cli.codigo <> 1 do begin
		agregar(a,m);
		leerMensaje(m);
	end;
	imprimir_inorden(a);
end.
	
