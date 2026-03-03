
ACTION ACT_Mundiscan:
	//////////////////////////////////////////////////////////////////////////////
	//
	// Mundiscan - internal
	//
	
	TON_CoderSafe.IN	:= soCoderSafeCh1 AND soCoderSafeCh2;
	TON_CoderSafe(PT := T#5s);
	
	TOF_CoderSafe.IN	:= soCoderSafeCh1 AND soCoderSafeCh2;
	TOF_CoderSafe(PT := T#5s);
	
	CoderWarning	:= FALSE;
	CoderFault		:= TON_CoderSafe.Q AND NOT diCoderReady;
	
	doCoderStart	:= gStepCam;
	
END_ACTION
