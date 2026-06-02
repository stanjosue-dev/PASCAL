program carton_match;
uses crt;
var nbj,nbr : integer;
mm : string[3];
rep : char;


begin
	 TextBackground(Blue);
        repeat
	 
        	clrscr;	
            writeln('nombre de carton jaunes ?');
            readln(nbj);
            writeln('meme match oui ou non ?');
            readln(mm);
		
            if ( nbj = 2 ) then 
            begin
                if ( mm = 'oui' ) then
                begin
                    writeln('Exclu + 1 match de suspension')
                end
                else
                begin
                    writeln('1 match de suspension')
                end
            end;
    
            writeln ('nombres de carton rouges ');
            readln(nbr);
            writeln(' meme match oui ou non ?');
            readln(mm);
    
            if ( nbr=1 ) and ( mm = 'oui' ) then 
            begin
                writeln('Exclu + 2 match de suspension');
            end;
    
            if ( nbr=2 ) and ( mm = 'non' ) then 
            begin
                writeln('Exclu du toutnoi')
            end;
    
            writeln('continuer o/n ? ');
            readln (rep);
        
        until(upcase(rep) = 'N'); 
end.