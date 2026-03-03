
ACTION ACT_RejectExt: 
	
	//////////////////////////////////////////////////////////////////////////////////////////////
	//
	// External reject
	//
	
	//Configure forward switch cam	
	RejectExtCam.Switches.Period				:= 360;								//Axis period
	RejectExtCam.Switches.StartPosition			:= 0;
	RejectExtCam.Switches.FirstOnPosition[0]	:= MCConfig.Reject.Ext.RejectPos;			//Cam start position
	RejectExtCam.Switches.LastOnPosition[0]		:= MCConfig.Reject.Ext.RejectPos + 180;		//Cam end position
	
	RejectExtCam.TrackOptions.OnCompensation	:= 0;								//Delay for valve movement [s]
	RejectExtCam.TrackOptions.OffCompensation	:= 0;
	RejectExtCam.TrackOptions.Hysteresis		:= 0;
	RejectExtCam.TrackOptions.DisableNegativeDirection := TRUE;
	
	RejectExtCam.Mode							:= ASMCDCS_MODE_DIRECT;
	
	RejectExtCam.PositionConfig.DataType		:= asMCDCS_DATATYPE_DINTREAL;
	RejectExtCam.PositionConfig.Period			:= RejectExtCam.Switches.Period;
	RejectExtCam.PositionConfig.PositionCompensation	:= 0.0004 + 0.0008 - 0.0132;		//400us (acopos) + 800us (powerlink) - 13.2ms (t_total)
	
	RejectExtCam.EnableTrack					:= TRUE;
	
	IF ReadPosStep.Valid THEN
		RejectExtCam.Position.Integer			:= ReadPosStep.CyclicPosition.Integer;
		RejectExtCam.Position.Real				:= ReadPosStep.CyclicPosition.Real;
	END_IF
	
	RejectExtCam.Enable	:= ReadPosStep.Valid AND RejectExtCam.EnableTrack;
	RejectExtCam();
	
	RejectExtCamPulse.CLK	:= RejectExtCam.Value;
	RejectExtCamPulse();
	
	//Check differences
	IF (OldRejectExtCam <> RejectExtCam.Switches.FirstOnPosition[0])
		AND	RejectExtCam.Busy THEN

		//Save old parameters
		OldRejectExtCam		:= REAL_TO_UINT(RejectExtCam.Switches.FirstOnPosition[0]);
	
		RejectExtCam.InitSwitches := TRUE;
	END_IF
	
	IF RejectExtCam.SwitchesInitialized OR NOT RejectExtCam.Busy THEN
		RejectExtCam.InitSwitches := FALSE;
	END_IF

	//Calculate offset between switchcam and step
	IF BeginOfStep THEN
		RejectPos			:= brmfmod(RejectExtCam.Switches.FirstOnPosition[0] - RejectExtCam.AdditionalInfo.ActualPosition + StepCam.AdditionalInfo.ActualPosition +
										RejectExtCam.AdditionalInfo.Velocity * (RejectExtCam.PositionConfig.PositionCompensation - StepCam.PositionConfig.PositionCompensation) + 360, 360);

		RejectDistance		:= brmfmod(RejectExtCam.AdditionalInfo.CalculatedPosition - RejectExtCam.AdditionalInfo.ActualPosition + 
										RejectExtCam.AdditionalInfo.Velocity * RejectExtCam.PositionConfig.PositionCompensation + 360, 360);
	END_IF
	
	//Cam pulse
	IF RejectExtCamPulse.Q THEN
		//Check bottle presence on reject shift register
		
		IF RejectPos < 180 THEN
			IF gStepCam AND RejectDistance < 180 THEN
				RejectCamShiftPos := MCConfig.Reject.Ext.Step;
			ELSE
				RejectCamShiftPos := MCConfig.Reject.Ext.Step - 1;
			END_IF
		ELSE
			IF gStepCam OR RejectDistance < 180 THEN
				RejectCamShiftPos := MCConfig.Reject.Ext.Step;
			ELSE
				RejectCamShiftPos := MCConfig.Reject.Ext.Step - 1;
			END_IF
		END_IF
			
		//Index sanity check
		IF RejectCamShiftPos > SHIFT_LEN_MAX THEN
			//Error
		ELSE
			RejectCamPresence := gShiftBottle[RejectCamShiftPos] AND gShiftReject[RejectCamShiftPos].REJ_PRESENCE;
		END_IF
	
	END_IF
		
	//External reject forward / backward movement
	IF NOT MCHmi.Reject.Ext.Enable THEN 
		RejectExtAuto	:= FALSE;
	ELSIF RejectExtCamPulse.Q AND RejectCamPresence THEN
		RejectExtAuto	:= TRUE;
	ELSIF RejectExtCamPulse.Q AND NOT RejectCamPresence THEN
		RejectExtAuto	:= FALSE;
	END_IF

	IF MCHmi.Reject.Ext.Mode.VALVE_MANUAL THEN					//Manual mode
		RejectExtForward		:= TRUE;
	ELSIF MCHmi.Reject.Ext.Mode.VALVE_AUTO THEN					//Automatic mode
		RejectExtForward		:= RejectExtAuto;
	ELSE														//Off
		RejectExtForward		:= FALSE;
	END_IF

	doRejectExtSignal		:= RejectExtForward;
	
	//Remove bottle from shift register
	IF RejectExtCamPulse.Q AND RejectExtForward AND RejectCamShiftPos <= SHIFT_LEN_MAX THEN
		gShiftBottle[RejectCamShiftPos]				:= FALSE;
		gShiftReject[RejectCamShiftPos].REJ_REJEXT 	:= TRUE;
	END_IF
	
	ForceIntReject	:= MCHmi.Reject.Ext.Enable AND NOT MCHmi.Reject.Ext.Mode.VALVE_AUTO;
	
	//Show star position
	MCHmi.Reject.StarActPos	:= RejectExtCam.Position.Integer;

	//Consecutive rejects
	IF MCConfig.Reject.Consec.Enable THEN
		IF RejectExtCamPulse.Q THEN
			IF RejectCamPresence THEN
				MCHmi.Reject.Consec.Count := MCHmi.Reject.Consec.Count + 1;
			ELSE
				MCHmi.Reject.Consec.Count := 0;
			END_IF
		END_IF

		ErrRejectConsec := MCHmi.Reject.Consec.Count >= MCConfig.Reject.Consec.Threshold;
	ELSE
		ErrRejectConsec := FALSE;
	END_IF
	
END_ACTION
