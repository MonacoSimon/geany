program ejercitacion;
var
	a:real; i:integer;
begin
	randomize;
	for i:=1 to 10 do begin
		a:=1 + 9 * random;
		writeln(a);
	end
end.
