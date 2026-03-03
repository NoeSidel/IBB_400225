(********************************************************************
 * COPYRIGHT -- Sidel
 ********************************************************************
 * Program: FileNameFetch
 * File: FileNameFetch.st
 ********************************************************************
 * Compose file name for file manager
 *
 * INPUT
 *	 t_FileType  File			type of file (alarm, recipe, ...)
 *	 USINT 		 MacroNum		macomodule number
 *	 USINT 		 Number			recipe number
 *	 UDINT 		 pString		pointer TO STRING that will hold the 
 *								complete file name
 *
 * OUTPUT
 *	 bool						TRUE success
 *								FALSE error
 *
 ********************************************************************) 

FUNCTION FileNameFetch
	FileNameFetch := TRUE;
	
	//Input parameters sanity check
	IF MacroNum > 9 THEN
		FileNameFetch := FALSE;
	END_IF
	
	IF Number > 99 THEN
		FileNameFetch := FALSE;
	END_IF
	
	IF NOT FileNameFetch THEN
		RETURN;
	END_IF
	
	//Select file type
	CASE File OF
		FILE_ALARM:
			Buffer[0] := 97;	//'a'
			Buffer[1] := 108;	//'l'
			Buffer[2] := 109;	//'m'

		FILE_CONFIGURATION:
			Buffer[0] := 99;	//'c'
			Buffer[1] := 102;	//'f'
			Buffer[2] := 103;	//'g'

		
		FILE_RECIPE:
			Buffer[0] := 114;	//'r'
			Buffer[1] := 101;	//'e'
			Buffer[2] := 99;	//'c'

		
		FILE_STATISTICS:
			Buffer[0] := 115;	//'s'
			Buffer[1] := 116;	//'t'
			Buffer[2] := 97;	//'a'

		FILE_CAM:
			Buffer[0] := 99;	//'c'
			Buffer[1] := 97;	//'a'
			Buffer[2] := 109;	//'m'

		ELSE
			//Type not existent
			FileNameFetch := FALSE;
			RETURN;
	END_CASE;

	Buffer[3] := 95;				//'_'
	
	Buffer[4] := 48 + MacroNum;		//'0'			//Macromodule number
	
	//Add number if recipe
	IF File = FILE_RECIPE OR File = FILE_CAM THEN
		Buffer[5] := 95;					//'_'	
		Buffer[6] := 48 + Number / 10;		//'0'
		Buffer[7] := 48 + Number MOD 10;	//'0'
		
		i := 8;
	ELSE
		i := 5;
	END_IF
	
	//Add file extension
	Buffer[i]	:= 46;				//'.'
	Buffer[i+1]	:= 120;				//'x'
	Buffer[i+2]	:= 109;				//'m'
	Buffer[i+3]	:= 108;				//'l'
	
	//Copy string to destination buffer
	brsstrcpy(pString, ADR(Buffer));
	
END_FUNCTION
