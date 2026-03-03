
TYPE
	t_Module : 	STRUCT 
		Control : t_ModuleCW;
		Status : t_ModuleSW;
		Presence : BOOL;
		Enable : BOOL;
		Type : USINT; (*Module type*)
	END_STRUCT;
	t_ModuleCW : 	STRUCT 
		Enable : BOOL; (*Enable module*)
		InitClear : BOOL; (*Clear InitDone flag*)
		PowerOn : BOOL; (*Power on the module*)
		AutoReq : BOOL; (*Request automatic cycle*)
		JogReq : BOOL; (*Request jog movement*)
		HomeClear : BOOL; (*Clear HomeDone flag*)
		HomeReq : BOOL; (*Request home with touch probe*)
		PosReq : BOOL; (*Request positioning*)
		FirstHomeReq : BOOL; (*Request first home*)
		Start : BOOL; (*Start*)
		Reset : BOOL; (*Reset fault*)
		ResetStatsPartial : BOOL; (*Reset statistical partial counters*)
	END_STRUCT;
	t_ModuleSW : 	STRUCT 
		BootModuleOk : BOOL; (*Boot done*)
		InitDone : BOOL; (*Initialization done*)
		Powered : BOOL; (*Module is powered*)
		Idle : BOOL; (*Module is in idle state*)
		AutoActive : BOOL; (*Automatic cycle is active*)
		SyncActive : BOOL; (*Module is in sync with master*)
		JogActive : BOOL; (*Jog movement is active*)
		HomeActive : BOOL; (*Home procedure is active*)
		HomeDone : BOOL; (*Home procedure completed*)
		PosActive : BOOL; (*Positioning is active*)
		PosDone : BOOL; (*Positioning completed*)
		FirstHomeDone : BOOL; (*First home done*)
		ModuleInMovement : BOOL; (*Module is in movement*)
		Fault : BOOL; (*Module is in fault*)
		Error : UINT; (*Module error value*)
	END_STRUCT;
	t_AxisParameters : 	STRUCT 
		Pos : REAL; (*Position setpoint (units)*)
		Speed : REAL; (*Speed setpoint (units/s)*)
		Acc : REAL; (*Acceleration (units/s^2)*)
		Dec : REAL; (*Deceleration (units/s^2)*)
		TorqueLim : BOOL; (*Enable torque limit*)
		TorqueLimVal : REAL; (*Torque limit value (% of nominal torque)*)
		Offset : REAL; (*Offset (units)*)
		Phase : REAL; (*Phase (units)*)
		Pitch : REAL; (*Pitch (mm)*)
		JogDirection : BOOL; (*Direction (0 = negative; 1 = positive)*)
		InPhaseStop : BOOL; (*Enable in phase stop*)
		PhaseStopPos : REAL; (*In phase stop position (units)*)
		BrakeRel : BOOL; (*Release brake*)
		AxisDirection : BOOL; (*Direction of movement of the axis (0 = CCW; 1 = CW)*)
		SectorNum : USINT; (*Number of sectors composing the module*)
		MasterGearIn : DINT; (*Gear in with master*)
		MasterGearOut : DINT; (*Gear out with master*)
		MasterPeriod : UDINT; (*Master axis period*)
		OnTheFly : BOOL; (*Start automat in cam zero, for on the fly engage*)
	END_STRUCT;
	t_AxisValues : 	STRUCT 
		Pos : REAL; (*Actual position (units)*)
		Speed : REAL; (*Actual speed (units/s)*)
		Temp : REAL; (*Actual motor temperature (°C)*)
		Torque : REAL; (*Actual torque (%)*)
		IsHomed : BOOL; (*Axis is homed*)
		BrakeRel : BOOL; (*Brake released*)
		CamEngage : BOOL; (*Axis in engage cam*)
		CamRun : BOOL; (*Axis in run cam*)
		CamDisengage : BOOL; (*Axis in disengage cam*)
		NeedRestart : BOOL; (*Module need restart*)
		TempLag : REAL; (*Temporary: lag error*)
	END_STRUCT;
	t_AxisStats : 	STRUCT 
		TotalRot : LREAL; (*Total axis rotation*)
		PartialRot : LREAL; (*Partial axis rotation*)
		TotalTime : UDINT; (*Total axis working time [min]*)
		TotalTimeHours : UDINT; (*Total axis working time [hours]*)
		PartialTime : UDINT; (*Partial axis working time [min]*)
		PartialTimeHours : UDINT; (*Partial axis working time [hours]*)
	END_STRUCT;
	t_MotorData : 	STRUCT 
		ModName : STRING[30]; (*Module name*)
		ModNumber : USINT; (*Module number*)
		HardwareInfo : MC_HARDWARE_INFO_REF; (*Drive and motor nominal information*)
		Torque : REAL; (*Actual torque [Nm]*)
		TorquePercent : REAL; (*Actual torque [% on nominal]*)
		TorqueMeanRMS : REAL; (*RMS value of actual torque [Nm]*)
		TorquePeak : REAL; (*Peak value of actual torque [Nm]*)
		CF : REAL; (*Torque crest factor*)
		MotorTemperature : REAL; (*Motor temperaure [°C]*)
		EncoderTemperature : REAL; (*Encoder temperature [°C]*)
		JunctionTemperature : REAL; (*Junction temperature [°C]*)
		OutputPower : REAL; (*Otuput power [W]*)
		ActualSpeed : REAL; (*Rotation speed [1/s]*)
		LagError : REAL; (*Lag error [units]*)
		LagErrorMeanRMS : REAL; (*RMS value of lag error [units]*)
		LagErrorPeak : REAL; (*Peak value of lag error [units]*)
	END_STRUCT;
	t_InverterParameters : 	STRUCT 
		Speed : REAL; (*Speed setpoint (0..100)*)
		Direction : BOOL; (*Direction (0 = negative; 1 = positive)*)
	END_STRUCT;
	t_InverterValues : 	STRUCT 
		Speed : REAL; (*Actual speed (0..100)*)
		AtReference : BOOL; (*Inverter is running at reference speed*)
		Breaker : BOOL; (*Status of circuit breaker (0 = open; 1 = closed)*)
	END_STRUCT;
	t_InverterStats : 	STRUCT 
		TotalRot : REAL; (*Total axis rotation*)
	END_STRUCT;
	t_LiftParameters : 	STRUCT 
		Pos : REAL; (*Position setpoint (units)*)
		Speed : REAL; (*Speed setpoint (0..100)*)
		JogDirection : BOOL; (*Direction (0 = negative; 1 = positive)*)
		DisableTimeout : BOOL; (*Disable movement timeout and limit checking*)
		AnalogMax : REAL; (*Analog value at top (analog units)*)
		AnalogMin : REAL; (*Analog value at bottom (analog units)*)
		PosMax : REAL; (*Position at top (units)*)
		PosMin : REAL; (*Position at bottom (units)*)
	END_STRUCT;
	t_LiftValues : 	STRUCT 
		Pos : REAL; (*Actual position (units)*)
		AnalogPos : REAL; (*Actual analog value (analog units)*)
		AtTop : BOOL; (*Module at top*)
		AtBottom : BOOL; (*Module at bottom*)
		JogLimited : BOOL; (*Movements are stopped by limit switches*)
	END_STRUCT;
	t_LiftStats : 	STRUCT 
		TotalRot : REAL; (*Total axis rotation*)
	END_STRUCT;
	t_PlatesParameters : 	STRUCT 
		Vision : t_PlatesParametersVision; (*Parameters for the vision system*)
		Cam : t_PlatesParametersCam; (*Parameters for the cam *)
		MasterPos : REAL; (*Master position for rephasing (units)*)
		SelPlateNum : SINT; (*Selected platform (-1 = all)	*)
		Pos : REAL; (*Position setpoint (units)*)
		FirstHomeSet : BOOL; (*Setting the first home position*)
		JogDirection : BOOL; (*Direction (0 = negative; 1 = positive)*)
		PlateNum : USINT; (*Total number of plates*)
		PlateDirection : DINT; (*Direction of movement of the plates (0 = CCW; 1 = CW)*)
		JogSpeed : UDINT; (*Jog speed (rpm)*)
		PosSpeed : UDINT; (*Pos speed (rpm)*)
		HomeSpeed : UDINT; (*Home and firsthome speed (rpm)*)
		JogPosAcc : UDINT; (*Home and jog and position acceleration value (rev/s^2)*)
		BottleDiameter : REAL; (*Bottle diameter (mm)*)
		FirstHomeReq : BOOL; (*Request first home after have move the plates in the correct position*)
		CamLoadReq : BOOL; (*Request cam transfer*)
		MaxFollowingError : DINT; (*Max following error*)
		CECompTime : DINT; (*CE compensation (ms x 100)*)
		TuningType : DINT; (*Type of tuning (0 = Original tuning (auto), 1 = Custom tuning, 2 = Big format)*)
	END_STRUCT;
	t_PlatesParametersCam : 	STRUCT 
		CamNumber : INT; (*Cam number*)
		Offset1 : REAL; (*Value of offset 1 (mm)*)
		Offset2 : REAL; (*Value of offset 2 (mm)*)
		Offset3 : REAL; (*Value of offset 3 (mm)*)
		OffSetSpeed1 : INT; (*Speed at offset 1 (rpm)*)
		OffSetSpeed2 : INT; (*Speed at offset 2 (rpm)*)
		OffSetSpeed3 : INT; (*Speed at offset 3 (rpm)*)
		OffsetBackSpeed : UINT; (*Speed at back offset (rpm)*)
		OffSetSpeedAcc1 : INT; (*Acceleration at offset 1 (rev/s^2)*)
		OffSetSpeedAcc2 : INT; (*Acceleration at offset 2 (rev/s^2)*)
		OffSetSpeedAcc3 : INT; (*Acceleration at offset 3 (rev/s^2)*)
		OffsetBackAcc : UINT; (*Acceleration at back offset (rev/s^2)*)
		MasterOffset1 : REAL; (*Master position at offset 1 (deg)*)
		MasterOffset2 : REAL; (*Master position at offset 2 (deg)*)
		MasterOffset3 : REAL; (*Master position at offset 3 (deg)*)
		OffsetBackPosition : REAL; (*Master position at back offset (deg)*)
		GroupPos : REAL; (*Position of the group*)
		Assest : REAL; (*Segment for reach the correct speed*)
		OmegaGeoEtic : REAL; (*Speed max of the plates*)
		Beta : REAL; (*Angle wich the plates need to be in constant speed*)
	END_STRUCT;
	t_PlatesParametersVision : 	STRUCT 
		OffsetCamera : UDINT;
		PosOffsetLabel : DINT;
		PosOffsetWeld : DINT;
		PosRegCameraX : DINT; (*Camera horizontal position (mm)*)
		PosRegCameraY : DINT; (*Camera vertical position (mm)*)
		PosRegLampY : DINT; (*Lamp vertical position (mm)*)
		PosRegLampR : DINT; (*Lamp angular position (deg)*)
		Pos : REAL; (*Master position where camera offset is done (Options 1, 2 and 3) DEG x 100 X*)
		PosSpeed : REAL; (*Plate speed for orientation offset movement (Options 1, 2 and 3) RPM X*)
		PosAcc : REAL; (*Plate acc/dec for orientation offset movement  (Options 1, 2 and 3) REV/Sec2 X*)
		TriggerPos : REAL; (*Master position where shift plate reference (Only options 1 and 2) DEG x 100 X [1/2 turret plate sector before photocell!!]*)
		Value : REAL; (*Orientation Offset Value (Options 1,2 and 3) DEG x 100 X*)
		CameraPosSpeed : DINT; (*Orientation Camera Speed (Option 3) RPM X [actually not used]*)
		CameraPosAcc : DINT; (*Orientation Acc. (Option 3) REV/Sec2 X [actually not used]*)
		CameraOffsetOrder : USINT; (*Plate offset index for camera orientation ( 0->camera offset first, 3->camera offset last)*)
		IpAddress0 : USINT; (*Vision System IP Address*)
		IpAddress1 : USINT; (*Vision System IP Address*)
		IpAddress2 : USINT; (*Vision System IP Address*)
		IpAddress3 : USINT; (*Vision System IP Address*)
		PlatesModule : USINT; (*Module of plate for camera offset movement (DEG x 100)*)
		AutoPolTime : UDINT; (*Refresh time for read/write comands in auto mode [ms]*)
		ConfigPolTime : UDINT; (*Refresh time for read/write comands [ms]*)
		ElaborationTime : UDINT; (*Processing time [ms]*)
		MaxUDPComErr : USINT; (*Max consecutives error in UDP communication with Antares Vision System*)
		MutingTime : UDINT; (*Photo time [ms]*)
		DelayRetryUDP : USINT; (*Delay time for retry UDP socket*)
		OrientationEnable : BOOL; (*Enable orientation with camera*)
		CameraAngPos : REAL; (*Camera angular position on carousel [0 - 360°]*)
		TriggerWindow : UINT; (*Trigger window size (0..100 %)*)
		TriggerNum : UINT; (*Number of triggers*)
		MultiTrigger : BOOL; (*Multi trigger system*)
	END_STRUCT;
	t_PlatesValues : 	STRUCT 
		Sel : t_PlatesValuesSel;
		CommOK : BOOL; (*Communication between PLC and Gateway OK*)
		CamLoadDone : BOOL; (*Load of the cam ok*)
		CamLoadFault : BOOL; (*Fault during cam load*)
		CamLoadActive : BOOL; (*Load of the cam is active*)
		CamCalcFault : BOOL; (*Fault during calculation of the cam - Check your values*)
		InSync : BOOL; (*Plates In Sync*)
		FirstHomeActive : BOOL; (*Selected Plates : First home active*)
		SysStateIdx : DINT; (*Gateway state machine : actual state*)
		SysAlarmNum : UINT; (*Gateway alarm number*)
		NetProblemState : USINT; (*State of the diagnostic*)
		NetProblemHelp : {REDUND_UNREPLICABLE} USINT; (*Help for understand where come from the communication problem*)
		NetProblemFromPlate : INT; (*Start problem from this number of the plates*)
		NetProblemToPlate : INT; (*The end of the communication issue*)
		FaultRegister : INT; (*Fault register*)
		StatusRegister : DINT; (*Status register*)
		AlarmTable : ARRAY[1..PLATES_NUM_MAX]OF BOOL; (*Alarm mask for each plate*)
		PlateInError : USINT; (*Number of plate in error*)
		GatewayVer : INT; (*Gateway version*)
		OrientationFault : BOOL; (*Life bit error or udp comunication error with orientation system*)
		OrientationWarning : BOOL; (*Data ready time out with orientation system*)
		NeedRestart : BOOL; (*Module need restart*)
	END_STRUCT;
	t_PlatesValuesSel : 	STRUCT 
		HomeOK : BOOL; (*Home ok*)
		Fault : DINT; (*In fault*)
		FirstHomeDone : BOOL; (*First home done*)
		MasterPos : REAL; (*Master position*)
		Pos : REAL; (*Position of the plates*)
		FaultReg : DINT; (*ELMO Fault register*)
		SatusReg : DINT; (*ELMO Status register*)
		DiagCode : DINT; (*Diagnostic code*)
		MotorFault : DINT; (*Motor fault*)
	END_STRUCT;
	t_PlatesStats : 	STRUCT 
		TotalRot : REAL; (*Total axis rotation*)
	END_STRUCT;
	t_IBBParameters : 	STRUCT 
		MstDegree1 : INT; (*Master cycle position start inversion move (degrees)*)
		PosInvLin : INT; (*Inversion move (with nominal torque) position (dmm)*)
		SpeInvLin : INT; (*Inversion move (with nominal torque) speed (mm/S)*)
		AccDecInvLin : UINT; (*Inversion move (with nominal torque) acceleration/deceleration (mm/S^2)*)
		TO_EndInvMove : INT; (*Timeout after inversion move (ms)*)
		ForceNominal : INT; (*Linear Slave force limit nominal value (N)*)
		PosBackLin : INT; (*Back move (with nominal torque) position (dmm)*)
		BackMoveCond : BOOL; (*Back move condition (0 = time, 1 = position)*)
		MstDegree1Down : INT; (*Master cycle position start Back move (degrees)*)
		MstDegree2 : INT; (*Master cycle position start checking move (degrees)*)
		PosCheckLin : INT; (*Checking move (with reduced torque) position (dmm)*)
		SpeCheckLin : INT; (*Checking move (with reduced torque) speed (mm/S)*)
		AccDecCheckLin : UINT; (*Checking move (with reduced torque) acceleration/deceleration (mm/S^2)*)
		ForceLimit : INT; (*Linear Slave force limit reduced value (N)*)
		CheckPosLimitLo : INT; (*Checking move good position range low limit (mm)*)
		CheckPosLimitHi : INT; (*Checking move good position range high limit (mm)*)
		CheckForceLimitLo : INT; (*Check force low limit (N)*)
		CheckForceLimitHi : INT; (*Check force high limit (N)*)
		MstDegreeSafe : INT; (*Master cycle position start check linear slave in park position (degrees)*)
		NumberOfPlates : UINT; (*Number of plates*)
		MasterPos : REAL; (*Master position (0 .. 360°)*)
		SelHead : USINT; (*Selected head for single drive diagnostic*)
		LoadParam : DINT; (*Download parameters to all drivers (bitmask)*)
		ResetCount : BOOL; (*Reset counters*)
		SelAuto : BOOL; (*Automatic cycle selection (0: inversion+check, 1: inversion only)*)
	END_STRUCT;
	t_IBBValues : 	STRUCT 
		IsReferenced : BOOL; (*Master position is set*)
		AlarmHead : ARRAY[1..4]OF USINT; (*Alarm stack - head*)
		AlarmNum : ARRAY[1..4]OF DINT; (*Alarm stack - alarm number*)
		ResetCount : BOOL; (*Reset counters*)
		NumberDrive : USINT; (*Number of drives on the network*)
		Mask : t_IBBValuesMask; (*Mask*)
		Sel : t_IBBValuesSel; (*Selected head*)
		ActHead : DINT; (*Actual head number*)
		NeedRestart : BOOL; (*Module need restart*)
	END_STRUCT;
	t_IBBValuesMask : 	STRUCT 
		MissPower : DINT; (*Missing power*)
		Idle : DINT; (*Idle state*)
		Auto : DINT; (*Auto state*)
		Alarm : DINT; (*Alarm state*)
		HomeOk : DINT; (*Home ok*)
		InvBadConsec : DINT; (*Bad consecutive inversion*)
		BottleGood : DINT; (*Bottle good after inversion*)
		ForceOk : DINT; (*Test force passed*)
		LoadRun : DINT; (*Parameters download in progress*)
		LoadErr : DINT; (*Parameters download error*)
		LoadDone : DINT; (*Parameters download done*)
	END_STRUCT;
	t_IBBValuesSel : 	STRUCT 
		Alarm : DINT; (*Selected head alarm*)
		Pos : INT; (*Selected head actual position (mm)*)
		Force : INT; (*Selected head actual force (N)*)
		MaxPosAuto : INT; (*Selected head max position value (mm) in the last M_AUTO cycle*)
		MaxForceAuto : INT; (*Selected head max torque   value (N)  in the last M_AUTO cycle*)
		CheckPos : INT; (*Selected head actual checking move position (mm)*)
		TMot : INT; (*Selected head motor temperature (degree)*)
		TDrivePWR : INT; (*Selected head drive power board temperature (degree)*)
		CntBotFault : DINT; (*Counter of fault bottles*)
	END_STRUCT;
	t_IBBStats : 	STRUCT 
		TotalInversion : REAL; (*Total axis inversion*)
	END_STRUCT;
	t_CamDataFM : 	STRUCT 
		SectionUsed : INT;
		Section : ARRAY[0..64]OF t_Section;
	END_STRUCT;
	t_Section : 	STRUCT 
		BlockType : DINT;
		MasterPosition : REAL;
		SlavePosition : REAL;
		FirstDerivative : REAL;
	END_STRUCT;
END_TYPE
