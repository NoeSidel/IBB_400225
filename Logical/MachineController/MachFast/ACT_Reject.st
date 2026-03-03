
ACTION ACT_Reject: 
	
	TON_MachineStopped.IN	:= gMachineStopped;
	TON_MachineStopped(PT := T#5s);
	
	//////////////////////////////////////////////////////////////////////////////////////////////
	//
	// Reject due to group not working
	//
	FOR i := 0 TO MAX_BAY - 1 DO
		FOR j := 0 TO 1 DO
			GroupReadyToRun[GROUP1_1+i+10*j] := gMM[GROUP1_1+i+10*j].Status.UnitModeCurrent = MODE_AUTO AND gMM[GROUP1_1+i+10*j].Status.GroupExecute AND NOT (gMM[GROUP1_1+i+10*j].Status.StateCurrent = HELD);
		END_FOR
	END_FOR

	IF gMM[MC].Status.InitDone AND BeginOfStep THEN
		FOR i := 0 TO MAX_BAY - 1 DO
			FOR j := 0 TO 1 DO
				IF gMM[GROUP1_1+i+j*10].Enable AND GroupModeArray[GROUP1_1+i] = HeadFromShift(MCConfig.Bay[GROUP1_1+i].ShiftOffset, gGroupAtZero, MCConfig.Shift.CarouselHeadOffset, GroupNthArray[GROUP1_1+i]) THEN
					IF NOT GroupReadyToRun[GROUP1_1+i+j*10] OR (j = 0 AND gBayInterface[BAY1+i].Status1.Reject OR j = 1 AND gBayInterface[BAY1+i].Status2.Reject) THEN
						//Mark bottle as reject
						BottleShiftPos := MCConfig.Bay[BAY1+i].ShiftOffset;
		
						//Index sanity check
						IF BottleShiftPos > SHIFT_LEN_MAX THEN
							//Error
						ELSE
							gShiftReject[BottleShiftPos].REJ_PRESENCE	:= TRUE;
							gShiftReject[BottleShiftPos].REJ_GROUP		:= TRUE;
						END_IF
					END_IF
				END_IF
			END_FOR
		END_FOR
	END_IF

	//////////////////////////////////////////////////////////////////////////////////////////////
	//
	// Select reject system
	//
	IF MCConfig.Optional.Reject AND gMM[MC].Status.FileManager.InitDone THEN
		CASE MCConfig.Reject.Type OF
			CFG_REJ_NONE: //None
			
			CFG_REJ_INTERN1: 		//Internal reject - one pusher
			
			CFG_REJ_INTERN2: 		//Internal reject - two pusher
			
			CFG_REJ_EXTERN: 		//External reject - Third part
				ACT_RejectExt;
			
			CFG_REJ_EXTERN_SIDEL:	//External reject - Sidel
				ACT_RejectExt;
				ACT_RejectSidel;
			
		END_CASE
	ELSE
		//Reset signals
		doRejectExtSignal	:= FALSE;
		doRejectSidelSignal	:= FALSE;
		
		//Reset errors
		ErrRejectDetect		:= FALSE;
		ErrRejectConsec		:= FALSE;
		ErrRejectBrokenWire	:= FALSE;
		ErrRejectStuck		:= FALSE;
	END_IF

END_ACTION
