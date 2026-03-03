
ACTION ACT_BrokenBottleIn:

	//////////////////////////////////////////////////////////////////////////////
	//
	// Check broken bottle at infeed
	//
	R_RejectIn.CLK	:= gStepCam;
	R_RejectIn();
	
	F_RejectIn.CLK	:= gStepCam;
	F_RejectIn();
	
	TOF_BrokenIn (PT := T#1S);
	
	IF HandlingHMI.Startup.BrokenBottle THEN
	
		IF R_RejectIn.Q THEN
			BrokenAdvanceIn := OldBrokenBottleIn;
		END_IF
	
		BrokenShiftPosIn := HandlingConfig.BrokenBottle.Step + BrokenAdvanceIn;
		
		//Index sanity check
		IF BrokenShiftPosIn > SHIFT_LEN_MAX THEN
			//Error
		
		ELSE
			IF diBrokenBottleIn THEN
				OldBrokenBottleIn	:= TRUE;
			END_IF
						
			IF F_RejectIn.Q AND OldBrokenBottleIn THEN
				
				IF gShiftBottle[BrokenShiftPosIn] THEN
					TOF_BrokenIn.IN	:= TRUE;
				END_IF
				
				OldBrokenBottleIn		:= FALSE;
				
			ELSIF NOT OldBrokenBottleIn THEN
				TOF_BrokenIn.IN		:= FALSE;
			END_IF
		END_IF
		
	ELSE
		BrokenAdvanceIn 		:= 0;
		OldBrokenBottleIn		:= FALSE;
		TOF_BrokenIn.IN			:= FALSE;
	END_IF
	
	ErrBrokenBottleIn			:= TOF_BrokenIn.Q;

END_ACTION
