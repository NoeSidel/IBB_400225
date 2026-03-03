
TYPE
	t_HMIMc : 	STRUCT 
		FileManager : t_HMIFileManager; (*File manager*)
		Shift : t_HMIShiftManager; (*Shift *)
		Speed : t_HMISpeed; (*Speed manager*)
		Alarm : t_HMIAlarm; (*Cumulative alarm*)
		Reject : t_HMIMcReject; (*Bottle reject*)
		Interlock : t_HMIMcInterlock; (*Interlock*)
		ChangeFormat : t_HMIMcChangeFormat; (*Change format*)
		Panel : t_HMIMcPanel;
		Stats : t_HMIMCStatistics; (*Counters*)
		TPM : t_HMIMCTpm;
		CommandBar : t_HMIMcCommandBar; (*Command bar*)
		BypassAlarm : t_HMIMcBypassAlarm; (*Bypass alarm*)
		PrevMaint : t_PreventiveMaintenance; (*Preventive maintenance*)
		Bay : ARRAY[1..MAX_BAY]OF t_HMIMcBay; (*Bay*)
		HotMeltAux : t_HMIMcHotMeltAux; (*Hot Melt reinforcement*)
		ConvXchg : t_HMIMcConvXchg; (*Exchange signal with conveyor*)
		Batch : t_HMIMcBatch; (*Batch counter*)
		GroupTypeSel : ARRAY[1..MAX_BAY]OF BOOL; (*Group type selection command*)
		ActPressure : UINT; (*Actual air pressure at infeed (mbar)*)
		ActAirFlow : UDINT; (*Actual compressed air flow at infeed (Nm3/h)*)
		ActPower : UDINT; (*Total Active Power (W)*)
		EditMinPressure : BOOL := FALSE; (*Enable edit of minimum pressure parameter*)
		OmacState : UDINT; (*Current machine controller OMAC state*)
		OmacMode : UDINT; (*Current machine controller OMAC mode*)
		Reset : BOOL; (*Alarm reset*)
		PageTest : BOOL; (*Page test is active*)
		Beacon : t_HMIBeacon;
		BeaconLocal : t_HMIBeacon;
		ActualDateTime : STRING[80]; (*Actual date and time from hmi*)
		TimeZoneOffset : INT; (*Time zone offset (min)*)
		ActUser : USINT; (*Actual user logged in*)
		Startup : t_HMIMcStartup;
		Autostart : t_HMIMcAutostart;
		ModeSelector : USINT; (*Mode selector (0: none, 1: auto, 2: jog, 3: manual)*)
	END_STRUCT;
	t_HMIShiftManager : 	STRUCT 
		Test : BOOL; (*Force shift register*)
		Shift : ARRAY[0..SHIFT_LEN_MAX]OF USINT; (*Shift register (bit: 0 - bottle presence, 1 - reject)*)
		CarouselIn : t_HMIMcShiftPhotocell; (*Bottle presence at carousel infeed photocell*)
		CarouselOut : t_HMIMcShiftPhotocell; (*Bottle presence at carousel outfeed photocell*)
	END_STRUCT;
	t_HMIMcShiftPhotocell : 	STRUCT 
		ResetCount : BOOL; (*Reset error counters*)
		DisableAlarm : BOOL := FALSE; (*Disable alarms*)
		Faulty : BOOL; (*Error detected*)
		AbsError : UINT; (*Actual number of absolute errors*)
		AlwaysTrue : UINT; (*Actual number of always true steps*)
	END_STRUCT;
	t_HMISpeed : 	STRUCT 
		ActualSpeedBPM : UINT; (*Actual speed (bpm)*)
		ActualSpeedBPH : UDINT; (*Actual speed (bph)*)
		SetProdSpeedBPH : UDINT; (*Production speed setpoint (bph)*)
		SetJogSpeedBPH : UDINT := 4800; (*Jog speed set point (bph)*)
		MaxJogSpeedBPH : UDINT; (*Maximum jog speed (bph)*)
		LineSpeed : UDINT; (*Speed set point from line (bph)*)
		LowSpeedReq : BOOL; (*Test - request low speed*)
		LowSpeedVal : UDINT; (*Test - low speed setpoint (bph)*)
		MediumSpeedReq : BOOL; (*Test - request medium speed*)
		MediumSpeedVal : UDINT; (*Test - medium speed setpoint (bph)*)
		HighSpeedReq : BOOL; (*Test - request high speed*)
		HighSpeedVal : UDINT; (*Test - high speed setpoint (bph)*)
		WidgetMode : BOOL; (*Widget machine mode (0 = auto; 1 = jog)*)
		WidgetSettings : BOOL; (*Widget machine mode settings*)
		WidgetShow : BOOL; (*Widget speeds visibility (0 = hide; 1 = visibile)*)
		UserSpeed : UDINT := 60000; (*User speed setpoint (bph)*)
		UserSpeedShow : BOOL; (*User speed setpoint visibility (0 = hide; 1 = visibile)*)
	END_STRUCT;
	t_HMIMcReject : 	STRUCT 
		StarActPos : REAL; (*Reject star actual position (deg)*)
		Consec : t_HMIMcRejectConsec;
		Ext : t_HMIReject;
	END_STRUCT;
	t_HMIMcRejectConsec : 	STRUCT 
		ResetCount : BOOL; (*Reset consecutive reject counter*)
		Count : UINT; (*Consecutive reject counter*)
	END_STRUCT;
	t_HMIMcChangeFormat : 	STRUCT 
		Automatic : t_HMIStatusButton; (*Go to recipe position*)
		Home : t_HMIStatusButton; (*Go to home position*)
		State : UINT; (*Change format state machine - actual state*)
	END_STRUCT;
	t_HMIMCStatistics : 	STRUCT 
		Infeed : t_HMIStatsCount; (*Bottles entered the machine*)
		Bottle : t_HMIStatsCount; (*Bottles produced by the machine*)
		BottlesLost : t_HMIStatsCount; (*Bottles lost in carousel*)
		Reject : t_HMIStatsCount; (*Bottles rejected by the machine*)
		RejectReason : t_HMIStatsCount; (*Bottles reject reason*)
		RejectExt : t_HMIStatsCount; (*Bottles rejected by external*)
		MachineTime : t_HMIStatsCount; (*Machine working time (min)*)
		ProductionTime : t_HMIStatsCount; (*Machine production time*)
		RecipeCount : t_HMIStatsCount; (*Bottles produced with recipe in edit*)
		PowerMeter : t_HMIStatsCount; (*Cumulative total active power (kWh)*)
		FlowMeter : t_HMIStatsCount; (*Cumulative air consumption (Nm3)*)
	END_STRUCT;
	t_HMIMCTpm : 	STRUCT 
		MachinePressure : t_HMITpmValuesInt; (*Machine pressure*)
	END_STRUCT;
	t_HMIMcCommandBar : 	STRUCT 
		GateOpen : t_HMIBarButton; (*Open infeed gate*)
		GateClose : t_HMIBarButton; (*Close infeed gate*)
		StartProcess : t_HMIBarButton;
		Conveyor : t_HMIBarButton; (*Start / Stop conveyor*)
		Guards : t_HMIBarButton; (*Lock / unlock safety guards*)
	END_STRUCT;
	t_HMIMcInterlock : 	STRUCT 
		IPAddress : STRING[16];
		Subnet : STRING[16];
		Gateway : STRING[16];
	END_STRUCT;
	t_HMIMcBypassAlarm : 	STRUCT 
		A157 : BOOL; (*157 - Station combination not valid*)
	END_STRUCT;
	t_HMIMcStartup : 	STRUCT 
		IntelliChangeover : BOOL := TRUE; (*Enable intelli changeover*)
		DisableLabeling : BOOL := FALSE; (*Disable labeling on all labeling stations*)
	END_STRUCT;
	t_HMIMcAutostart : 	STRUCT 
		MondayEn : BOOL := FALSE; (*Enable AutoControlOn on mondays*)
		MondayH : INT := 0; (*Time (hours) of AutoControlOn on modays*)
		MondayMin : INT := 0; (*Time (minutes) of AutoControlOn on mondays*)
		TuesdayEn : BOOL := FALSE;
		TuesdayH : INT := 0;
		TuesdayMin : INT := 0;
		WednesdayEn : BOOL := FALSE;
		WednesdayH : INT := 0;
		WednesdayMin : INT := 0;
		ThursdayEn : BOOL := FALSE;
		ThursdayH : INT := 0;
		ThursdayMin : INT := 0;
		FridayEn : BOOL := FALSE;
		FridayH : INT := 0;
		FridayMin : INT := 0;
		SaturdayEn : BOOL := FALSE; (*Enable AutoControlOn on saturdays*)
		SaturdayH : INT := 0; (*Time (hours) of AutoControlOn on saturdays*)
		SaturdayMin : INT := 0; (*Time (minutes) of AutoControlOn on saturdays*)
		SundayEn : BOOL := FALSE;
		SundayH : INT := 0;
		SundayMin : INT := 0;
	END_STRUCT;
	t_HMIMcBay : 	STRUCT 
		ReadyToRun1 : USINT; (*Group 1 is ready to run (0: gray, 1:red, 2:green)*)
		ReadyToRun2 : USINT; (*Group 2 is ready to run (0: gray, 1:red, 2:green)*)
		NoMaterial1 : USINT; (*Group 1 is without material (0: off, 1:steady on; 2: blinking)*)
		NoMaterial2 : USINT; (*Group 2 is without material (0: off, 1:steady on; 2: blinking)*)
	END_STRUCT;
	t_HMIMcHotMeltAux : 	STRUCT 
		ReadyToRun : USINT; (*Group 1 is ready to run (0: gray, 1:red, 2:green)*)
		NoMaterial : USINT; (*Group 1 is without material (0: off, 1:steady on; 2: blinking)*)
	END_STRUCT;
	t_HMIMcConvXchg : 	STRUCT 
		In : t_ConvLbr;
		Out : t_LbrConv;
	END_STRUCT;
	t_HMIMcBatch : 	STRUCT 
		Present : BOOL := TRUE; (*Feature present*)
		SetTarget : t_HMIStatusButton; (*Set bottles target - pushbutton*)
		Target : DINT; (*Target to reach*)
		BottlesLeft : DINT; (*Bottles left*)
	END_STRUCT;
END_TYPE

(*Panel*)

TYPE
	t_HMIMcPanel : 	STRUCT 
		Hide : t_HMIMcPanelHide;
		EnableRecipeLoad : BOOL; (*Enable recipe load pushbutton*)
		EnableRecipeEdit : BOOL; (*Enable recipe edit pushbutton*)
		EnableRecipeCopy : BOOL; (*Enable recipe copy pushbutton*)
		EnableRecipeDelete : BOOL; (*Enable recipe delete pushbutton*)
		EnableTestPage : BOOL; (*Enable test page pushbutton*)
		LifeBit : BOOL; (*Life bit*)
		MachineRunning : BOOL; (*Machine is running*)
		ScreenTouched : BOOL; (*Screen touched by operator*)
	END_STRUCT;
	t_HMIMcPanelHide : 	STRUCT 
		Speed : t_HMIMcSpeedHide; (*Speed*)
	END_STRUCT;
	t_HMIMcSpeedHide : 	STRUCT 
		Ramp2Dec : BOOL := TRUE; (*Time to decelerate machine in ramp 2*)
	END_STRUCT;
END_TYPE
