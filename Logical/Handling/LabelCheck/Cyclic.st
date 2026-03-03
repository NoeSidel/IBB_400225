
PROGRAM _CYCLIC
	
	gHandlingInterface.Status.LabelCheck	:= HandlingConfig.Optional.LabelCheck;
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Alarm behavior configuration
	//
	LabelCheckWarningMode		:= HOLD;		//Possible values: HOLD, UNDEFINED_Command 
	LabelCheckFaultMode			:= STOP;		//Possible values: STOP, HOLD, UNDEFINED_Command 
	LabelCheckConsecutiveMode	:= STOP;		//Possible values: STOP, HOLD
		

	//////////////////////////////////////////////////////////////////////////////
	//
	// Brand specific actions
	//
	IF gMM[MacroNum].Status.FileManager.InitDone AND
		HandlingConfig.Optional.LabelCheck AND HandlingHMI.Startup.LabelCheck AND NOT BypassMode THEN
		
		CASE HandlingConfig.LabelCheck.Type OF
			CFG_CHECK_NONE:		//None
				LabelCheckWarning 		:= FALSE;
				LabelCheckFault			:= FALSE;
				LabelCheckConsecutive	:= FALSE;
			
			CFG_CHECK_PRESSCO:	//Pressco SIS
				IF HandlingConfig.LabelCheck.Encoder THEN
					ACT_Encoder;
				END_IF
				ACT_Pressco;
			
			CFG_CHECK_HEUFT:	//Heuft
				IF HandlingConfig.LabelCheck.Encoder THEN
					ACT_Encoder;
				END_IF
				ACT_Heuft;
			
			CFG_CHECK_FT:		//FT System
				IF HandlingConfig.LabelCheck.Encoder THEN
					ACT_Encoder;
				END_IF
				ACT_FTSystem;
				
			CGC_LOGIC_CONTROL:	//Logic & Control
				IF HandlingConfig.LabelCheck.Encoder THEN
					ACT_Encoder;
				END_IF
				ACT_LogicControl;
			
			CFG_CHECK_LINE:		//Line
				ACT_Line;
			
		END_CASE
	ELSE
		//Disable alarms
		LabelCheckWarning 		:= FALSE;
		LabelCheckFault			:= FALSE;
		LabelCheckConsecutive	:= FALSE;
	END_IF
	
END_PROGRAM
