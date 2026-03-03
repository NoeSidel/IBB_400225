
ACTION ACT_NoScrew: 
	//////////////////////////////////////////////////////////////////////////////////////////////
	//
	// Start and stop switchcam
	//
			
	//Switchcam
	NoScrewCam.Switches.Period							:= 360;									//Assume that virtual step period is 360
	NoScrewCam.Switches.StartPosition					:= 0;
	NoScrewCam.Switches.FirstOnPosition[0]				:= HandlingRecipeRun.Worm.Phasing;
	NoScrewCam.Switches.LastOnPosition[0]				:= NoScrewCam.Switches.FirstOnPosition[0] + 180;
	
	NoScrewCam.TrackOptions.Hysteresis					:= 0;
	NoScrewCam.TrackOptions.DisableNegativeDirection 	:= TRUE;
	
	NoScrewCam.Mode										:= ASMCDCS_MODE_DIRECT;

	NoScrewCam.PositionConfig.DataType					:= asMCDCS_DATATYPE_DINTREAL;
	NoScrewCam.PositionConfig.Period					:= NoScrewCam.Switches.Period;
	NoScrewCam.PositionConfig.PositionCompensation		:= 0.0004 + 0.0008 - 0.0132;		//400us (acopos) + 800us (powerlink) - 13.2ms (t_total)

	NoScrewCam.EnableTrack								:= TRUE;
	
	IF gStepPosValid THEN
		NoScrewCam.Position.Integer						:= gStepPos.Integer;
		NoScrewCam.Position.Real						:= gStepPos.Real;
	END_IF

	NoScrewCam.Enable									:= gStepPosValid AND NoScrewCam.EnableTrack;
	NoScrewCam();	
	
	R_NoScrewCam.CLK	:= NoScrewCam.Value;
	R_NoScrewCam();
	
	//Check differences
	IF OldNoScrewCam <> NoScrewCam.Switches.FirstOnPosition[0] AND	NoScrewCam.Busy THEN
		//Save old parameters
		OldNoScrewCam			:= REAL_TO_UINT(NoScrewCam.Switches.FirstOnPosition[0]);		//Save old parameter
		NoScrewCam.InitSwitches	:= TRUE;
	END_IF
	
	IF NoScrewCam.SwitchesInitialized OR NOT NoScrewCam.Busy THEN
		NoScrewCam.InitSwitches := FALSE;
	END_IF
	
	//////////////////////////////////////////////////////////////////////////////////////////////
	//
	// Gate command
	//
	
	IF R_NoScrewCam.Q THEN
		doInfeedGate	:= NOT gHandlingInterface.Command.CloseInfeed;
	END_IF
	
END_ACTION
