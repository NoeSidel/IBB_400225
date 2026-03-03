
ACTION ACT_LabelCheck: 

	//////////////////////////////////////////////////////////////////////////////////////////////
	//
	// Common pulses
	//
	IF HandlingConfig.Optional.LabelCheck AND HandlingHMI.Startup.LabelCheck AND NOT BypassMode THEN
		doLabelCheckCarouselPulse	:= gHeadAtZero = 1 AND gStepCam;
		doLabelCheckStationPulse	:= gGroupAtZero = 1 AND gStepCam;
		doLabelCheckStepPulse		:= gStepCam;
		doLabelCheckFineStepPulse	:= FineStepCam.Value;
	ELSE
		doLabelCheckCarouselPulse	:= FALSE;
		doLabelCheckStationPulse	:= FALSE;
		doLabelCheckStepPulse		:= FALSE;
		doLabelCheckFineStepPulse	:= FALSE;
	END_IF
	
	//////////////////////////////////////////////////////////////////////////////////////////////
	//
	// Fine step cam
	//

	//Configure fine step cam
	FineStepCam.Switches.Period					:= 360;								//Axis period
	FineStepCam.Switches.StartPosition			:= 0;

	FineStepCam.Switches.FirstOnPosition[0]		:= 0;	//Cam start position
	FineStepCam.Switches.LastOnPosition[0]		:= 18;	//Cam end position
	FineStepCam.Switches.FirstOnPosition[1]		:= 36;	//Cam start position
	FineStepCam.Switches.LastOnPosition[1]		:= 54;	//Cam end position
	FineStepCam.Switches.FirstOnPosition[2]		:= 72;	//Cam start position
	FineStepCam.Switches.LastOnPosition[2]		:= 90;	//Cam end position
	FineStepCam.Switches.FirstOnPosition[3]		:= 108;	//Cam start position
	FineStepCam.Switches.LastOnPosition[3]		:= 126;	//Cam end position
	FineStepCam.Switches.FirstOnPosition[4]		:= 144;	//Cam start position
	FineStepCam.Switches.LastOnPosition[4]		:= 162;	//Cam end position
	FineStepCam.Switches.FirstOnPosition[5]		:= 180;	//Cam start position
	FineStepCam.Switches.LastOnPosition[5]		:= 198;	//Cam end position
	FineStepCam.Switches.FirstOnPosition[6]		:= 216;	//Cam start position
	FineStepCam.Switches.LastOnPosition[6]		:= 234;	//Cam end position
	FineStepCam.Switches.FirstOnPosition[7]		:= 252;	//Cam start position
	FineStepCam.Switches.LastOnPosition[7]		:= 270;	//Cam end position
	FineStepCam.Switches.FirstOnPosition[8]		:= 288;	//Cam start position
	FineStepCam.Switches.LastOnPosition[8]		:= 306;	//Cam end position
	FineStepCam.Switches.FirstOnPosition[9]		:= 324;	//Cam start position
	FineStepCam.Switches.LastOnPosition[9]		:= 342;	//Cam end position

	FineStepCam.TrackOptions.OnCompensation		:= 0;							//Delay for valve movement [s]
	FineStepCam.TrackOptions.OffCompensation	:= 0;
	FineStepCam.TrackOptions.Hysteresis			:= 1;
	FineStepCam.TrackOptions.DisableNegativeDirection 	:= TRUE;
	
	FineStepCam.Mode							:= ASMCDCS_MODE_DIRECT;
	
	FineStepCam.PositionConfig.DataType			:= asMCDCS_DATATYPE_DINTREAL;
	FineStepCam.PositionConfig.Period			:= FineStepCam.Switches.Period;
	FineStepCam.PositionConfig.PositionCompensation	:= 0.0004 + 0.0008 - 0.0132;	//400us (acopos) + 800us (powerlink) - 13.2ms (t_total)
	
	IF gStepPosValid THEN
		FineStepCam.Position.Integer			:= gStepPos.Integer;
		FineStepCam.Position.Real				:= gStepPos.Real;
	END_IF
	
	FineStepCam.Enable	:= gStepPosValid AND FineStepCam.EnableTrack;
	FineStepCam();
	
	//////////////////////////////////////////////////////////////////////////////////////////////
	//
	// Brand specific pulses
	//
	IF HandlingConfig.Optional.LabelCheck AND HandlingHMI.Startup.LabelCheck AND NOT BypassMode THEN
		//Bottle presence shift position
		BottleShiftPos := HandlingConfig.LabelCheck.BottleStep;
		
		//Index sanity check
		IF BottleShiftPos > SHIFT_LEN_MAX THEN
			//Error
		ELSE
			BottlePresence	:= gShiftBottle[BottleShiftPos] AND
								gShiftBay1[BottleShiftPos] AND
								gShiftBay2[BottleShiftPos] AND
								gShiftBay3[BottleShiftPos] AND
								gShiftBay4[BottleShiftPos] AND
								gShiftBay5[BottleShiftPos];

		END_IF
		
		CASE HandlingConfig.LabelCheck.Type OF
			CFG_CHECK_NONE:
				//////////////////////////////////////////////////////////////////////////////////////////////
				//
				// None
				//
				doLabelCheckBottlePresence	:= FALSE;

				//Fine step
				FineStepCam.EnableTrack		:= FALSE;

			CFG_CHECK_PRESSCO:
				//////////////////////////////////////////////////////////////////////////////////////////////
				//
				// Pressco SIS
				//
				R_StepCam.CLK	:= gStepCam;
				R_StepCam();
		
				F_StepCam.CLK	:= gStepCam;
				F_StepCam();
		
				IF R_StepCam.Q AND diLabelCheckRejectOld THEN
					RejectAdvance := 1;
				END_IF
		
				//Mark bottle as reject
				RejectShiftPos := HandlingConfig.LabelCheck.RejectStep + RejectAdvance;
		
				//Index sanity check
				IF RejectShiftPos > SHIFT_LEN_MAX THEN
					//Error
				ELSE
					IF diLabelCheckReject THEN
						diLabelCheckRejectOld := TRUE;
					END_IF
			
					IF F_StepCam.Q THEN
						doLabelCheckBottlePresence	:= NOT BottlePresence;
				
						IF diLabelCheckRejectOld THEN
							gShiftReject[RejectShiftPos].REJ_PRESENCE 		:= TRUE;
							gShiftReject[RejectShiftPos].REJ_LABEL_CHECK 	:= TRUE;
							diLabelCheckRejectOld	:= FALSE;
							RejectAdvance			:= 0;
						END_IF
					END_IF
			
				END_IF

				//Fine step
				FineStepCam.EnableTrack		:= FALSE;

		
			CFG_CHECK_HEUFT:
				//////////////////////////////////////////////////////////////////////////////////////////////
				//
				// Heuft
				//
				
				//Bottle presence
				doLabelCheckBottlePresence	:= BottlePresence AND doLabelCheckStepPulse;

				//Fine step
				FineStepCam.EnableTrack		:= NOT HandlingConfig.LabelCheck.Encoder;
			
			CFG_CHECK_FT:
				//////////////////////////////////////////////////////////////////////////////////////////////
				//
				// FT System
				//
				
				//Bottle presence
				doLabelCheckBottlePresence	:= BottlePresence AND doLabelCheckStepPulse;

				//Fine step
				FineStepCam.EnableTrack		:= FALSE;

		END_CASE
	END_IF

END_ACTION
