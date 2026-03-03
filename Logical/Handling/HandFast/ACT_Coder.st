
ACTION ACT_Coder: 
	//////////////////////////////////////////////////////////////////////////////////////////////
	//
	// Coder bottle presence switchcam
	//
	
	//Switchcam
	IF HandlingConfig.Coder.Step <= SHIFT_LEN_MAX THEN
		CoderBottle.EnableTrack			:= gShiftBottle[HandlingConfig.Coder.Step];
	ELSE
		CoderBottle.EnableTrack			:= FALSE;	
	END_IF;	

	IF gStepPosValid THEN
		CoderBottle.Position.Integer	:= gStepPos.Integer;
		CoderBottle.Position.Real		:= gStepPos.Real;
	END_IF

	CoderBottle.Enable					:= gStepPosValid AND HandlingHMI.Startup.Coder AND NOT BypassMode;
	CoderBottle();
	
	gBottleCoder						:= gShiftBottle[HandlingConfig.Coder.Step];
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Pyrometer
	//	
	IF HandlingConfig.Optional.Pyrometer AND HandlingHMI.Startup.Pyrometer AND NOT BypassMode THEN
		BottleShiftPos	:= HandlingConfig.Coder.Step;
				
		R_CoderPulse.CLK	:= diCoderPulse;
		R_CoderPulse();
				
		F_CoderPulse.CLK	:= diCoderPulse;
		F_CoderPulse();
				
		IF R_CoderPulse.Q THEN
			PulseOk	:= FALSE;
					
		ELSIF F_CoderPulse.Q THEN
			IF BottleShiftPos <= SHIFT_LEN_MAX THEN
				IF gShiftBottle[BottleShiftPos] AND NOT PulseOk THEN
					gShiftReject[BottleShiftPos].REJ_PRESENCE	:= TRUE;
					gShiftReject[BottleShiftPos].REJ_PYROMETER	:= TRUE;
				END_IF
			END_IF
					
		ELSIF diCoderPulse AND diPyrometer THEN
			PulseOk	:= TRUE;
				
		END_IF
	END_IF
			
END_ACTION
