PROGRAM ACCEUIL ;

USES CRT ;

VAR c1,c2,c3 : INTEGER ;
choix : CHAR ;

PROCEDURE renseign ;
BEGIN 
	
	WRITELN(' Merci pour votre patience au service de renseignement') ;
	WRITELN(' Vous etes le visiteur nø', c1) ;

IF ( c1 =  10 ) THEN 
BEGIN 
	WRITELN(' Vous etes le dernier visiteur aujourdhui') ;
	END 
END  ;

PROCEDURE reclam ;
BEGIN 
	
	WRITELN(' Merci pour votre patience au service de reclamation') ;
	WRITELN(' Vous etes le visiteur nø', c2) ;

IF ( c2 =  10 ) THEN 
BEGIN 
	WRITELN(' Vous etes le dernier visiteur aujourdhui') ;
	END 
END  ;

PROCEDURE commerc ;
BEGIN 
	
	WRITELN(' Merci pour votre patience au service commercial') ;
	WRITELN(' Vous etes le visiteur nø', c3) ;

BEGIN 
IF ( c3 = 10 ) THEN 
	WRITELN(' Vous etes le dernier visiteur aujourdhui') ;
	END 
END  ;

PROCEDURE menu ;
BEGIN 
	
	CLRSCR  ;
	
	GOTOXY(25,5) ; WRITELN(' MENU D ACCUEIL ') ;
	GOTOXY(15,8) ; WRITELN(' R renseignement ') ;
	GOTOXY(15,11) ; WRITELN(' E reclamation ') ;
	GOTOXY(15,14) ; WRITELN(' C commercial ') ;
	GOTOXY(15,17) ; WRITELN(' Q Quitter ') ;
	GOTOXY(25,20) ; WRITE(' votre choix (R,E,C ou Q) : ') ; 
	READLN(choix) ;
	

END ;


BEGIN 
	
	c1:=0 ;
	c2:=0 ;
	c3:=0 ;
	
	REPEAT 
	
	menu ;
	
	CASE choix OF 
	
        'r','R':
        BEGIN  
        c1:=c1+1 ;
        IF (c1 <= 10 ) THEN 
        BEGIN 
            renseign
            END 	 
        END ;

        'e','E':
        BEGIN 
        c2:= c2+1 ;
        IF ( c2 <= 10 ) THEN 
        BEGIN 
		reclam
		END 
        END ;

        'c','C':
        BEGIN 
        c3:=c3+1 ; 
        IF (c3 <= 10 ) THEN 
        BEGIN 
        commerc
        END  
        END ;

        'q','Q':
        BEGIN 
        WRITELN('FIN') ;
        END ;
	end ;
        READLN ;
        
    UNTIL (choix = 'q');

END.