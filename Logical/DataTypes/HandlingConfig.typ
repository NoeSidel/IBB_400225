(*Configuration*)

TYPE
	t_HandlingConfig : 	STRUCT 
		Carousel : t_ConfigAxis;
		Worm : t_ConfigComplexAxis;
		Worm2 : t_ConfigComplexAxis;
		WormOut : t_ConfigComplexAxis;
		Star1In : t_ConfigStarAxis;
		Star2In : t_ConfigAxis;
		Star1Out : t_ConfigStarAxis;
		Star2Out : t_ConfigAxis;
		ConvIn : t_ConfigConveyor;
		ConvOut : t_ConfigConveyor;
		VirtualMaster : t_ConfigAxis;
		VirtualStep : t_ConfigAxis;
		Belt : t_ConfigBelt;
		Plates : t_PlatesConfig;
		Vision : t_ConfigVision;
		VisionVer : t_ConfigLifting;
		HeadLifting : t_ConfigLifting := (MinPos:=295,MaxPos:=575);
		Grease : t_GreaseConfig;
		IBB : t_IBBConfig;
		Coder : t_CoderConfig;
		LabelCheck : t_LabelCheckConfig;
		BrokenBottle : t_BrokenBottle;
		BrokenBottleOut : t_BrokenBottle;
		NumberOfPlates : USINT := 20; (*Number of plates*)
		Direction : BOOL := TRUE; (*Carousel rotation direction (0 = CCW, 1 = CW)*)
		Pitch : REAL := 94.25; (*Machine pitch [mm]*)
		Optional : t_HandlingOptionalConfig;
	END_STRUCT;
	t_ConfigStarAxis : 	STRUCT 
		Phasing : UINT := 0; (*Phasing - Master position where the axis starts (deg)*)
		JogSpeed : UINT := 80; (*Jog speed (bpm)*)
		SectorNum : USINT := 1; (*Number of sectors*)
		AngPos : UINT := 0; (*Axis angular position on carousel [0 - 360°]*)
	END_STRUCT;
	t_ConfigConveyor : 	STRUCT 
		New_Member : USINT;
	END_STRUCT;
	t_PlatesConfig : 	STRUCT 
		Type : USINT := 1; (*0=MPC, 1=Danfoss*)
		MasterEncoderGearRatio : DINT := 20; (*Number of  encoder revolution for one carousel revolution*)
		Direction : BOOL := 1; (*Plates rotation direction (0 = CCW, 1 = CW)*)
		OrientationSelection : USINT := 0; (*Type of orientation (0=None, 1=Binary feedback, 2=Tattile system with Udp communication, 3=Mechanical probe on each platform)*)
		MasterOffset : DINT := 0; (*Master point where Ecam start (deg)*)
		JogSpeed : UINT := 50; (*Jog speed (rpm)*)
		PosSpeed : UINT := 50; (*Pos speed (rpm)*)
		JogPosAcc : UINT := 50; (*Home and jog and position acceleration value (rev/s^2)*)
		HomeSpeed : UINT := 50; (*Home and first home speed (rpm)*)
		CECompensationTime : DINT := 0; (*Motor delay compensation (CE in Elmo)*)
		MaxFollowingError : DINT := 3000; (*MaxFollowingError*)
	END_STRUCT;
	t_ConfigVision : 	STRUCT 
		CameraAngPos : REAL := 0.0; (*Camera angular position on carousel [0 - 360°]*)
		MultiTrigger : BOOL := FALSE; (*Multi trigger system*)
		OffsetMasterPos : REAL := 0.0; (*Orientation offset master position (deg)*)
		OrientationPosSpeed : REAL := 300; (*Orientation offset speed (rpm)*)
		OrientationPosAcc : REAL := 300; (*Orientation offset acceleration/deceleration (rev/s^2)*)
		MutingTime : INT := 5; (*Muting time (ms)*)
		ElaborationTime : INT := 30; (*Elaboration time (ms)*)
	END_STRUCT;
	t_ConfigBelt : 	STRUCT 
		JogSpeed : UINT := 100; (*Jog speed (rpm)*)
	END_STRUCT;
	t_GreaseConfig : 	STRUCT 
		GreaseCycle : USINT := 1; (*Number of cycles of handling lubrication*)
		GreaseTurn : UINT := 9; (*Number of carousel turns for lubrication [x1000]*)
	END_STRUCT;
	t_HandlingOptionalConfig : 	STRUCT 
		Coder : BOOL := FALSE;
		LabelCheck : BOOL := FALSE;
		UPS : BOOL := TRUE;
		Lighting : BOOL := FALSE; (*Lighting*)
		BrokenBottle : BOOL := FALSE;
		BrokenBottleOut : BOOL := FALSE;
		InfeedConveyor : BOOL := FALSE;
		OutfeedConveyor : BOOL := TRUE;
		CarouselGreasing : BOOL := TRUE;
		IBB : BOOL := FALSE; (*IBB*)
		Plates : USINT := 0; (*0 = nothing, 1 = belt, 2 = motorized plates*)
		Chiller : BOOL := FALSE; (*Chiller*)
		Star2In : BOOL := FALSE; (*Star 2 infeed*)
		Star2Out : BOOL := FALSE; (*Star 2 outfeed*)
		Worm2 : BOOL := FALSE; (*Worm 2*)
		WormOut : BOOL := FALSE; (*Worm at outfeed*)
		NoScrew : BOOL := FALSE; (*No worm at infeed*)
		Vision : BOOL := FALSE; (*Vision system*)
		VisionVer : BOOL := FALSE; (*Vision system motorized vertical movement*)
		Pyrometer : BOOL := FALSE; (*Pyrometer*)
		OP4_5 : BOOL := FALSE; (*OP4 and OP5*)
	END_STRUCT;
	t_CoderConfig : 	STRUCT 
		Type : USINT; (*Coder type*)
		Encoder : BOOL; (*Enable encoder emulation*)
		TriggerPos : UINT; (*Trigger position for the coder*)
		Step : UINT; (*Shift register step for trigger*)
		PulsesPerRev : UINT := 1024; (*Pulses per encoder revolution*)
	END_STRUCT;
	t_LabelCheckConfig : 	STRUCT 
		Type : USINT; (*Label check type*)
		Encoder : BOOL; (*Enable encoder emulation*)
		TriggerPos : UINT; (*Trigger position for the label check*)
		BottleStep : UINT; (*Shift register step for bottle presence trigger*)
		RejectStep : UINT; (*Shift register step for reject signal*)
		PulsesPerRev : UINT; (*Pulses per encoder revolution*)
	END_STRUCT;
	t_IBBConfig : 	STRUCT 
		RejectCheckPos : UINT; (*Shift register position for inversion status check*)
	END_STRUCT;
	t_BrokenBottle : 	STRUCT 
		Step : UINT; (*Shift register step for check*)
	END_STRUCT;
END_TYPE
