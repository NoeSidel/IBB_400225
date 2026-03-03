
ACTION ACT_IBB: 

	//////////////////////////////////////////////////////////////////////////////////////////////
	//
	// IBB - check bottle inversion status
	//
	IF BeginOfStep THEN
	
		//Check inversion
		BottleShiftPos := HandlingConfig.IBB.RejectCheckPos;
		HeadNum := HeadFromShift(BottleShiftPos, gHeadAtZero, gHeadOffset, HandlingConfig.NumberOfPlates);
		Reject	:= (IBBVal.Mask.BottleGood AND REAL_TO_DINT(EXPT(2, HeadNum - 1))) = 0;
		
		//Index sanity check
		IF BottleShiftPos > SHIFT_LEN_MAX THEN
			//Error
		ELSE
			IF gShiftBottle[BottleShiftPos] AND Reject THEN
				gShiftReject[BottleShiftPos].REJ_PRESENCE	:= TRUE;
				gShiftReject[BottleShiftPos].REJ_IBB		:= TRUE;
			END_IF
		END_IF
	END_IF
	
END_ACTION
