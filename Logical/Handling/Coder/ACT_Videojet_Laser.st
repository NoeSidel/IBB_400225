
ACTION ACT_Videojet_Laser:
	//////////////////////////////////////////////////////////////////////////////
	//
	// Videojet Laser 3340 - internal
	//
	
	TON_CoderSafe.IN	:= soCoderSafeCh1 AND soCoderSafeCh2;
	TON_CoderSafe(PT := T#5s);
	
	TOF_CoderSafe.IN	:= soCoderSafeCh1 AND soCoderSafeCh2;
	TOF_CoderSafe(PT := T#5s);
	
	TP_CoderStart.IN 	:= HandlingAlarmReset;
	TP_CoderStart(PT :=T#5s);
	
	CoderWarning	:= FALSE;
	CoderFault		:= TON_CoderSafe.Q AND NOT diCoderReady;
	
	doCoderStart	:= TP_CoderStart.Q;
	
END_ACTION
