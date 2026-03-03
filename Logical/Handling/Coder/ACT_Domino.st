
ACTION ACT_Domino:
	//////////////////////////////////////////////////////////////////////////////
	//
	// Domino D120, D320, D620 - BCP7 controller - internal
	//
	
	TON_CoderSafe.IN	:= soCoderSafeCh1 AND soCoderSafeCh2;
	TON_CoderSafe(PT := T#500ms);
	
	TOF_CoderSafe.IN	:= soCoderSafeCh1 AND soCoderSafeCh2;
	TOF_CoderSafe(PT := T#5s);
	
	TP_CoderStart.IN	:= TON_CoderSafe.Q;
	TP_CoderStart(PT := T#2s);
	
	CoderWarning	:= FALSE;
	CoderFault		:= TON_CoderSafe.Q AND NOT TP_CoderStart.Q AND NOT diCoderReady;
	
	doCoderStart	:= TP_CoderStart.Q;
	
END_ACTION
