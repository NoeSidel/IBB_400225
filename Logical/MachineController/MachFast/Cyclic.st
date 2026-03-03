
PROGRAM _CYCLIC
		
	//Clock generator
	IF CycleOkRemote THEN
		gClock1	:= NetTimeRemote.19;
		gClock2	:= NetTimeRemote.18;
		gClock4	:= NetTimeRemote.17;	
	ELSE
		gClock1	:= NetTimeLocal.19;
		gClock2	:= NetTimeLocal.18;
		gClock4	:= NetTimeLocal.17;	
	END_IF
	
	//Actions
	ACT_Switchcam;
	ACT_ShiftManager;
	ACT_Reject;
	ACT_MacroXchg;
	ACT_HotMeltAux;
	ACT_Stats;
		
END_PROGRAM
