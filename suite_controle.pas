program match2;
uses crt;
var 
choix : integer ;
rep : char ;

begin
	repeat
	clrscr ;
	TextColor(Red);
	
	writeln(' MENU DES SANCTIONS' );
	writeln(' 1- 2 cartons jaunes dans le meme match ' );
	writeln(' 2- 2 cartons jaunes pas dans le meme match' );
	writeln(' 3- 1 carton rouge dans un match' );
	writeln(' 4- 2 cartons rouges pas dans le meme match' );
	writeln('Quel cas (1 , 2 , 3 ou 4) ?');
	readln(choix);

    case choix of
        1 : 
        begin
         writeln('Exclu + 1 match de suspension');
        end;
        2 : begin
                writeln('1 match de suspension')
            end;
        3 : begin
                writeln('Exclu + 2 match de suspension')
            end;
        4 : begin
                writeln('Exclu su tournoi')
            end;
        else
        begin
          writeln('Mauvais choix');
        end;
   
   writeln('continuer O/n ');
   readln(rep);
	until (upcase(rep) = 'n')
end.
	
	