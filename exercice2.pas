PROGRAM  exo2 ;

CONST soldeI = 25000;

VAR top: CHAR; 
mop : REAL ;
ns : ARRAY[1..20] OF REAL ;
i : INTEGER ;

BEGIN 
	ns[1]:=soldeI ;
	i:=2 ;
	
	REPEAT 	
	
		WRITELN('Entrez le type d operation V,R ou F ');
        READLN(top);
        WRITELN('MONTANT : ');
        READLN(mop);
        
        IF(top='v') THEN 
	BEGIN 
		ns[i]:=ns[i-1]+mop ;
		WRITELN('versement reussi , nouveau solde = ', ns[i]:0:0 );
    END ;
    
    IF (top='r') THEN 
    	IF (mop>ns[i-1]) THEN 
    	BEGIN
    		 WRITELN('Solde insuffisant , SOLDE = ', ns[i-1]:0:0)
         END
    	ELSE 
    	BEGIN 
    		ns[i]:=ns[i-1]-mop ;
    		WRITELN('Retrait OK , nouveau solde ', ns[i]:0:0);
    	END 
    	
		UNTIL (top = 'f') OR (i > 20);        
    
    	i:=i+1 ;
   	
END.