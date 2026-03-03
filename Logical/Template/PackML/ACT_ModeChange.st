(********************************************************************
 * COPYRIGHT --  
 ********************************************************************
 * Program: PackML
 * File: ACT_ModeChange.st
 ********************************************************************
 * Perform the change of PackML mode
 ********************************************************************) 

ACTION ACT_ModeChange: 

	IF PackML.Status.UnitModeChangeInProcess THEN
		PackML.Status.UnitModeChangeInProcess 	:= FALSE;
		
	ELSIF PackML.Command.UnitModeChangeRequest AND (PackML.Status.UnitModeCurrent <> PackML.Command.UnitMode) THEN
		PackML.Status.UnitModeRequested 		:= TRUE;
		PackML.Status.UnitModeChangeInProcess 	:= TRUE;
				
		//Mode Transition			
		TmrModeTmp 								:= clock_ms();										//Save the current timer value
		TmrMode[ModeCur].TotOld 				:= PackML.Admin.ModeCumulativeTime[ModeCur];		//Save the current timer total value
		
		PackML.Status.UnitModeRequested 		:= FALSE;
		PackML.Status.UnitModeCurrent 			:= PackML.Command.UnitMode;
	END_IF

END_ACTION
