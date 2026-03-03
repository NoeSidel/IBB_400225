(********************************************************************
 * COPYRIGHT --  
 ********************************************************************
 * Program: PackML
 * File: ACT_CheckStop.st
 ********************************************************************
 * Checks stop command or other stop conditions and performs the PackML state transition
 ********************************************************************) 

ACTION ACT_CheckStop: 

	IF PackML.Command.CmdChangeRequest AND PackML.Command.CntrlCmd = STOP THEN
		PackML.Command.CntrlCmd	:= 0;
		StStopping				:= 0;
		TrxReasonID				:= REASON_EXT;
		NextState 				:= STOPPING;

	ELSIF Trx.AutoStopping THEN
		PackML.Command.CntrlCmd	:= 0;
		StStopping				:= 0;
		TrxReasonID				:= Trx.ReasonStopping;
		NextState 				:= STOPPING;

	ELSIF PackML.Admin.TotalAlarm.Stop THEN
		
		PackML.Command.CntrlCmd	:= 0;
		StStopping				:= 0;
		IF PackML.Admin.NumberAlarm.Stop <= MAX_ALARM THEN
			TrxReasonID			:= PackML.Admin.Alarm[PackML.Admin.NumberAlarm.Stop].ID;
		ELSE
			TrxReasonID			:= DUMMY_ALARM;
		END_IF
		NextState 				:= STOPPING;
	END_IF
	
END_ACTION
