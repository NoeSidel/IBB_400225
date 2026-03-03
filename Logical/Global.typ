(********************************************************************
 * COPYRIGHT --  
 ********************************************************************
 * File: Global.typ
 ********************************************************************
 * Global data types of project Demo_Sidel
 ********************************************************************)

TYPE
	t_MacroModule : 	STRUCT 
		Status : t_StatusTag;
		Command : t_CommandTag;
		Admin : t_AdminTag;
		Name : STRING[15];
		Presence : BOOL; (*module physically mounted on the machine*)
		Enable : BOOL; (*module active*)
		Panel : BOOL; (*Macromodule has a local panel*)
	END_STRUCT;
	t_CommandTag : 	STRUCT  (*Packtags Command structure*)
		UnitMode : UDINT; (*Unit Mode Target*)
		UnitModeChangeRequest : BOOL; (*Request Unit Mode Change*)
		MachSpeed : REAL; (*Current Machine Speed [Unit of Measure: Primary packages/minute]*)
		MaterialInterlocks : ARRAY[0..32]OF BOOL; (*Materials Ready*) (*CntrlCmd : DINT; (*Control Command*)
		CntrlCmd : t_PackMLStateCommand; (*Control Command*)
		CmdChangeRequest : BOOL; (*State Change Request*)
		RemoteInterface : t_CommandInterface; (*Data from parent macromodule*)
		FileManager : t_FileManagerControl; (*File manager control word*)
	END_STRUCT;
	t_StatusTag : 	STRUCT  (*Packtags Status structure*)
		UnitModeCurrent : UDINT := MODE_AUTO; (*Unit Mode in current use*)
		UnitModeRequested : BOOL; (*Requested Unit Mode Change*)
		UnitModeChangeInProcess : BOOL; (*Requested Unit Mode Change In Process*)
		StateCurrent : UDINT := ABORTED; (*Current State*)
		StateRequested : UDINT; (*Target State*)
		StateChangeInProcess : BOOL; (*State Change in Process*)
		GroupAbort : BOOL; (*Actual state is different than aborted and aborting*)
		GroupStop : BOOL; (*Actual state is different than aborted, aborting, stopping, stopped, clearing*)
		GroupExecute : BOOL; (*Actual state is one among execute, holding, held, unholding, suspending, suspended, unsuspending*)
		GroupHold : BOOL; (*Actual state is one among holding, held, unholding*)
		GroupSuspend : BOOL; (*Actual state is one among suspending, suspended, unsuspending*)
		MachSpeed : REAL; (*Set Point of Current Machine Speed [Unit of Measure: Primary packages/minute]*)
		CurMachSpeed : REAL; (*Current Machine Speed [Unit of Measure: Primary packages/minute]*)
		MaterialInterlocks : ARRAY[0..32]OF BOOL; (*Materials Ready*)
		EquipmentInterlock : t_StatusEquimentInterlock; (*Reason of suspended state*)
		RemoteInterface : t_StatusInterface; (*Data to the parent macromodule*)
		FileManager : t_FileManagerStatus; (*File manager status word*)
		InitDone : BOOL; (*Initialization done*)
		Product : ARRAY[0..1]OF t_StatusProduct; (*Product*)
	END_STRUCT;
	t_AdminTag : 	STRUCT 
		Parameter : ARRAY[0..10]OF t_Descriptor; (*Machine parameters*)
		Alarm : ARRAY[0..MAX_ALARM]OF t_Alarm;
		StopReason : t_Alarm; (*First alarm captured during an abort, held, suspended or stop event*)
		TotalAlarm : t_TotalAlarm; (*Cumulative alarm bit*)
		NumberAlarm : t_NumberAlarm;
		FilterGlobal : t_AFState; (*Global alarm filter state*)
		ModeCurrentTime : ARRAY[1..3]OF DINT; (*Current amount of time in any defined unit mode [s]*)
		ModeCumulativeTime : ARRAY[1..3]OF DINT; (*Cumulative amount of time in any defined unit mode [s]*)
		StateCurrentTime : ARRAY[1..3,1..17]OF DINT; (*Current amount of time in any defined state in any particular mode [s]*)
		StateCumulativeTime : ARRAY[1..3,1..17]OF DINT; (*Cumulative amount of time in any defined state in any particular mode [s]*)
		ProdConsumedCount : ARRAY[0..10]OF t_ProductCount; (*Number materials used/consumed*)
		ProdProcessedCount : ARRAY[0..10]OF t_ProductCount; (*Number of total products processed (good or defective)*)
		ProdDefectiveCount : ARRAY[0..10]OF t_ProductCount; (*Number of products rejected or defective*)
		MachDesignSpeed : REAL; (*Max recipe machine speed [unit per minute]*)
	END_STRUCT;
	t_FileManagerStatus : 	STRUCT 
		CommandDone : BOOL; (*Command done*)
		CommandBusy : BOOL; (*Execution in progress*)
		CommandError : BOOL; (*Error executing command*)
		InitDone : BOOL; (*File manager initialized*)
		Alarm : t_FileManagerStatusBit;
		Config : t_FileManagerStatusBit;
		Stats : t_FileManagerStatusBit;
		RecInUse : USINT; (*Number of recipe in use*)
		RecInEdit : USINT; (*Number of recipe in edit*)
		Name : STRING[25]; (*Recipe in edit description*)
		ProductID : UINT; (*Recipe in edit product ID*)
		ErrorCode : UINT; (*Error code from function block*)
		ErrorState : t_FileManagerError; (*State where error happened*)
		RecPresent : ARRAY[1..REC_NUM_MAX]OF BOOL; (*Array of recipes in the controller*)
		RecName : ARRAY[1..REC_NUM_MAX]OF STRING[25]; (*Array of recipes names*)
		RecProductID : ARRAY[1..REC_NUM_MAX]OF UINT; (*Array of recipes product ID*)
		RecNameTrigger : BOOL; (*Bit toggled every time RecName is updated*)
		RecRunTrigger : BOOL; (*Bit toggled every time a recipe is put in run*)
		FirstLoad : BOOL;
	END_STRUCT;
	t_FileManagerStatusBit : 	STRUCT 
		Ok : BOOL; (*File load successfull*)
		Default : BOOL; (*Default file created*)
		Fail : BOOL; (*Falied creating default file*)
	END_STRUCT;
	t_FileManagerControl : 	STRUCT 
		FolderCreate : BOOL; (*Create recipes folder*)
		ConfigLoad : BOOL; (*Load configuration*)
		ConfigSave : BOOL; (*Save configuration*)
		RecipeLoad : BOOL; (*Load recipe into temporary location*)
		RecipeRun : BOOL; (*Copy recipe from temporary location to edit and run*)
		RecipeEdit : BOOL; (*Copy recipe from temporary location to edit*)
		RecipeSave : BOOL; (*Save recipe*)
		RecipeDefault : BOOL; (*Save default recipe*)
		AlarmLoad : BOOL; (*Load alarm*)
		AlarmSave : BOOL; (*Save alarm*)
		StatsLoad : BOOL; (*Load statistics*)
		StatsSave : BOOL; (*Save statistics*)
		RecFileCopy : BOOL; (*Copy recipe file*)
		RecFileDel : BOOL; (*Delete recipe file*)
		RecFileList : BOOL; (*Create a list of recipes*)
		CopyDst : USINT; (*Destination recipe number in a copy operation*)
		CopySrc : USINT; (*Source recipe number in a copy operation*)
		DelNum : USINT; (*Number of recipe to delete*)
		ReadNum : USINT; (*Number of recipe to read or save*)
		Name : STRING[25]; (*Recipe in edit description*)
		ProductID : UINT; (*Recipe in edit product ID*)
	END_STRUCT;
	t_PackMLStateCommand : 
		(
		UNDEFINED_Command := 0, (*PackML State Command 0*)
		RESET := 1, (*PackML State Command 1*)
		START := 2, (*PackML State Command 2*)
		STOP := 3, (*PackML State Command 3*)
		HOLD := 4, (*PackML State Command 4*)
		UNHOLD := 5, (*PackML State Command 5*)
		SUSPEND := 6, (*PackML State Command 6*)
		UNSUSPEND := 7, (*PackML State Command 7*)
		ABORT := 8, (*PackML State Command 8*)
		CLEAR := 9 (*PackML State Command 9*)
		);
	t_Alarm : 	STRUCT 
		ID : UDINT; (*OMAC: ID if the alarm*)
		Value : UDINT; (*OMAC: Value of the alarm, used with ID*)
		Managed : BOOL; (*Alarm is managed*)
		Set : BOOL; (*Condition to set the alarm*)
		Active : BOOL; (*Alarm is active*)
		HmiGlobal : BOOL; (*HMI_Trigger for machine HMI*)
		HmiLocal : BOOL; (*HMI_Trigger for MacroModule HMI*)
		AutoLatch : BOOL; (*Alarm needs reset to disappear*)
		Abort : BOOL; (*Send abort PackML command*)
		Stop : BOOL; (*Send stop PackML command*)
		Hold : BOOL; (*Send hold PackML command*)
		Suspend : BOOL; (*Send suspend PackML command*)
		Complete : BOOL; (*Send complete PackML command*)
		QuickRamp : BOOL; (*Stop machine with quick ramp*)
		Blue : BOOL; (*Turn on blue lamp*)
		AcousticSignal : BOOL; (*Turn on siren*)
		AlwaysDisplayed : BOOL; (*Alarm is always displayed, regardless filter*)
		QueueWeight : DINT; (*Weight in queue*)
	END_STRUCT;
	t_TotalAlarm : 	STRUCT 
		Abort : BOOL; (*Alarms with abort behaviour*)
		Stop : BOOL; (*Alarms with stop behaviour*)
		Complete : BOOL; (*Alarms with complete behaviour*)
		Hold : BOOL; (*Alarms with hold behaviour*)
		Suspend : BOOL; (*Alarms with suspend behaviour*)
		QuickRamp : BOOL; (*Alarms with quick ramp behaviour*)
		Blue : BOOL; (*Alarms with blue lamp request*)
		NewBlue : BOOL; (*Alarms with blue lamp request not acknowledged*)
		Sound : BOOL; (*Alarms with sound behaviour*)
		AtLeast : BOOL; (*At least one alarm is active*)
		CloseGate : BOOL; (*At least one close gate alarm is active*)
		NoMaterial : BOOL; (*At least one no material alarm is active*)
		LowMaterial : BOOL; (*At least one low material alarm is active*)
		FilterLocal : t_AFState; (*Local alarm filter state*)
	END_STRUCT;
	t_NumberAlarm : 	STRUCT 
		Abort : UINT; (*Number of one alarm active with abort behaviour*)
		Stop : UINT; (*Number of one alarm active with stop behaviour*)
		Complete : UINT; (*Number of one alarm active with complete behaviour*)
		Hold : UINT; (*Number of one alarm active with hold behaviour*)
		Suspend : UINT; (*Number of one alarm active with suspend behaviour*)
		QuickRamp : UINT; (*Number of one alarm active with quick ramp behaviour*)
		Blue : UINT; (*Number of one alarm active with blue lamp request*)
	END_STRUCT;
	t_Descriptor : 	STRUCT 
		ID : DINT; (*ID value*)
		Name : STRING[50]; (*Name*)
		Unit : STRING[50]; (*Unit of measure*)
		Value : REAL; (*Value*)
	END_STRUCT;
	t_StatusEquimentInterlock : 	STRUCT 
		Blocked : BOOL; (*The suspended state is due to a downstream system problem*)
		Starved : BOOL; (*The suspended state is due to an upstream system problem*)
	END_STRUCT;
	t_StatusProduct : 	STRUCT 
		ProductID : DINT; (*Product in current use*)
		ProcessVariables : ARRAY[0..20]OF t_Descriptor; (*Process variables*)
	END_STRUCT;
	t_StatusInterface : 	STRUCT 
		ServiceSpeed : UINT; (*Requested service speed (bpm)*)
		ServiceSpeedReq : BOOL; (*Request service speed (bpm)*)
		Door : BOOL; (*At least one door is open*)
		Emergency : BOOL; (*At least one emergency is pressed*)
		Force : BOOL; (*At least one variable is forced either on or off*)
		AtHome : BOOL; (*Macromodule is at home position*)
		AtRecipe : BOOL; (*Macromodule is at recipe position*)
		ProcessOk : BOOL; (*Process is running*)
		OperatorPresence : BOOL; (*Operator presence*)
		MacroType : USINT; (*Macromodule type (0 = none, 1 = roll, 2 = psl, 3 = cold glue, 4 = hot melt)*)
	END_STRUCT;
	t_CommandInterface : 	STRUCT 
		PneumaticOk : BOOL; (*Pneumatic circuit pressurized*)
		BatteryMode : BOOL; (*Ups is in battery mode*)
		RestartMacro : BOOL; (*Restart macro module*)
		GoToHome : BOOL; (*Move macromodule to home position*)
		GoToRecipe : BOOL; (*Move macromodule to recipe position*)
		Reset : BOOL; (*Alarm reset*)
		ResetSafety : BOOL; (*Safety reset*)
		StartProcess : BOOL; (*Start process*)
		StopProcess : BOOL; (*Stop process*)
	END_STRUCT;
	t_Transitions : 	STRUCT  (*Other conditions of the transitions*)
		Resetting : BOOL; (*Other conditions for the transition from STOPPED to RESETTING*)
		Idle : BOOL; (*Other conditions for the transition from RESETTING to IDLE*)
		Starting : BOOL; (*Other conditions for the transition from IDLE to STARTING*)
		Execute : BOOL; (*Other conditions for the transition from STARTING to EXECUTE*)
		Holding : BOOL;
		Suspending : BOOL;
		Completing : BOOL;
		Held : BOOL;
		Unholding : BOOL; (*Other conditions for the transition from HELD to UNHOLDING*)
		UnholdExe : BOOL; (*Other conditions for the transition from UNHOLDING to EXECUTE*)
		Suspended : BOOL;
		Unsuspending : BOOL;
		UnsuspendExe : BOOL;
		Complete : BOOL;
		CompReset : BOOL;
		Aborted : BOOL;
		Clearing : BOOL;
		ClearStopped : BOOL; (*Other conditions for the transition from CLEARING to STOPPED*)
		Stopped : BOOL; (*Other conditions for the transition from STOPPING to STOPPED*)
		ReasonSuspending : UDINT; (*Reason ID for suspending condition*)
		AutoSuspending : BOOL; (*Suspending condition inherited from son*)
		ReasonHolding : UDINT; (*Reason ID for holding condition*)
		AutoHolding : BOOL; (*Holding condition inherited from son*)
		ReasonStopping : UDINT; (*Reason ID for stopping condition*)
		AutoStopping : BOOL; (*Stopping condition inherited from son*)
		ReasonAborting : UDINT; (*Reason ID for aborting condition*)
		AutoAborting : BOOL; (*Aborting condition inherited from son*)
		ReasonCompleting : UDINT; (*Reason ID for completing condition*)
		AutoCompleting : BOOL; (*Completing condition inherited from son*)
		TotalHolding : BOOL; (*Cumulative conditions to send HOLD command*)
		TotalSuspending : BOOL; (*Cumulative conditions to send SUSPEND command*)
		TotalUnsuspending : BOOL; (*Cumulative conditions to send UNSUSPEND command*)
		TotalCompleting : BOOL; (*Cumulative conditions for the transition from EXECUTE to COMPLETING*)
	END_STRUCT;
	t_AFState : 
		(
		AF_ABORT,
		AF_STOP,
		AF_WARNING
		);
	t_FileManagerState : 
		(
		FOLDER_CREATE,
		FILE_NAME_FETCH,
		CONFIG_LOAD,
		CONFIG_SAVE,
		ALARM_LOAD,
		ALARM_SAVE,
		RECIPE_LOAD,
		RECIPE_SAVE,
		RECIPE_EDIT,
		RECIPE_RUN,
		RECIPE_COPY,
		RECIPE_DELETE,
		RECIPE_LIST,
		STATS_LOAD,
		STATS_SAVE,
		STATS_CHECK
		);
	t_FileListState : 
		(
		OPEN_DIRECTORY,
		CLEAR_ARRAY,
		READ_NAME,
		MAKE_LIST,
		CLOSE_DIRECTORY,
		FILE_LIST_IDLE
		);
	t_FileManagerError : 
		(
		NO_ERROR,
		ERR_FOLDER_CREATE,
		ERR_CONFIG_LOAD,
		ERR_CONFIG_SAVE,
		ERR_ALARM_LOAD,
		ERR_ALARM_SAVE,
		ERR_RECIPE_LOAD,
		ERR_RECIPE_SAVE,
		ERR_RECIPE_COPY,
		ERR_RECIPE_DEL,
		ERR_LIST_OPEN,
		ERR_LIST_READ_NAME,
		ERR_LIST_READ_DESC,
		ERR_LIST_CLOSE,
		ERR_STATS_LOAD,
		ERR_STATS_SAVE
		);
	t_TimerStateMode : 	STRUCT 
		TotOld : DINT; (*History*)
	END_STRUCT;
	t_IpAddress : 	STRUCT  (*Ip address structure - adr1.adr2.adr3.adr4*)
		Adr1 : USINT; (*adr1.x.x.x*)
		Adr2 : USINT; (*x.adr2.x.x*)
		Adr3 : USINT; (*x.x.adr3.x*)
		Adr4 : USINT; (*x.x.x.adr4*)
	END_STRUCT;
	t_PlatesFM : 	STRUCT  (*Plates FM interface*)
		Status : t_PlatesFMStatusTag;
		Command : t_PlatesFMCommandTag;
	END_STRUCT;
	t_PlatesFMCommandTag : 	STRUCT  (*Plates FM command structure*)
		FileManager : t_FileManagerControl; (*File manager control word*)
	END_STRUCT;
	t_PlatesFMStatusTag : 	STRUCT  (*Plates FM status structure*)
		FileManager : t_FileManagerStatus; (*File manager status word*)
	END_STRUCT;
	t_ProductCount : 	STRUCT 
		ID : DINT; (*ID value*)
		Name : STRING[50]; (*Name*)
		Unit : STRING[50]; (*Unit of measure*)
		Count : DINT; (*Counter*)
		AccCount : DINT; (*Accumulative counter*)
	END_STRUCT;
END_TYPE
