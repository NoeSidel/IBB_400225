
TYPE
	t_HMIHandling : 	STRUCT 
		Carousel : t_HMIAxis;
		HeadLifting : t_HMIMovements;
		Worm : t_HMIAxis;
		Worm2 : t_HMIAxis;
		WormOut : t_HMIAxis;
		Star1In : t_HMIAxis;
		Star2In : t_HMIAxis;
		Star1Out : t_HMIAxis;
		Star2Out : t_HMIAxis;
		VMaster : t_HMIAxis;
		VStep : t_HMIAxis;
		Belt : t_HMIAxis;
		Plates : t_HMIPlates;
		VisionVer : t_HMIMovements;
		IBB : t_HMIIBB;
		Grease : t_HMILubrication;
		DeviceTest : t_HMIHandlingDeviceTest;
		ModuleDiag : t_HMIModuleDiag; (*Modules diagnostic*)
		MachPhase : t_HMIIBMachPhase; (*Machine phase*)
		Safety : t_HMIHandlingSafety; (*Safety*)
		Panel : t_HMIHandlingPanel;
		CommandBar : t_HMIHandlingCommandBar; (*Command bar*)
		BatteryMode : BOOL; (*UPS in battery mode*)
		PageDeviceTest : BOOL; (*Page device test is active*)
		PageIbbCounter : BOOL; (*Page IBB counter is active*)
		OmacState : UDINT; (*Current OMAC state*)
		OmacMode : UDINT; (*Current OMAC mode*)
		Startup : t_HMIHandlingStartup;
	END_STRUCT;
	t_HMIHandlingStartup : 	STRUCT 
		Coder : BOOL := TRUE;
		LabelCheck : BOOL := TRUE;
		Lighting : t_HMIBarButton;
		BrokenBottle : BOOL;
		BrokenBottleOut : BOOL;
		IBBCleaning : BOOL := FALSE; (*IBB cleaning*)
		Pyrometer : BOOL := TRUE;
	END_STRUCT;
	t_HMIHandlingSafety : 	STRUCT 
		Zone : ARRAY[2..7]OF t_HMIZone; (*Zone*)
		Guard : ARRAY[1..13]OF t_HMIGuard; (*Safety guard*)
		Emergency : ARRAY[1..15]OF t_HMIEmergency; (*Emergency on handling - OP*)
		EmgyCabinetControl : t_HMIEmergency; (*Emergency on cabinet - control side*)
		EmgyCabinetPower : t_HMIEmergency; (*Emergency on cabinet - power side*)
		Jog : ARRAY[2..8]OF t_HMIJog; (*Jog on handling - OP*)
		EmgyBay : ARRAY[1..MAX_BAY]OF t_HMIEmergency; (*Bay emergency*)
		JogBay : ARRAY[1..MAX_BAY]OF t_HMIJog; (*Bay jog*)
		GuardBay : ARRAY[1..MAX_BAY]OF t_HMIGuard; (*Bay guard*)
		PresenceBay : ARRAY[1..MAX_BAY]OF t_HMIGuard; (*Bay presence (flexible)*)
	END_STRUCT;
	t_HMIHandlingDeviceTest : 	STRUCT 
		Sel : t_HandlingDeviceTestSel;
		Cmd : t_HMIDeviceTestCmd;
	END_STRUCT;
	t_HandlingDeviceTestSel : 	STRUCT 
		Carousel : BOOL;
		Worm : BOOL;
		Worm2 : BOOL;
		WormOut : BOOL;
		Star1In : BOOL;
		Star2In : BOOL;
		Star1Out : BOOL;
		Star2Out : BOOL;
		Belt : BOOL;
	END_STRUCT;
	t_HMIPlates : 	STRUCT 
		SelPlate : t_HMISelPlate;
		AutoActive : BOOL; (*mode auto active*)
		JogFwd : BOOL; (*Jog forward*)
		JogBack : BOOL; (*Jog backward*)
		CamLoadReq : BOOL; (*request to load the new cam*)
		CamLoadActive : BOOL; (*Cam load in progress*)
		CamLoadDone : BOOL; (*Cam load succesfull*)
		CamLoadFault : BOOL; (*Fault during cam load*)
		CamCalcFault : BOOL; (*Fault during calculation of the cam*)
		CamList : STRING[2500]; (*Concatenated cam list*)
		CamListUpdate : BOOL; (*Update cam list*)
		CamNumberInUse : USINT; (*Number of cam in use*)
		CamNameInUse : STRING[25]; (*Name of cam in use*)
		HomeActive : BOOL; (*Home procedure is active*)
		HomeDone : BOOL; (*Home procedure completed*)
		Fault : BOOL; (*Module is in fault*)
		CommFault : BOOL; (*Communication is in fault*)
		Enable : t_HMIPlatesEnable;
		SendParReq : BOOL; (*??? send parameters ??*)
		SendOffsetReq : BOOL;
		SysInitReq : BOOL;
		CameraIpAddrST : STRING[15]; (*IpAddressST*)
		CameraIpAddrDW : DWORD; (*IpAddressDW*)
		CameraRecM5 : INT; (*RecipeM5*)
		CameraTOutErr : BOOL; (*TimeOutErr*)
		CameraNumRecErr : BOOL; (*NumRecipeErr*)
		CameraRecM5Ok : BOOL; (*RecipeM5ok*)
		CameraSetupType : BOOL := TRUE; (*SetupType*)
		CameraResetMachine : BOOL; (*//Reset*) (*ResetMachine*)
		NetProblemFromPlate : INT; (*Start problem from this number of the plates*)
		NetProblemToPlate : INT; (*The end of the communication issue*)
		NetProblemState : USINT; (*State of the diagnostic*)
		NetProblemHelp : USINT; (*Help for understand where come from the communication problem*)
		FaultRegister : INT; (*Fault register of MPC plates*)
		StatusRegister : DINT; (*Status register of MPC plates*)
		SysAlarmNum : UINT; (*Gateway alarm number*)
		SysStateIdx : DINT; (*Gateway state machine : actual state*)
		PlateInError : USINT; (*Number of plate in error*)
		GatewayVersion : STRING[16]; (*Gateway version*)
		AlarmTable : ARRAY[1..PLATES_NUM_MAX]OF BOOL; (*Status of plates*)
	END_STRUCT;
	t_HMISelPlate : 	STRUCT 
		Num : SINT; (*selction of the plates (-1 = all)*)
		ActPos : REAL; (*Actual position (deg)*)
		ActMasterPos : REAL; (*Actual position of the plate on the carousel (deg)*)
		JogFwd : BOOL; (*Jog forward*)
		JogBack : BOOL; (*Jog backward*)
		SetPos : REAL; (*Target position*)
		CmdPos : BOOL; (*Go to position*)
		FirstHomeSet : BOOL; (*First home setting*)
		FirstHomeReq : BOOL; (*first home request*)
		FirstHomePos : REAL; (*position for the fisrt home*)
		FirstHomeActive : BOOL; (*First home active*)
		FirstHomeDone : BOOL; (*First home done*)
		DiagCode : DINT; (*Diagnostic code*)
		PowerOn : BOOL; (*Power on the module*)
		Powered : BOOL; (*Module is powered*)
		IsHomed : BOOL; (*Axis is homed*)
		InMovement : BOOL; (*Module is in movement*)
		Fault : DINT; (*Plate is in fault*)
	END_STRUCT;
	t_HMIPlatesEnable : 	STRUCT 
		ModuleMovements : BOOL; (*Enable module manual movements and home pushbuttons*)
		SelPlateMovements : BOOL; (*Enable selected plate manual movements pushbuttons*)
		Zero : BOOL; (*Enable first home pushbutton*)
		CamLoad : BOOL; (*Enable cam load pushbutton*)
	END_STRUCT;
	t_HMIIBB : 	STRUCT 
		Mask : ARRAY[1..27]OF t_HMIIBBMask; (*Array of diagnostic data for all motors*)
		Sel : t_HMIIBBSel; (*Diagnostic data for selected motor*)
		Cleaning : t_HMIIBBCleaning; (*Cleaning*)
		TestForceCmd : BOOL; (*Test motor force - command*)
		TestForceState : BOOL; (*Test motor force - state*)
		ChangeToolCmd : BOOL; (*Change tool - command*)
		ChangeToolState : BOOL; (*Change tool - state*)
		LoadAll : BOOL; (*Download parameters to all drivers*)
		LoadSel : BOOL; (*Download parameters to selected drive*)
		SelHead : USINT; (*Selected head for single drive diagnostic*)
		ActHead : USINT; (*Actual selected head*)
		AlarmHead : ARRAY[1..4]OF USINT; (*Alarm stack - head*)
		AlarmNum : ARRAY[1..4]OF DINT; (*Alarm stack - alarm number*)
		NumberDrive : USINT; (*Number of drives on the network*)
		ResetCount : BOOL; (*Reset counters*)
	END_STRUCT;
	t_HMIIBBMask : 	STRUCT 
		MissPower : BOOL; (*Missing power*)
		Idle : BOOL; (*Idle state*)
		Auto : BOOL; (*Auto state*)
		Alarm : BOOL; (*Alarm state*)
		HomeOk : BOOL; (*Home ok*)
		InvBadConsec : BOOL; (*Bad consecutive inversion*)
		BottleGood : BOOL; (*Bottle good after inversion*)
		ForceOk : BOOL; (*Test force passed*)
		LoadRun : BOOL; (*Parameters download in progress*)
		LoadErr : BOOL; (*Parameters download error*)
		LoadDone : BOOL; (*Parameters download done*)
		CntBotFault : DINT; (*Counter of fault bottles*)
	END_STRUCT;
	t_HMIIBBSel : 	STRUCT 
		Alarm : DINT; (*Selected head alarm*)
		Pos : INT; (*Selected head actual position (mm)*)
		Force : INT; (*Selected head actual force (N)*)
		MaxPosAuto : INT; (*Selected head max position value (mm) in the last M_AUTO cycle*)
		MaxForceAuto : INT; (*Selected head max torque   value (N)  in the last M_AUTO cycle*)
		CheckPos : INT; (*Selected head actual checking move position (mm)*)
		TMot : INT; (*Selected head motor temperature (degree)*)
		TDrivePWR : INT; (*Selected head drive power board temperature (degree)*)
	END_STRUCT;
	t_HMIIBBCleaning : 	STRUCT 
		Active : BOOL; (*Active*)
		Cmd : BOOL; (*Command*)
		EnableCmd : BOOL; (*Enable command pushbutton*)
		Bottle : UDINT; (*Number of bottles elapsed since last cycle*)
		CleanRot : UDINT; (*Elapsed carousel rotation in this cleaning*)
		RinseRot : UDINT; (*Elapsed carousel rotation in this rinsing cycle*)
	END_STRUCT;
	t_HMIIBMachPhase : 	STRUCT 
		Bay : ARRAY[1..MAX_BAY]OF t_HMIIBMachPhaseBay;
	END_STRUCT;
	t_HMIIBMachPhaseBay : 	STRUCT 
		CmdPhaseFirst : t_HMIBarButton; (*Move carousel at first phase position with labeling station*)
		CmdPhaseSecond : t_HMIBarButton; (*Move carousel at second phase position with labeling station*)
	END_STRUCT;
	t_HMIHandlingCommandBar : 	STRUCT 
		Conveyor : t_HMIBarButton; (*Start / Stop conveyor*)
	END_STRUCT;
END_TYPE

(*Panel*)

TYPE
	t_HMIHandlingPanel : 	STRUCT 
		Show : t_HMIHandlingPanelShow;
		EnableManualMovements : BOOL; (*Enable manual movements pushbuttons*)
		EnableBrakeZero : BOOL; (*Enable brake release and first home pushbutton*)
	END_STRUCT;
	t_HMIHandlingPanelShow : 	STRUCT 
		WormOut : t_HMIHandlingWormOutShow;
		BypassInLine : BOOL; (*Bypass in line - show parameter*)
	END_STRUCT;
	t_HMIHandlingWormOutShow : 	STRUCT 
		HorizontalPos : BOOL; (*Horizontal position*)
		VerticalPos : BOOL; (*Vertical position*)
	END_STRUCT;
END_TYPE
