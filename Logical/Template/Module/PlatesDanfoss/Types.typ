(********************************************************************
 * COPYRIGHT -- Microsoft
 ********************************************************************
 * Program: MotorizedPlates
 * File: MotorizedPlates.typ
 * Author: Andrea Maestri
 * Created: July 03, 2015
 ********************************************************************
 * Local data types of program MotorizedPlates
 ********************************************************************)

TYPE
	t_MPlatesState : 
		(
		MPLATES_INIT,
		MPLATES_IDLE,
		MPLATES_AUTO,
		MPLATES_JOG,
		MPLATES_POS,
		MPLATES_FIRST_HOME,
		MPLATES_PLATES_HOME,
		MPLATES_CAM_TRANSF
		);
	t_MPlatesCamState : 
		(
		MPLATES_CAM_INIT,
		MPLATES_CAM_CALC,
		MPLATES_PAR_SEND,
		MPLATES_CAM_SEND,
		MPLATES_PROCEDURE_EXIT,
		MPLATES_CAM_WAIT_EXIT
		);
	t_MPlatesComState : 
		(
		MPCOM_WAIT_SERVER,
		MPCOM_OPEN,
		MPCOM_OPEN_OPT,
		MPCOM_INIT,
		MPCOM_IDLE,
		MPCOM_SEND_DATA,
		MPCOM_WAIT_ACK,
		MPCOM_WAIT_NO_CMD,
		MPCOM_ERROR,
		MPCOM_RESET,
		MPCOM_CLOSE
		);
	t_MPlatesDiagState : 
		(
		PLATES_DIAG_OK := 0,
		PLATES_DIAG_NET_SCAN := 10,
		PLATES_DIAG_MSG := 20
		);
	t_MPlatesMain : 	STRUCT 
		In : t_MPlatesIn; (*Danfoss gateway to Handling *) (*Variabiles from gateway (byte)*)
		Out : t_MPlatesOut; (*Handling to danfoss gateway*) (*Variabiles to gateway (byte)*)
		Par : t_MPlatesPar; (*Parameters plates*)
		OldPar : t_MPlatesPar; (*Old Par in execution*)
	END_STRUCT;
	t_MPlatesIn : 	STRUCT 
		SysSW : DINT; (*1 System status word*)
		AlarmNum : UINT; (*2 System alarm number*)
		AlarmPlateNum : SINT; (*3 Plate in error*)
		ServerRdy : BOOL; (*4 TCP server ready*)
		SelPlateDiagCode : DINT; (*5 Selected platform diag code*)
		SelPlateSW : DINT; (*6 Selected platform status word*)
		SelPlateMasterPos : DINT; (*7 Selected platform actual master position (carousel)*)
		SelPlatePos : DINT; (*8 Selected platform actual slave  position (plates)*)
		FreeIn9 : DINT; (*9*)
		FreeIn10 : DINT; (*10*)
		FreeIn11 : DINT; (*11*)
		FreeIn12 : SINT; (*12*)
		FreeIn13 : SINT; (*13*)
		FreeIn14 : SINT; (*14*)
		MskAlarm : ARRAY[0..7]OF BYTE; (*15 Mask alarm for each plates*)
		SysStateIdx : DINT; (*16 System state of gateway*)
		FreeIn17 : DINT; (*17*)
		FreeIn18 : DINT; (*18*)
		FreeIn19 : DINT; (*19*)
		FreeIn20 : DINT; (*20*)
		FreeIn21 : DINT; (*21*)
		FreeIn22 : DINT; (*22*)
		FreeIn23 : DINT; (*23*)
		FreeIn24 : DINT; (*24*)
		FreeIn25 : DINT; (*25*)
		FreeIn26 : DINT; (*26*)
		FreeIn27 : DINT; (*27*)
		GatewayVer : INT; (*28 Gateway version software *)
		PlatesVer : INT; (*29 Plates version software*)
	END_STRUCT;
	t_MPlatesOut : 	STRUCT 
		DcBusStatus : SINT; (*1 DC Bus status 0=Off 1=On*)
		ValuesType : SINT; (*2 Value Type (1= nothing, 2=vision system)*)
		ClientRdy : BOOL; (*3 Client TCP ready*)
		FreeOut4 : SINT; (*4*)
		SysCW : DINT; (*5 System control word*)
		SelPlateNum : SINT; (*6 Selected platform (FF=All)	*)
		FreeOut7 : SINT; (*7*)
		FreeOut8 : SINT; (*8*)
		FreeOut9 : SINT; (*9*)
		SelPlateCW : DINT; (*10 Selected platform control word	*)
		SelPlatePosSP : DINT; (*11 Selected platform pos setpoint	*)
		MasterPos : DINT; (*12 Carousel absolute position	*)
		FreeOut13 : DINT; (*13*)
		FreeOut14 : DINT; (*14*)
		FreeOut15 : DINT; (*15*)
		FreeOut16 : DINT; (*16*)
		FreeOut17 : DINT; (*17*)
	END_STRUCT;
	t_MPlatesPar : 	STRUCT 
		PlateNr : DINT; (*Platforms Number*)
		SparePar2 : DINT;
		SparePar3 : DINT;
		SparePar4 : DINT;
		SparePar5 : DINT;
		SparePar6 : DINT;
		SparePar7 : DINT;
		SparePar8 : DINT;
		SparePar9 : DINT;
		SparePar10 : DINT;
		SparePar11 : DINT;
		OrientationSel : DINT; (*Orientation type 0=None 1=Binary feedback 2=Tattile System with UDP Comm 3=mechanical Probe on each platform*)
		SparePar13 : DINT;
		SparePar14 : DINT;
		SparePar15 : DINT;
		ScaleFactor : DINT; (*Scale factor for the mutiplied values*)
		SparePar17 : DINT;
		SparePar18 : DINT;
		SparePar19 : DINT;
		JogSpeed : DINT; (*Jog Speed RPM X*)
		PosSpeed : DINT; (*Pos Speed RPM X*)
		JogPosAcc : DINT; (*Jog/Pos Acceleration/deceleration REV/Sec2 X*)
		HomeSpeed : DINT; (*Speed in Home and first home mode (RPM)*)
		SparePar24 : DINT;
		SparePar25 : DINT;
		SparePar26 : DINT;
		SparePar27 : DINT;
		SparePar28 : DINT;
		SparePar29 : DINT;
		SparePar30 : DINT;
		TuningType : DINT; (*Type of tuning (0 = Original tuning (auto), 1 = Custom tuning, 2 = Big format)*)
		PosKp : DINT; (*Kp position *)
		VelKp : DINT; (*Kp Velocity *)
		VelKi : DINT; (*Ki Velocity *)
		MaxFollowingError : DINT; (*Max following error (in revolution)*)
		SparePar36 : DINT;
		SparePar37 : DINT;
		SparePar38 : DINT;
		SparePar39 : DINT;
		SparePar40 : DINT;
		SparePar41 : DINT;
		SparePar42 : DINT;
		OrientationPos : DINT; (*Master position where camera offset is done (Options 1, 2 and 3) DEG x x Scale Factor*) (* 7300 *)
		OrientationPosSpeed : DINT; (*Plate speed for orientation offset movement (Options 1, 2 and 3) RPM X*) (* 200 *)
		OrientationPosAcc : DINT; (*Plate acc/dec for orientation offset movement  (Options 1, 2 and 3) REV/Sec2 X*) (* 80 *)
		OrientationTriggerPos : DINT; (*Master position where shift plate reference (Only options 1 and 2) DEG x x Scale Factor  [1/2 turret plate sector before photocell!!]*)
		OrientationValue : DINT; (*Orientation Offset Value For Binary Value (Options 1 and 3) DEG x x Scale Factor*)
		OrientationCameraPosSpeed : DINT := 100; (*Orientation Speed (Option 3) RPM X [actually not used]*)
		OrientationCameraPosAcc : DINT := 10; (*Orientation Acc. (Option 3) REV/Sec2 X [actually not used]*)
		OrientationIPAddr : t_MPlatesAntaresIP; (*Vision System IP Address*)
		OrientationCameraOffsetOrder : DINT := 0; (*Plate offset index for camera orientation ( 0->camera offset first, 3->camera offset last)*)
		OrientationPlatesModule : DINT := 36000; (*Module of plate for camera offset movement (DEG x 100)*)
		AntaresAutoPolTime : DINT; (*Refresh time for read/write commands in auto mode [ms]*)
		AntaresConfigPolTime : DINT; (*Refresh time for read/write commands in mantenance mode[ms]*)
		OrientationElaborationTime : DINT; (*Processing time [ms]*)
		AntaresMaxUPDComErr : DINT; (*Max consecutives error in UDP communication with Antares Vision System*)
		OrientationMutingTime : DINT; (*Photo time [ms]*)
		OrientationDelayRetryUDP : DINT;
		OrientationTriggerWindow : DINT := 90; (*Trigger window size (0..100 %)*)
		OrientationTriggerNum : DINT := 2; (*Number of triggers*)
		OrientationMultiTrigger : DINT := 0; (*Multitrigger system*)
		OrientationCameraAngPos : DINT; (*Camera angular position on carousel [0 - 360°]*)
		MaxConsecBottlesNotOriented : DINT; (*Max number of consecutives bottles not oriented*)
		MaxErrorPercentage : DINT; (*Max percentage of errors before stop*)
		NrOfBottlesForCalc : DINT; (*Number of bottles minimum for percentage calculation*)
		SparePar66 : DINT;
		SparePar67 : DINT;
		SparePar68 : DINT;
		SparePar69 : DINT;
		SparePar70 : DINT;
		SparePar71 : DINT;
		SparePar72 : DINT;
		SparePar73 : DINT;
		SparePar74 : DINT;
		SparePar75 : DINT;
		SparePar76 : DINT;
		SparePar77 : DINT;
		SparePar78 : DINT;
		SparePar79 : DINT;
		SparePar80 : DINT;
		SparePar81 : DINT;
		SparePar82 : DINT;
		SparePar83 : DINT;
		SparePar84 : DINT;
		SparePar85 : DINT;
		SparePar86 : DINT;
		SparePar87 : DINT;
		SparePar88 : DINT;
		SparePar89 : DINT;
		SparePar90 : DINT;
		SparePar91 : DINT;
		SparePar92 : DINT;
		SparePar93 : DINT;
		SparePar94 : DINT;
		SparePar95 : DINT;
		SparePar96 : DINT;
		SparePar97 : DINT;
		SparePar98 : DINT;
		SparePar99 : DINT;
		SparePar100 : ARRAY[1..PLATES_NUM_MAX]OF DINT;
		SparePar101 : ARRAY[1..PLATES_NUM_MAX]OF DINT;
		SparePar102 : ARRAY[1..PLATES_NUM_MAX]OF DINT;
	END_STRUCT;
	t_MPlatesAntaresIP : 	STRUCT 
		Addr0 : USINT;
		Addr1 : USINT;
		Addr2 : USINT;
		Addr3 : USINT;
	END_STRUCT;
	t_MPlatesControlWord : 	STRUCT 
		Spare_bit_0 : BOOL;
		Spare_bit_1 : BOOL;
		JogFwReq : BOOL; (*Plate jog forward mode command*)
		JogBwReq : BOOL; (*Plate jog backward mode command*)
		PosStart : BOOL; (*Plate pos mode stard command*)
		FirstHomeSet : BOOL; (*Plate first home command*)
		PlatePosZero : BOOL; (*Plate zeroing position command*)
		Spare_bit_7 : BOOL;
		Spare_bit_8 : BOOL;
		Spare_bit_9 : BOOL;
		Spare_bit_10 : BOOL;
		Spare_bit_11 : BOOL;
		Spare_bit_12 : BOOL;
		Spare_bit_13 : BOOL;
		Spare_bit_14 : BOOL;
		Spare_bit_15 : BOOL;
		Spare_bit_16 : BOOL;
		Spare_bit_17 : BOOL;
		Spare_bit_18 : BOOL;
		Spare_bit_19 : BOOL;
		Spare_bit_20 : BOOL;
		Spare_bit_21 : BOOL;
		Spare_bit_22 : BOOL;
		Spare_bit_23 : BOOL;
		Spare_bit_24 : BOOL;
		Spare_bit_25 : BOOL;
		Spare_bit_26 : BOOL;
		Spare_bit_27 : BOOL;
		Spare_bit_28 : BOOL;
		Spare_bit_29 : BOOL;
		Spare_bit_30 : BOOL;
		Reset : BOOL; (*Plate reset command*)
	END_STRUCT;
	t_MPlatesStatusWord : 	STRUCT 
		AutoAct : BOOL; (*Plate automatic mode active*)
		SynAct : BOOL; (*Plate motion synchronized cam*)
		JogFwAct : BOOL; (*Plate jog forward mode active*)
		JogBwAct : BOOL; (*Plate jog backward mode active*)
		AbsPosDone : BOOL; (*Plate absolute pos done*)
		RelPosDone : BOOL; (*Plate relative pos done*)
		FirstHomeDone : BOOL; (*Plate first home done*)
		PlatePosZeroDone : BOOL; (*Plate zero positioning done*)
		PlateHomeOk : BOOL; (*Plate home done*)
		Spare_bit_9 : BOOL;
		Spare_bit_10 : BOOL;
		Spare_bit_11 : BOOL;
		Spare_bit_12 : BOOL;
		Spare_bit_13 : BOOL;
		Spare_bit_14 : BOOL;
		Spare_bit_15 : BOOL;
		Spare_bit_16 : BOOL;
		Spare_bit_17 : BOOL;
		Spare_bit_18 : BOOL;
		Spare_bit_19 : BOOL;
		Spare_bit_20 : BOOL;
		Spare_bit_21 : BOOL;
		Spare_bit_22 : BOOL;
		Spare_bit_23 : BOOL;
		Spare_bit_24 : BOOL;
		Spare_bit_25 : BOOL;
		Spare_bit_26 : BOOL;
		Spare_bit_27 : BOOL;
		Spare_bit_28 : BOOL;
		Spare_bit_29 : BOOL;
		Spare_bit_30 : BOOL;
		Fault : BOOL; (*Plate general fault*)
	END_STRUCT;
	t_MPlatesRecipe : 	STRUCT 
		Offset1 : DINT;
		PosOffsetLabel : DINT;
		Offset2 : DINT;
		PosOffsetWeld : DINT;
		OffsetCamera : DINT;
		Offset3 : DINT;
		BottleDiameter : REAL;
		CamNumber : INT;
		VisionEnable : BOOL;
		PosRegCameraX : DINT;
		PosRegCameraY : DINT;
		PosRegLampY : DINT;
		PosRegLampR : DINT;
		OffSetSpeed1 : INT;
		OffSetSpeed2 : INT;
		OffSetSpeedAcc1 : INT;
		OffSetSpeedAcc2 : INT;
		OffsetBackSpeed : UINT;
		OffsetBackAcc : UINT;
		OffsetBackPosition : UINT;
		CamDes : ARRAY[1..CAM_NUM_MAX]OF STRING[CAM_DES_LEN];
	END_STRUCT;
	t_MPlatesSysControlWord : 	STRUCT 
		AutoReq : BOOL; (*Plates sytem automatic mode request*)
		GatewayRestart : BOOL; (*Plates system cpu restart command*)
		JogReq : BOOL; (*Plates system jog mode command request *)
		PosAbsReq : BOOL; (*Plates system pos ablosolute mode command request *)
		PosRelReq : BOOL; (*Plates system pos relative mode command request*)
		FirstHomeModeReq : BOOL; (*Plates system first home mode command request *)
		HomeMasterReq : BOOL; (*NOT USED: Home master request command*)
		HomePlatesReq : BOOL; (*Plates system home command request*)
		CamLoadReq : BOOL; (*Plates system cam load command request*)
		ParLoadReq : BOOL; (*Plates system parameters load command request*)
		Spare_bit_10 : BOOL;
		Spare_bit_11 : BOOL;
		Spare_bit_12 : BOOL;
		Spare_bit_13 : BOOL;
		OffsetEnCamera : BOOL; (*Orientation system enable command*)
		CameraComEn : BOOL; (*NOT USED: comunication via udp with orientation system*)
		CameraAngleReadReq : BOOL; (*NOT USED: angle request via udp to orientation system*)
		CameraAngleRTRead : BOOL; (*NOT USED: real angle request via udp to orientation system*)
		CameraDisableCntrl : BOOL; (*NOT USED: enable error check to orientation system*)
		Spare_bit_19 : BOOL;
		Spare_bit_20 : BOOL;
		Spare_bit_21 : BOOL;
		Spare_bit_22 : BOOL;
		Spare_bit_23 : BOOL;
		Spare_bit_24 : BOOL;
		Spare_bit_25 : BOOL;
		Spare_bit_26 : BOOL;
		Spare_bit_27 : BOOL;
		Spare_bit_28 : BOOL;
		InitReq : BOOL; (*Plates system init command request*)
		LifeBit : BOOL; (*Life bit send to plates system*)
		Reset : BOOL; (*Plates system reset command*)
	END_STRUCT;
	t_MPlatesSysStatusWord : 	STRUCT 
		AutoAct : BOOL; (*Plates system automatic active*)
		SynAct : BOOL; (*Plates system motion sincronized cam*)
		JogAct : BOOL; (*Plates system jog mode active*)
		PosAbsAct : BOOL; (*Plates system absolute position mode active*)
		PosRelAct : BOOL; (*Plates system relative position mode active*)
		FirstHomeAct : BOOL; (*Plates system first home procedure active*)
		HomeMasterOk : BOOL; (*NOT USED: carousel home ok*)
		HomePlatesOk : BOOL; (*Plastes system home ok (all plates are homed)*)
		CamLoadOk : BOOL; (*Cam loaded successfully*)
		ParLoadOk : BOOL; (*Parameters loaded successfully*)
		CamCalcFault : BOOL; (*Error calculating cam*)
		Spare_bit_11 : BOOL;
		Spare_bit_12 : BOOL;
		Spare_bit_13 : BOOL;
		CameraLifeBitOk : BOOL; (*Camera life bit ok (hardware)*)
		CameraUPDCommOk : BOOL; (*Comunication via udp between orientation system and plates system ok  *)
		CameraAngleReadError : BOOL; (*Angle sent from orientation system and plate system   is not correct (invalid)*)
		CameraTriggerInStatus : BOOL; (*NOT USED:Trigger signal orientation system is high*)
		CameraLifeBitInStatus : BOOL; (*NOT USED: Life bit orientation system is high*)
		CameraDataReadyStatus : BOOL; (*NOT USED: Status of data ready switch every orientation bottle*)
		Spare_bit_20 : BOOL;
		Spare_bit_21 : BOOL;
		Spare_bit_22 : BOOL;
		Spare_bit_23 : BOOL;
		Spare_bit_24 : BOOL;
		Spare_bit_25 : BOOL;
		Spare_bit_26 : BOOL;
		Spare_bit_27 : BOOL;
		Warning : BOOL; (*Orientation system warning*)
		InitDone : BOOL; (*Plates system init done *)
		LifeBit : BOOL; (*Life bit recived from plates systme*)
		Fault : BOOL; (*Plate system general fault*)
	END_STRUCT;
END_TYPE
