
ACTION ACT_BrokenBottleOut:

	//////////////////////////////////////////////////////////////////////////////
	//
	// Check broken bottle at outfeed
	//
	R_RejectOut.CLK	:= gStepCam;
	R_RejectOut();
	
	F_RejectOut.CLK	:= gStepCam;
	F_RejectOut();
	
	TOF_BrokenOut (PT := T#1S);

	IF HandlingHMI.Startup.BrokenBottleOut THEN
	
		IF R_RejectOut.Q THEN
			BrokenAdvanceOut := OldBrokenBottleOut;
		END_IF
	
		BrokenShiftPosOut := HandlingConfig.BrokenBottleOut.Step + BrokenAdvanceOut;
		
		//Index sanity check
		IF BrokenShiftPosOut > SHIFT_LEN_MAX THEN
			//Error
		
		ELSE
			IF diBrokenBottleOut THEN
				OldBrokenBottleOut	:= TRUE;
			END_IF
						
			IF F_RejectOut.Q AND OldBrokenBottleOut THEN
				
				IF gShiftBottle[BrokenShiftPosOut] THEN
					TOF_BrokenOut.IN	:= TRUE;
				END_IF
				
				OldBrokenBottleOut		:= FALSE;
				
			ELSIF NOT OldBrokenBottleOut THEN
				TOF_BrokenOut.IN		:= FALSE;
			END_IF
		END_IF
		
	ELSE
		BrokenAdvanceOut 		:= 0;
		OldBrokenBottleOut		:= FALSE;
		TOF_BrokenOut.IN		:= FALSE;
	END_IF
	
	ErrBrokenBottleOut		:= TOF_BrokenOut.Q;
	
END_ACTION
