PROGRAM exo3 ;

TYPE emOP = RECORD
num : INTEGER ;
top : CHAR;
mop: REAL;
END;

VAR op : ARRAY[1..20] OF emOP ;
i:INTEGER ;
toTV , toTR, solde : REAL ;
rep : CHAR ;


BEGIN 
	
	WRITELN('Enregistrement des operations : ') ;
	
	i:=1 ;
	toTV:=0 ;
	toTR:=0 ;
	
	REPEAT 
	
	WITH op[i] DO 
	BEGIN 
		WRITELN('Operation nø',i) ;
		num:=1 ;
		WRITELN('Type d operation V ou r ') ;
		READLN(top) ;
		WRITELN('Montant :  ') ;
		READLN(mop);
    END ;
    
    IF (op[i].top = 'v') THEN 
    BEGIN 
    toTV := toTV + op[i].mop ;
END 
ELSE
 BEGIN  
    toTR := toTR + op[i].mop ;
END ;

solde:= toTV - toTR ;
WRITELN('Nouveau solde = ', solde:0:0) ;
WRITELN('Autre operation O/N ?');

READLN(rep);
i:=i+1 ;

	UNTIL (rep='n') OR (i>20) ;
	
END.
