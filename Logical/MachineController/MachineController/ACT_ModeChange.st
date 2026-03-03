(********************************************************************
 * COPYRIGHT --  
 ********************************************************************
 * Program: MachineController
 * File: ACT_ModeChange.st
 ********************************************************************
 * Perform the change of PackML mode
 ********************************************************************) 

ACTION ACT_ModeChange: 

	IF PackML.Status.UnitModeChangeInProcess THEN

		//Change mode in handling
		IF NOT (gMM[HANDLING].Status.UnitModeCurrent = PackML.Command.UnitMode) THEN
			gMM[HANDLING].Command.UnitMode := PackML.Command.UnitMode;
			gMM[HANDLING].Command.UnitModeChangeRequest := TRUE;
		ELSE
			gMM[HANDLING].Command.UnitModeChangeRequest := FALSE;
		END_IF
		
		//Change mode in hot melt reinforcement
		IF PackML.Command.UnitMode = MODE_JOG THEN
			IF NOT (gMM[HOTMELT_AUX].Status.UnitModeCurrent = MODE_AUTO) AND gMM[HOTMELT_AUX].Presence THEN
				gMM[HOTMELT_AUX].Command.UnitMode 				:= MODE_AUTO;
				gMM[HOTMELT_AUX].Command.UnitModeChangeRequest 	:= TRUE;
			ELSE
				gMM[HOTMELT_AUX].Command.UnitModeChangeRequest 	:= FALSE;
			END_IF
		ELSE
			IF NOT (gMM[HOTMELT_AUX].Status.UnitModeCurrent = PackML.Command.UnitMode) AND gMM[HOTMELT_AUX].Presence THEN
				gMM[HOTMELT_AUX].Command.UnitMode 				:= PackML.Command.UnitMode;
				gMM[HOTMELT_AUX].Command.UnitModeChangeRequest 	:= TRUE;
			ELSE
				gMM[HOTMELT_AUX].Command.UnitModeChangeRequest 	:= FALSE;
			END_IF
		END_IF
		
		IF gMM[HANDLING].Status.UnitModeCurrent = PackML.Command.UnitMode AND 
			(gMM[HOTMELT_AUX].Status.UnitModeCurrent = PackML.Command.UnitMode OR PackML.Command.UnitMode = MODE_JOG AND gMM[HOTMELT_AUX].Status.UnitModeCurrent = MODE_AUTO OR NOT gMM[HOTMELT_AUX].Presence) THEN
			//Mode Transition			
			//If handling is in the requested mode
			TmrModeTmp 									:= clock_ms();									//Save the current timer value
			TmrMode[ModeCur].TotOld						:= PackML.Admin.ModeCumulativeTime[ModeCur];	//Save the current timer total value
			
			PackML.Status.UnitModeChangeInProcess 		:= FALSE;
			PackML.Status.UnitModeRequested 			:= FALSE;
			PackML.Status.UnitModeCurrent 				:= PackML.Command.UnitMode;
		END_IF

	ELSIF PackML.Command.UnitModeChangeRequest AND (PackML.Status.UnitModeCurrent <> PackML.Command.UnitMode) THEN
		PackML.Status.UnitModeRequested					:= TRUE;
		PackML.Status.UnitModeChangeInProcess			:= TRUE;
	END_IF
	
END_ACTION
