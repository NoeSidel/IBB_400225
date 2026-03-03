(********************************************************************
 * COPYRIGHT --  
 ********************************************************************
 * Program: PackML
 * File: ACT_CheckAbort.st
 ********************************************************************
 * Checks abort command or other abort conditions and performs the PackML state transition
 ********************************************************************) 

ACTION ACT_CheckAbort:

	IF PackML.Command.CmdChangeRequest AND PackML.Command.CntrlCmd = ABORT THEN
		PackML.Command.CntrlCmd	:= 0;
		StAborting				:= 0;
		TrxReasonID				:= REASON_EXT;
		NextState 				:= ABORTING;

	ELSIF Trx.AutoAborting THEN
		PackML.Command.CntrlCmd	:= 0;
		StAborting				:= 0;
		TrxReasonID				:= Trx.ReasonAborting;
		NextState 				:= ABORTING;

	ELSIF PackML.Admin.TotalAlarm.Abort THEN
		
		PackML.Command.CntrlCmd	:= 0;
		StAborting				:= 0;
		IF PackML.Admin.NumberAlarm.Abort <= MAX_ALARM THEN
			TrxReasonID			:= PackML.Admin.Alarm[PackML.Admin.NumberAlarm.Abort].ID;
		ELSE
			TrxReasonID			:= DUMMY_ALARM;
		END_IF
		NextState 				:= ABORTING;
	END_IF

END_ACTION
