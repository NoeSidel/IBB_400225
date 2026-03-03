
ACTION ACT_Videojet_Inkjet:
	//////////////////////////////////////////////////////////////////////////////
	//
	// Videojet Inkjet
	//
	
	CoderWarning	:= FALSE;
	CoderFault		:= NOT diCoderReady;
	
	doCoderStart	:= gBottleCoder AND gStepCam;
	
END_ACTION
