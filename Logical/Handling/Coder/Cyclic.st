
PROGRAM _CYCLIC
	//////////////////////////////////////////////////////////////////////////////
	//
	// Brand specific actions
	//
	IF gMM[MacroNum].Status.FileManager.InitDone AND 
		HandlingConfig.Optional.Coder AND HandlingHMI.Startup.Coder AND NOT BypassMode THEN
		
		CASE HandlingConfig.Coder.Type OF
			CFG_CODER_NONE:				//None
				CoderWarning 	:= FALSE;
				CoderFault		:= FALSE;
		
			CFG_CODER_MARKEM:			//Markem
				IF HandlingConfig.Coder.Encoder THEN
					ACT_Encoder;
				END_IF
				ACT_Markem;
		
			CFG_CODER_VIDEOJET_LASER:	//Videojet Laser
				IF HandlingConfig.Coder.Encoder THEN
					ACT_Encoder;
				END_IF
				ACT_Videojet_Laser;
			
			CFG_CODER_VIDEOJET_INKJET:	//Videojet Inkjet
				IF HandlingConfig.Coder.Encoder THEN
					ACT_Encoder;
				END_IF
				ACT_Videojet_Inkjet;
		
			CFG_CODER_DOMINO:			//Domino
				IF HandlingConfig.Coder.Encoder THEN
					ACT_Encoder;
				END_IF
				ACT_Domino;
			
			CFG_CODER_MUNDISCAN:		//Mundiscan
				IF HandlingConfig.Coder.Encoder THEN
					ACT_Encoder;
				END_IF
				ACT_Mundiscan;
		
			CFG_CODER_LINE:				//Line
				ACT_Line;
		
		END_CASE
	ELSE
		//Disable alarms
		CoderWarning 	:= FALSE;
		CoderFault		:= FALSE;
	END_IF
	
END_PROGRAM
