(*From machine controller to macro module*)

TYPE
	t_HandlingToMacro : 	STRUCT 
		CommandC : t_ToMacroCmdCommonTag; (*Command tag common to all macromodules on bay*)
		Command1 : t_ToMacroCmdSingleTag; (*Command tag to first macromodule on bay*)
		Command2 : t_ToMacroCmdSingleTag; (*Command tag for second macromodule on bay*)
		Admin : t_ToMacroAdminTag; (*Admin tag common*)
	END_STRUCT;
	t_ToMacroCmdCommonTag : 	STRUCT 
		Bool1 : BYTE; (*0 - Door unlock request, 1 - Step cam value*)
		Bool2 : BYTE; (*Spare*)
		ShiftOffset : UINT; (*Offset for macromodule shift register*)
		AngPos : UINT; (*Angular position of bay on carousel [0 - 360°]*)
		BayConfig : BYTE; (*0 - Flexible, 1 - Vacuum pump, 2 - Fumes extractor, 3 - On the fly engage*)
		BayCmd : BYTE; (*0 - Enable rephase, 1 - Prepare for engage, 2 - Enable stop, 3 - Jog command*)
		GroupType : INT; (*Group type*)
		CustInt : UINT; (*Custom data - unsigned integer*)
		FileManager : t_ToMacroFileManagerControl;
	END_STRUCT;
	t_ToMacroCmdSingleTag : 	STRUCT 
		UnitMode : UDINT; (*Unit Mode Target*)
		CntrlCmd : t_PackMLStateCommand; (*Control Command*)
		BoolArray : BYTE; (*0 - UnitModeChangeRequest, 1 - CmdChangeRequest, 2 - Enable*)
		InterfaceBool1 : BYTE; (*0 - PneumaticOk, 1 - BatteryMode, 2 - RestartMacro, 3 - GoToHome, 4 - GoToRecipe, 5 - Reset, 6 - ResetSafety, 7 - StartProcess*)
		InterfaceBool2 : BYTE; (*0 - StopProcess*)
		CustBool : BYTE; (*Custom data - boolean*)
		CustInt : ARRAY[0..1]OF INT; (*Custom data - integer*)
		CustReal : ARRAY[0..1]OF REAL; (*Custom data - real*)
	END_STRUCT;
	t_ToMacroFileManagerControl : 	STRUCT 
		BoolArray1 : BYTE; (*0 - RecFileCopy, 1 - RecFileDel, 2 - ConfigSave, 3 - RecipeLoad, 4 - RecipeRun, 5 - RecipeEdit, 6 - RecipeSave, 7 - RecipeDefault*)
		BoolArray2 : BYTE; (*Spare*)
		BoolArray3 : BYTE; (*Spare*)
		CopyDst : USINT; (*Destination recipe number in a copy operation*)
		CopySrc : USINT; (*Source recipe number in a copy operation*)
		DelNum : USINT; (*Number of recipe to delete*)
		ReadNum : USINT; (*Number of recipe to read or save*)
		Spare0 : USINT; (*Spare*)
		Name : STRING[25]; (*Recipe in edit description*)
	END_STRUCT;
	t_ToMacroAdminTag : 	STRUCT 
		FilterGlobal : t_AFState; (*Global alarm filter state*)
		MachDesignSpeed : REAL; (*Max recipe machine speed [unit per minute]*)
		Spare : REAL;
	END_STRUCT;
END_TYPE

(*From macromodule to machine controller*)

TYPE
	t_MacroToHandling : 	STRUCT 
		BayBool : BYTE; (*0 - Handling unlock request, 1 - Operator presence*)
		Group1Bool : BYTE; (*0 - Panel, 1 - Presence, 2, 3, 4 Macro type*)
		Group2Bool : BYTE; (*0 - Panel, 1 - Presence, 2, 3, 4 Macro type*)
		Spare0 : BYTE; (*Spare*)
		StatusC : t_FromMacroStatusCommonTag; (*Status tag common to all macromodules on bay*)
		Status1 : t_FromMacroStatusSingleTag; (*Status tag from first macromodule on bay*)
		Status2 : t_FromMacroStatusSingleTag; (*Status tag from second macromodule on bay*)
		Admin1 : t_FromMacroAdminTag; (*Admin tag from first macromodule on bay*)
		Admin2 : t_FromMacroAdminTag; (*Admin tag from second macromodule on bay*)
	END_STRUCT;
	t_FromMacroStatusCommonTag : 	STRUCT 
		FileManager : t_FromMacroFileManagerStatus;
	END_STRUCT;
	t_FromMacroStatusSingleTag : 	STRUCT 
		UnitModeCurrent : UDINT; (*Unit Mode in current use*)
		StateCurrent : UDINT; (*State in current use*)
		StateRequested : UDINT; (*Requested state*)
		MachSpeed : REAL; (*Set Point of Current Machine Speed [Unit of Measure: Primary packages/minute]*)
		CurMachSpeed : REAL; (*Current Machine Speed [Unit of Measure: Primary packages/minute]*)
		ServiceSpeed : UINT; (*Requested service speed (bpm)*)
		BoolArray : BYTE; (*0 - UnitModeRequested, 1 - UnitModeChangeInProgress, 2 - StateChangeInProgress, 3 - InitDone*)
		InterfaceBool1 : BYTE; (*0 - ServiceSpeedReq, 1 - Door, 2 - Emergency, 3 - Force, 4 - AtHome, 5 - AtRecipe, 6 - ProcessOk*)
		BayStatus : BYTE; (*0 - Reject*)
		RejectReason : BYTE; (*Reject reason*)
		OffCenter : UINT; (*Off center value*)
		CustBool : BYTE; (*Custom data - boolean*)
		Spare0 : BYTE; (*Spare*)
		CustInt : UINT; (*Custom data - integer*)
	END_STRUCT;
	t_FromMacroFileManagerStatus : 	STRUCT 
		BoolArray : BYTE; (*0 - CommandDone, 1 - CommandBusy, 2 - CommandError, 3 - InitDone*)
		Spare1 : BYTE; (*Spare*)
		Spare2 : BYTE; (*Spare*)
		Spare3 : BYTE; (*Spare*)
		RecInUse : USINT; (*Number of recipe in use*)
		RecInEdit : USINT; (*Number of recipe in edit*)
		ErrorCode : UINT; (*Error code from function block*)
		Spare4 : DINT; (*Spare*)
	END_STRUCT;
	t_FromMacroAdminTag : 	STRUCT 
		StopReasonID : UDINT; (*OMAC ID of the StopReason alarm*)
		TotalAlarmBoolArray1 : BYTE; (*0 - Abort, 1 - Stop, 2 - Hold, 3 - Suspend, 4 - QuickRamp, 5 - Red, 6 - Orange, 7 - Blue*)
		TotalAlarmBoolArray2 : BYTE; (*0 - White, 1 - Sound, 2 - AtLeast, 3 - CloseGate, 4 - NewBlue, 5 - NoAlarm, 6 - LowAlarm*)
		Spare1 : BYTE; (*Spare*)
		Spare2 : BYTE; (*Spare*)
	END_STRUCT;
END_TYPE
