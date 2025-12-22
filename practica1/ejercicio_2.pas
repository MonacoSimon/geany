program ExpensasOficinas;
const
    dimF = 300; 
type
    oficina = record
        codigo: integer;
        dni: longint;
        expensa: real;
    end;
    vector = array[1..dimF] of oficina;

procedure cargarVector(var v: vector; var dimL: integer);
var
    o: oficina;
begin
    dimL := 0;
    write('Ingrese codigo de oficina: ');
    readln(o.codigo);
    while (o.codigo <> -1) and (dimL < dimF) do
    begin
        write('Ingrese DNI propietario: '); 
        readln(o.dni);
        write('Ingrese valor de la expensa: '); 
        readln(o.expensa);
        dimL := dimL + 1;
        v[dimL] := o;
        write('Ingrese codigo de oficina: ');
        readln(o.codigo);
    end;
end;

procedure mostrarVector(v: vector; dimL: integer);
var
    i: integer;
begin
    for i := 1 to dimL do
        writeln('Codigo: ', v[i].codigo:4,
                'DNI: ', v[i].dni:10,
                'Expensa: ', v[i].expensa:0:2);
    writeln;
end;
procedure insercion(var v: vector; dimLog: integer);
var
    i, j: integer;
    actual: oficina;
begin
    for i := 2 to dimLog do
    begin
        actual := v[i];
        j := i - 1;
        while (j > 0) and (v[j].codigo > actual.codigo) do
        begin
            v[j+1] := v[j];
            j := j - 1;
        end;
        v[j+1] := actual;
    end;
end;

procedure seleccion(var v: vector; dimLog: integer);
var
    i, j, pos: integer;
    item: oficina;
begin
    for i := 1 to dimLog-1 do
    begin
        pos := i;
        for j := i+1 to dimLog do
            if (v[j].codigo < v[pos].codigo) then
                pos := j;
        item := v[pos];
        v[pos] := v[i];
        v[i] := item;
    end;
end;
var
    v: vector;
    dimL: integer;
begin
    cargarVector(v, dimL);

    writeln; mostrarVector(v, dimL);

    writeln('ordenar insercion');
    insercion(v, dimL);
    mostrarVector(v, dimL);

    writeln('ordenar seleccion');
    seleccion(v, dimL);
    mostrarVector(v, dimL);

    readln;
end.
