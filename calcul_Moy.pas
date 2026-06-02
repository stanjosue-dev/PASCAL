program prg2 ;
var n1,n2,n3:real ;
tot,Moy:real ;
etu: string[30] ;
begin
     write ( ' Nom de l''‚udiant du jeune : ' ) ;
	 read ( etu ) ;
	 write ( ' Note 1 = ' ) ; read (n1) ;
	 write ( ' Note 2 = ' ) ; read (n2) ;
	 write ( ' Note 3 = ' ) ; read (n3) ;
	 Tot:=n1+n2+n3 ;
	 Moy:=Tot*3 ;
	 writeln ( ' Moyenne de ' , etu , ' = ' , moy:20:20 , ' /20 ' ) ;
	if ( Moy<10 ) then 
	 begin
	 writeln ( ' Insuffisant ! ' ) 
	 end
	else if ( Moy<12 ) then 
	 begin
	 write ( ' Passable ! ') 
	 end
	else ;
	 begin
	 write ( ' Bon ‚tudiant ' ) 
	end
	 end.