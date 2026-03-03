(********************************************************************
 * COPYRIGHT -- SIDEL SPA
 ********************************************************************
 * Package: 09_HMI
 * File: HMI_Manager_typ.typ
 ********************************************************************
 * Data types of package 09_HMI
 ********************************************************************)

TYPE
	t_HMIStatsCount : 	STRUCT 
		ResetTot : BOOL; (*Reset total counter*)
		ResetPartial : BOOL; (*Reset partial counter*)
	END_STRUCT;
	t_HMIMovements : 	STRUCT 
		Automatic : BOOL; (*Go to recipe position*)
		PositiveSafe : BOOL; (*Up - forward manual with limit cheking*)
		NegativeSafe : BOOL; (*Down - backward manual with limit checking*)
		PositiveUnsafe : BOOL; (*Up - forward manual without limit cheking*)
		NegativeUnsafe : BOOL; (*Down - backward manual without limit checking*)
		Home : BOOL; (*Go to home position*)
		FirstHome : BOOL; (*Set first home position*)
		SaveToRecipe : BOOL; (*Copy actual position to recipe setpoint*)
		SaveMin : BOOL; (*Save to module current minimum position (mm and analog)*)
		SaveMax : BOOL; (*Save to module current maximum position (mm and analog)*)
		Pos : REAL; (*Actual position (mm)*)
		AnalogPos : REAL; (*Actual analog value (V)*)
		EncoderPos : DINT; (*Actual encoder value (pts)*)
		Fault : BOOL; (*Module is in fault*)
		OnPosLimit : BOOL; (*Module on positive limit switch*)
		OnNegLimit : BOOL; (*Module on negative limit switch*)
		AutoActive : BOOL; (*Module going to recipe position*)
		HomeActive : BOOL; (*Module going to home position*)
		Moving : BOOL; (*Module in movement*)
		WithEncoder : BOOL; (*Motor with encoder*)
	END_STRUCT;
	t_HMIAxis : 	STRUCT 
		JogFwd : BOOL; (*Jog forward*)
		JogBack : BOOL; (*Jog backward*)
		FirstHome : BOOL; (*First home*)
		CmdPos : BOOL; (*Go to position*)
		SetPos : REAL; (*Setpoint position during positioning (deg)*)
		ReleaseBrake : BOOL; (*Release brake*)
		ActPos : REAL; (*Actual position (deg)*)
		ActTorque : REAL; (*Actual torque (%)*)
		ActTemp : REAL; (*Actual temperature (°C)*)
		FirstHomeDone : BOOL; (*First home done*)
		BrakeReleased : BOOL; (*Brake released*)
		Fault : BOOL; (*Module is in fault*)
	END_STRUCT;
	t_HMIFileManager : 	STRUCT 
		RecipeLoadEdit : BOOL; (*Load recipe in edit*)
		RecipeLoadRun : BOOL; (*Load recipe in edit and run*)
		RecipeSave : BOOL; (*Save recipe*)
		RecipeDel : BOOL; (*Delete recipe*)
		RecipeCopy : BOOL; (*Copy recipe*)
		ConfigLoad : BOOL; (*Load machine configuration*)
		ConfigSave : BOOL; (*Save machine configuration*)
		Destination : USINT; (*Destination recipe number in a copy operation*)
		Source : USINT; (*Source recipe number in a copy operation*)
		SelectedNum : USINT; (*Number of selected recipe*)
		SelectedName : STRING[25]; (*Name of selected recipe*)
		SelectedProductID : UINT; (*ProductID of selected recipe*)
		NumberInEdit : USINT; (*Number of recipe in edit*)
		NameInEdit : STRING[25]; (*Name of recipe in edit*)
		ProductIDInEdit : UINT; (*Product ID of recipe in edit*)
		NumberInUse : USINT; (*Number of recipe in use*)
		NameInUse : STRING[25]; (*Name of recipe in use*)
		ProductIDInUse : UINT; (*Product ID of recipe in use*)
		NameRename : STRING[25]; (*New name of recipe*)
		ProductIDRename : UINT; (*New product ID of recipe*)
		NameArray : ARRAY[1..REC_NUM_MAX]OF STRING[25]; (*Array of recipe name*)
		NumArray : ARRAY[1..REC_NUM_MAX]OF STRING[3]; (*Array of recipe number*)
		ProductIDArray : ARRAY[1..REC_NUM_MAX]OF UINT; (*Array of recipe ProductID*)
		ShowArray : ARRAY[1..REC_NUM_MAX]OF USINT; (*Array of visibility of recipes (0 = show, 2 = hide)*)
		MinRecPresent : USINT; (*Lowest number of recipe present*)
		MaxRecPresent : USINT; (*Highest number of recipe present*)
		LedRecipeSave : t_HMIFileManagerLed; (*Led - Recipe save*)
		LedRecipeOther : t_HMIFileManagerLed; (*Led - Recipe delete, copy, load*)
		LedConfigSave : t_HMIFileManagerLed; (*Led - Configuration save*)
	END_STRUCT;
	t_HMIFileManagerLed : 	STRUCT 
		Done : BOOL; (*Operation done*)
		Busy : BOOL; (*Operation in progress*)
		Error : BOOL; (*Operation failed*)
	END_STRUCT;
	t_HMIStatusButton : 	STRUCT 
		Cmd : BOOL; (*Command from HMI*)
		Status : BOOL; (*Button background status*)
		Enable : BOOL; (*Button enabled*)
	END_STRUCT;
	t_HMIAlarm : 	STRUCT 
		Emergency : BOOL; (*At least one emergency is pressed*)
		Door : BOOL; (*At least one door is open*)
		DoorFaulty : BOOL; (*At least one door is faulty*)
		DoorConfirmed : BOOL; (*At least one door is closed, unlocked and confirmed*)
		DoorNotConfirmed : BOOL; (*At least one door is closed and waiting for confirmation*)
		Jog : BOOL; (*At least one jog is plugged*)
		Alarm : BOOL; (*At least one alarm is present*)
		Force : BOOL; (*At least one variable is forced either on or off*)
	END_STRUCT;
	t_HMIZone : 	STRUCT 
		Alarm : BOOL; (*Error in zone*)
		Closed : BOOL; (*All guards of the zone are closed and locked*)
		FeedBackFault : BOOL; (*Unused*)
		Locked : BOOL; (*All doors in the zone are locked and no locking request is in progress*)
		LockSafety : BOOL; (*Error locking the doors in the zone*)
		ShortSafety : BOOL; (*Safe channel input not ok*)
		UnlockCommand : BOOL; (*Unlock request from operator*)
		Unlocked : BOOL; (*All doors in the zone are unlocked and no unlocking request is in progress*)
		UnlockEnable : BOOL; (*Allow the operator to lock/unlock the door*)
		UnlockRequest : BOOL; (*Unlocking in progress*)
		UnlockSafety : BOOL; (*Error unlocking the doors in the zone*)
	END_STRUCT;
	t_HMIGuard : 	STRUCT 
		Confirm : BOOL; (*Guard is closed and awaiting for confirmation*)
		Open : BOOL; (*Guard unlocked and open*)
		Unlock : BOOL; (*Door unlocked*)
		Lock1oo2 : BOOL; (*Guard closed and locked on safety but open on diagnostic*)
		LockSafety : BOOL; (*Safety error during locking*)
		ShortCircuit : BOOL; (*Short circuit on diagnostic input*)
	END_STRUCT;
	t_HMIJog : 	STRUCT 
		Plugged : BOOL; (*Jog plugged in*)
		Stop : BOOL; (*Jog stop pushbutton pressed*)
		ShCircPlug : BOOL; (*Plugged in input safe channel not ok*)
		ShCircStop : BOOL; (*Stop pushbutton input safe channel not ok*)
	END_STRUCT;
	t_HMIEmergency : 	STRUCT 
		Pressed : BOOL; (*Emergency pressed*)
		ShortCircuit : BOOL; (*Safe channel not ok*)
	END_STRUCT;
	t_HMIBeacon : 	STRUCT 
		Test : t_HMIStatusButton;
		Lamp : ARRAY[1..6]OF USINT;
	END_STRUCT;
	t_HMIUser : 	STRUCT 
		Actual : USINT; (*Actual user logged in*)
		Requested : USINT; (*User requested from main panel*)
		Login : BOOL; (*Login push button*)
		Logout : BOOL; (*Logout push button*)
		LoginEnable : BOOL; (*Login page enable*)
	END_STRUCT;
	t_HMILubrication : 	STRUCT 
		Test : BOOL; (*Test lubrication*)
		EnableTest : BOOL; (*Enable test lubrication pushbutton*)
		Active : BOOL; (*Lubrication running*)
		Fault : BOOL; (*Lubrication is in fault*)
		Empty : BOOL; (*Lubrication cartridge is empty*)
		TurnsCount : UDINT; (*Axis turns counter*)
		PulsesCount : USINT; (*Lubrication pulses counter*)
	END_STRUCT;
	t_HMIDeviceTestCmd : 	STRUCT 
		ActPos : REAL; (*Actual position (deg)*)
		ActTorque : REAL; (*Actual torque (%)*)
		ActTemp : REAL; (*Actual temperature (°C)*)
		ReleaseBrake : BOOL; (*Release brake*)
		BrakeReleased : BOOL; (*Brake released*)
		BrakeShow : BOOL; (*Show brake command*)
		Fault : BOOL; (*Module is in fault*)
		JogSpeed : UINT; (*Jog speed (bpm)*)
		JogFwd : BOOL; (*Jog forward*)
		JogBack : BOOL; (*Jog backward*)
		SetPos : REAL; (*Target position*)
		GoToPos : BOOL; (*Go to position*)
		MaxSetPos : UINT; (*Upper limit of "set position" field *)
		FirstHome : BOOL; (*First home*)
		FirstHomeDone : BOOL; (*First home done*)
		FirstHomeShow : BOOL; (*Show first home command*)
		FirstHomeEnable : BOOL; (*Enable first home pushbutton*)
		IsHomed : BOOL; (*Axis is homed*)
		Powered : BOOL; (*Module is powered*)
		Enabled : BOOL; (*Module is enabled*)
		InMovement : BOOL; (*Module is in movement*)
		InitDone : BOOL; (*Initialization done*)
		SyncActive : BOOL; (*Module is in sync with master*)
	END_STRUCT;
	t_HMITpmValuesInt : 	STRUCT 
		Actual : INT; (*Actual value*)
		Max : INT; (*Max value*)
		Min : INT; (*Min value*)
		Nominal : INT; (*Nominal value*)
		NominalShow : BOOL; (*Show nominal value*)
	END_STRUCT;
	t_HMITpmValuesReal : 	STRUCT 
		Actual : REAL; (*Actual value*)
		Max : REAL; (*Max value*)
		Min : REAL; (*Min value*)
		Nominal : REAL; (*Nominal value*)
		NominalShow : BOOL; (*Show nominal value*)
	END_STRUCT;
	t_HMIReject : 	STRUCT 
		Mode : USINT := 1; (*Reject mode (0 = off; 1 = auto; 2 = manual)*)
		Enable : BOOL := TRUE; (*Enable reject*)
		RejectCount : UINT; (*Rejected counter since last reset*)
		ResetCount : BOOL; (*Reset rejected counter*)
		EnableAlarm : BOOL := TRUE; (*Enable the max reject alarm*)
		BasketMax : UINT; (*Error threshold of items in the reject basket*)
		BasketThreshold : USINT; (*Warning threshold of items in the reject basket - scaled 0 - 100%*)
		BasketActual : USINT; (*Number of items in the reject basket - scaled 0 - 100%*)
	END_STRUCT;
	t_HMIBarButton : 	STRUCT 
		Present : BOOL; (*Button present*)
		Enable : BOOL; (*Button enabled*)
		State : BOOL; (*Button state*)
		Cmd : BOOL; (*Button command*)
	END_STRUCT;
	t_HMIModuleDiag : 	STRUCT 
		Sel : USINT; (*Selected module*)
		SelMax : USINT; (*Max number of avaliable modules*)
		Status : t_ModuleSW; (*Status word*)
		Enable : BOOL;
	END_STRUCT;
	t_PreventiveMaintenance : 	STRUCT 
		ProductTime : DINT; (*Machine production time [s]*)
		RotTime : DINT; (*Machine rotation time [s]*)
		CycleEnded : BOOL; (*Cycle ended (not used)*)
	END_STRUCT;
	t_HMISafetyRemoteControl : 	STRUCT 
		AckSk : t_HMIStatusButtonBlink;
		AckUdid1 : t_HMIStatusButtonBlink;
		AckUdid2 : t_HMIStatusButtonBlink;
		AckUdid3 : t_HMIStatusButtonBlink;
		AckUdid4 : t_HMIStatusButtonBlink;
		AckUdidN : t_HMIStatusButtonBlink;
		AckFw : t_HMIStatusButtonBlink;
		Test : t_HMIStatusButtonBlink;
		Scan : t_HMIStatusButtonBlink;
		DownloadApp : t_HMIStatusButtonBlink;
		ChangePw : BOOL; (*Change SafeKEY password*)
		Password : STRING[16]; (*SafeKEY password*)
		NewPassword : STRING[16]; (*SafeKEY new password*)
		OsState : UDINT; (*Status of the safety application*)
		Crc : UDINT; (*Safe project CRC*)
		DateTime : STRING[15]; (*Date and time of safe plc as string*)
		Author : STRING[32]; (*Safe project author*)
		IdMissing : STRING[80]; (*Safety address of missing modules*)
		IdMismatch : STRING[80]; (*Safety address of replaced modules*)
		IdDiffFw : STRING[80]; (*Safety address of modules with different firmware*)
		Led : t_SafeLed; (*Safe plc status led information*)
		PageActive : BOOL; (*Safety remote control page is active*)
		ShowPage : BOOL; (*Display page on hmi*)
		Status : UINT; (*Remote control status*)
	END_STRUCT;
	t_HMIStatusButtonBlink : 	STRUCT  (*Push button state*)
		Enable : BOOL; (*Enable*)
		LampOn : BOOL; (*On fixed*)
		LampBlink : BOOL; (*Blinking*)
		Cmd : BOOL; (*Cmd*)
	END_STRUCT;
END_TYPE
