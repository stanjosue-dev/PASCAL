PROGRAM  EVALUATION_FINALE;
uses crt;
VAR moyTD, moyEVAL, moyLMD, moyCLASS, notePresence, noteCompetence, noteAttitude, noteTenue, noteIntegration, moyEntreprise, moyALTERNACE : REAL;
rep: CHAR;
totNote, totNoteClass, i, j,noteTD,noteCLASS : INTEGER;
nom : STRING[8];

BEGIN 

	WRITELN('entrez votre nom :  ');
	READLN(nom);
	WRITELN('Systeme LMD (L) ou Alternace (A)  ');
	READLN(rep);
	
	IF(rep='l') OR (rep='L') THEN 
	BEGIN 
		
		
		totNote:=0;
		FOR i:=1 TO 3 DO 
		BEGIN 
		WRITELN('Entrez note ', i, ' note/20 ');
		READLN(noteTD);
		totNote:= totNote + noteTD;
		moyTD:=totNote/3;
		moyTD:=moyTD*4;
    END;
    
    WRITELN('Entrez note de l evaluation Finale : ');
    READLN(moyEVAL);
    moyEVAL:=moyEVAL*6;
    moyLMD:=(moyTD+moyEVAL)/10;

    
    
    if (moyLMD>=10) AND (moyLMD<=20) THEN 
    BEGIN 
    		textcolor(blue);
    	WRITELN(nom, ', VOUS ETES ADMIS DANS LE SYSTEME LMD, AVEC UNE MOYENNE DE : ',moyLMD:0:0);
END 
ELSE 
BEGIN 
    		textcolor(red);
 WRITELN(nom, ' , VOUS N ETES PAS ADMIS A AIBS.')
END 
		
		
END 


ELSE 
BEGIN 
	
	totNoteClass:=0;
	FOR j:=  1TO 4 DO 
	BEGIN 
		WRITELN('ENTREZ VOS NOTES DE CLASSE PAR MATIERES (4 matiŠres), note : ',j);
		READLN(noteCLASS);
		totNoteClass:=totNoteClass+noteCLASS;
		moyCLASS:=totNoteCLASS/4;
		moyCLASS:=moyCLASS*6;
END ;

WRITELN('Entrez votre note de presence sur 3 :' );
READLN(notePresence);
WRITELN('Entrez votre note de competence sur 6 :' );
READLN(noteCompetence);
WRITELN('Entrez votre note d attitude sur 4 :' );
READLN(noteAttitude);
WRITELN('Entrez votre note de tenue sur 3 :' );
READLN(noteTenue);
WRITELN('Entrez votre note d integration sur 4 :' );
READLN(noteIntegration);

moyEntreprise:= notePresence+noteCompetence+noteAttitude+noteTenue+noteIntegration;
moyEntreprise:=moyEntreprise*4;

moyALTERNACE:=(moyCLASS+moyEntreprise)/10;

if (moyALTERNACE>=10) AND (moyALTERNACE<=20) THEN 
    BEGIN 
    		textcolor(blue);
    	WRITELN(nom, ', VOUS ETES ADMIS DANS LE SYSTEME ALTERNANCE, AVEC UNE MOYENNE DE : ',moyALTERNACE:0:0);
END 
ELSE 
BEGIN 
	textcolor(red);
 WRITELN(nom, ', VOUS N ETES PAS ADMIS A AIBS.')
END

	
	
	
	END;
	
	
	
END.