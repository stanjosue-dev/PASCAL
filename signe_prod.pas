Program Signe_prod;
var 
  n1, n2: real; 
  cpt: integer;
Begin 
  cpt := 0;
  Repeat
    write('entrez nombre 1: ');
    readln(n1);
    write('entrez nombre 2: ');
    readln(n2);
    if (n1 > 0) then
    begin
      if (n2 > 0) then
        writeln('produit positif')
      else
        writeln('produit n‚gatif');
    end
    else
    begin
      if (n2 < 0) then
        writeln('produit positif')
      else
        writeln('produit n‚gatif');
    end;
    cpt := cpt + 1;
  until (cpt = 3);
end.
	
	