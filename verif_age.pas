program verif_age ;
var age,choice,naiss,ageactu : integer ; 
rep : char ;


begin
	writeln ('faites un choix :');
	writeln(' 1-dire votre age');
	writeln(' 2-calculer votre age');
	readln(choice);
	
	case choice of 
	
	1: begin
repeat
   begin
	writeln('entrez votre age');
	readln(age);
	
	if ( age>0 ) then
	begin
		writeln('vous avez plus de 18ans')
    end
    else if ( age<18 ) then
    begin
    	writeln('vous avez moins de 18ans')
    end
    else
    begin
    	writeln('vous avez 18ans');
    end;
       
       writeln('continuer ?');
      readln(rep);
      
  end
  until (rep = 'n') or (rep= 'N')  ;    
  end;
  
  2: begin
  writeln('entrez votre annee de naissance');
  readln(naiss);
  ageactu := 2025-naiss;
  writeln('votre age est : ', ageactu )
  end;
  end;
end.