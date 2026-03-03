
ACTION ACT_Markem:
	//////////////////////////////////////////////////////////////////////////////
	//
	// Markem SmartLase C350 - internal
	//
	
	R_CoderWarning.CLK	:= diCoderWarning;
	R_CoderWarning();
	
	TON_CoderSafe.IN	:= soCoderSafeCh1 AND soCoderSafeCh2;
	TON_CoderSafe(PT := T#5s);
	
	TOF_CoderSafe.IN	:= soCoderSafeCh1 AND soCoderSafeCh2;
	TOF_CoderSafe(PT := T#5s);
	
	IF TON_CoderSafe.Q THEN
		CoderWarning	:= diCoderWarning;
	ELSIF NOT TOF_CoderSafe.Q AND R_CoderWarning.Q THEN
		CoderWarning	:= TRUE;
	ELSIF NOT diCoderWarning THEN
		CoderWarning	:= FALSE;
	END_IF

	CoderFault		:= diCoderFault OR (TON_CoderSafe.Q AND NOT diCoderReady);
	
END_ACTION
