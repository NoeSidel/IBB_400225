(********************************************************************
* tokenize
* Split a string into tokens, couple and parameters and values
*
* INPUT
*	UDINT	pString  			Pointer to original string
*	UDINT	StrLen				Buffer size
*	USINT	Delim				Delimiter
*	USINT	Separator			Separator
*	UDINT	pParamList			Pointer to parameter list
*	USINT	ParamLen			Maximum number of parameters
*
* OUTPUT
*	INT		< 0					error
*			>= 0				number of valid tokens
*	
********************************************************************)
FUNCTION tokenize
	//Validate input parameters
	IF pString = 0 THEN
		tokenize	:= -9001;			//Null pString parameter
		RETURN;
	ELSIF StrLen = 0 THEN
		tokenize	:= -9002;			//Null StrLen parameter
		RETURN;
	ELSIF Delim = 0 THEN
		tokenize	:= -9003;			//Null Delim parameter
		RETURN;
	ELSIF Separator = 0 THEN
		tokenize	:= -9004;			//Null Separator parameter
		RETURN;
	ELSIF pParamList = 0 THEN
		tokenize	:= -9005;			//Null pString parameter
		RETURN;
	ELSIF ParamLen > 15 THEN
		tokenize	:= -9006;			//ParamLen too big
		RETURN;
	END_IF
	
	Buffer ACCESS pString;
	ParamList ACCESS pParamList;
	
	StTokenizer	:= 0;
	i	:= 0;
	k	:= 0;
	TokenValid	:= TRUE;

	WHILE i < StrLen AND k < ParamLen DO
		CASE StTokenizer OF
			0:
				//Space before name
				WHILE Buffer[i] <> 0 AND i < StrLen DO
					IF MnIsspace(Buffer[i]) <> 0 THEN
						//Skip space
						i	:= i + 1;
						
					ELSIF Buffer[i] = Delim THEN
						//End of token
						StTokenizer	:= 900;
						EXIT;
						
					ELSIF MnIsalpha(Buffer[i]) <> 0 THEN
						//Start of name
						TokenValid	:= FALSE;
						StTokenizer	:= 10;
						EXIT;
						
					ELSE
						//Invalid char
						StTokenizer	:= 901;
						EXIT;
					END_IF
			
				END_WHILE
	
			10:
				//Name
				j := 0;
				WHILE Buffer[i] <> 0 AND i < StrLen DO
					IF MnIsspace(Buffer[i]) <> 0 THEN
						//End of name
						i	:= i + 1;
						StTokenizer	:= 20;
						EXIT;
						
					ELSIF Buffer[i] = Delim THEN
						//End of token
						StTokenizer	:= 910;
						EXIT;
						
					ELSIF Buffer[i] = Separator THEN
						//Separator
						i	:= i + 1;
						StTokenizer	:= 30;
						EXIT;
						
					ELSIF MnIsalpha(Buffer[i]) <> 0 THEN
						//Name
						IF j > SIZEOF(BufParam) - 1 THEN
							//Name too long
							StTokenizer	:= 912;
							EXIT;
						END_IF

						BufParam[j] := Buffer[i];
						i	:= i + 1;
						j	:= j + 1;
						
					ELSE
						//Invalid char
						StTokenizer	:= 911;
						EXIT;
					END_IF
			
				END_WHILE
			
				BufParam[j]	:= 0;					//End of string
				brsstrcpy(ADR(ParamList[k].name), ADR(BufParam));
	
			20:
				//Space after name
				WHILE Buffer[i] <> 0 AND i < StrLen DO
					IF MnIsspace(Buffer[i]) <> 0 THEN
						//Skip space
						i	:= i + 1;
						
					ELSIF Buffer[i] = Delim THEN
						//End of token
						i	:= i + 1;
						StTokenizer	:= 920;
						EXIT;
						
					ELSIF Buffer[i] = Separator THEN
						//Separator
						i	:= i + 1;
						StTokenizer	:= 30;
						EXIT;
						
					ELSE
						//Invalid char
						StTokenizer	:= 921;
						EXIT;
					END_IF
			
				END_WHILE
	
			30:
				//Separator
				StTokenizer	:= 40;
			
			40:
				//Space before value
				WHILE Buffer[i] <> 0 AND i < StrLen DO
					IF MnIsspace(Buffer[i]) <> 0 THEN
						//Skip space
						i	:= i + 1;
						
					ELSIF Buffer[i] = Delim THEN
						//End of token
						i	:= i + 1;
						StTokenizer	:= 940;
						EXIT;
					
					ELSIF MnIsdigit(Buffer[i]) <> 0 THEN
						//Start of value
						StTokenizer	:= 50;
						EXIT;
						
					ELSE
						//Invalid char
						StTokenizer	:= 941;
						EXIT;
					END_IF
			
				END_WHILE
	

			50:
				//Value
				j := 0;
				WHILE Buffer[i] <> 0 AND i < StrLen DO
					IF MnIsspace(Buffer[i]) <> 0 THEN
						//End of value
						i	:= i + 1;
						StTokenizer	:= 60;
						EXIT;
						
					ELSIF Buffer[i] = Delim THEN
						//End of token
						i	:= i + 1;
						StTokenizer	:= 70;
						EXIT;
						
					ELSIF MnIsdigit(Buffer[i]) <> 0 THEN
						//Value
						IF j > SIZEOF(BufValue) - 1 THEN
							//Value too big
							StTokenizer	:= 952;
							EXIT;
						END_IF

						BufValue[j] := Buffer[i];
						i	:= i + 1;
						j	:= j + 1;
						
					ELSE
						//Invalid char
						StTokenizer	:= 951;
						EXIT;
					END_IF
			
				END_WHILE

				TokenValid	:= TRUE;
				BufValue[j]	:= 0;					//End of string
				ParamList[k].val := brsatoi(ADR(BufValue));
				k	:= k + 1;
			
			60:
				//Space after value
				WHILE Buffer[i] <> 0 AND i < StrLen DO
					IF MnIsspace(Buffer[i]) <> 0 THEN
						//Skip space
						i	:= i + 1;
						
					ELSIF Buffer[i] = Delim THEN
						//End of token
						i	:= i + 1;
						StTokenizer	:= 70;
						EXIT;
						
					ELSE
						//Invalid char
						StTokenizer	:= 961;
						EXIT;
					END_IF
			
				END_WHILE
			
			70:
				//End of token
				StTokenizer	:= 0;
			
			ELSE
				//Error
				TokenValid	:= FALSE;
				tokenize	:= -ABS(StTokenizer);
				RETURN;
			
		END_CASE
	
	END_WHILE
	
	//End of buffer
	IF TokenValid THEN
		tokenize	:= k;
	ELSE
		tokenize	:= -ABS(StTokenizer);
	END_IF
		
END_FUNCTION

(********************************************************************
* stringify
* Create a complete string starting from an array of tokens
* couple of parameters and values.
*
* INPUT
*	UDINT	pString  			Pointer TO original string
*	UDINT	StrLen				Buffer size
*	USINT	Delim				Delimiter
*	USINT	Separator			Separator
*	UDINT	pParamList			Pointer TO parameter list
*	USINT	ParamLen			Maximum number OF parameters
*
* OUTPUT
*	INT		< 0					error
*			>= 0				success
*	
********************************************************************)
FUNCTION stringify
	//Validate input parameters
	IF pString = 0 THEN
		stringify	:= -9001;			//Null pString parameter
		RETURN;
	ELSIF StrLen = 0 THEN
		stringify	:= -9002;			//Null StrLen parameter
		RETURN;
	ELSIF Delim = 0 THEN
		stringify	:= -9003;			//Null Delim parameter
		RETURN;
	ELSIF Separator = 0 THEN
		stringify	:= -9004;			//Null Separator parameter
		RETURN;
	ELSIF pParamList = 0 THEN
		stringify	:= -9005;			//Null pString parameter
		RETURN;
	ELSIF ParamLen > 15 THEN
		stringify	:= -9006;			//ParamLen too big
		RETURN;
	END_IF
	
	Buffer ACCESS pString;
	ParamList ACCESS pParamList;
	
	StStringify	:= 0;
	i	:= 0;
	k	:= 0;

	WHILE i < StrLen - 1 AND k < ParamLen DO
		CASE StStringify OF
			0:
				TokenValid	:= FALSE;
				
				//Name
				brsstrcpy(ADR(BufParam), ADR(ParamList[k].name));
				j := 0;
				
				IF BufParam[j] = 0 THEN
					//Null name, abort
					EXIT;
				END_IF
				
				WHILE BufParam[j] <> 0 AND i < StrLen - 1 DO
					Buffer[i] := BufParam[j];
					i	:= i + 1;
					j	:= j + 1;
				END_WHILE
			
				IF BufParam[j] <> 0 AND i = StrLen - 1 THEN
					//Name too long to fit buffer
					StStringify	:= 900; 
				ELSE
					StStringify	:= 10;
				END_IF
				
				Buffer[i]	:= 0;				//End of string
			
			10:
				//Separator
				Buffer[i] := Separator;
				i	:= i + 1;
				StStringify	:= 20;
			
			20:
				//Value
				j := 0;
				brsitoa(ParamList[k].val, ADR(BufValue));
				WHILE BufValue[j] <> 0 AND i < StrLen - 1 DO
					Buffer[i] := BufValue[j];
					i	:= i + 1;
					j	:= j + 1;
				END_WHILE
		
				IF BufValue[j] <> 0 AND i = StrLen - 1 THEN
					//Value too big to fit buffer
					StStringify	:= 920; 
				ELSE
					k	:= k + 1;
					TokenValid	:= TRUE;
					StStringify	:= 30;
				END_IF
				
			Buffer[i]	:= 0;				//End of string
			
			30:
				//Delimiter
				Buffer[i] := Delim;
				i	:= i + 1;
				
				Buffer[i]	:= 0;				//End of string
				StStringify	:= 0;
			
			ELSE
				stringify := -ABS(StStringify);
				RETURN;

		END_CASE
		
	END_WHILE
	
	//End of buffer
	IF TokenValid THEN
		stringify	:= 0;
	ELSE
		stringify	:= -ABS(StStringify);
	END_IF
		
END_FUNCTION