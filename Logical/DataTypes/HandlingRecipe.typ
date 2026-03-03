(*Recipe*)

TYPE
	t_HandlingRecipe : 	STRUCT 
		Carousel : t_RecipeCarousel;
		Worm : t_RecipeWorm;
		Worm2 : t_RecipeWorm;
		WormOut : t_RecipeWorm;
		Star1In : t_RecipeRealAxis;
		Star1Out : t_RecipeRealAxis;
		Star2In : t_RecipeRealAxis;
		Star2Out : t_RecipeRealAxis;
		Conveyor : t_RecipeConveyor;
		Belt : t_RecipeBelt;
		Plates : t_RecipePlates;
		Vision : t_VisionRecipe;
		IBB : t_IBBRecipe;
		Coder : t_CoderRecipe;
		LabelCheck : t_LabelCheckRecipe;
		Bypass : BOOL; (*Enable bypass mode in machine*)
		BypassInLine : BOOL; (*Enable bypass mode in line*)
	END_STRUCT;
	t_RecipePlates : 	STRUCT 
		BottleDiameter : UINT := 65; (*Bottle diameter (mm)*)
		Offset1 : REAL := 0.0; (*Value of offset 1 (mm)*)
		Offset2 : REAL := 0.0; (*Value of offset 2 (mm)*)
		Offset3 : REAL := 0.0; (*Value of offset 3 (mm)*)
		Offset1MasterPos : REAL := 40.0; (*Master position at offset 1 (deg)*)
		Offset2MasterPos : REAL := 200.0; (*Master position at offset 2 (deg)*)
		Offset3MasterPos : REAL := 250.0; (*Master position at offset 3 (deg)*)
		OffsetBackMasterPos : REAL := 300.0; (*Master position at back offset (deg)*)
		Offset1Speed : INT := 100; (*Speed at offset 1 (rpm)*)
		Offset2Speed : INT := 100; (*Speed at offset 2 (rpm)*)
		Offset3Speed : INT := 100; (*Speed at offset 3 (rpm)*)
		OffsetBackSpeed : INT := 100; (*Speed at back offset (rpm)*)
		Offset1Acc : INT := 60; (*Acceleration at offset 1 (rev/s^2)*)
		Offset2Acc : INT := 60; (*Acceleration at offset 2 (rev/s^2)*)
		Offset3Acc : INT := 60; (*Acceleration at offset 3 (rev/s^2)*)
		OffsetBackAcc : INT := 60; (*Acceleration at back offset (rev/s^2)*)
		OmegaGeoEtic : REAL := 29.9; (*Speed max of the plates (deg/s)*)
		GroupPos : REAL := 180; (*Position of the group (deg)*)
		Assest : REAL := 30.0; (*Segment for reach the correct speed (deg)*)
		Beta : REAL := 3.652; (*Angle wich the plates need to be in constant speed (deg)*)
		CamNumber : INT; (*Plates cam number*)
		VisionEnable : BOOL := 0; (*Enable orientation with camera*)
		TriggerWindow : UINT := 90; (*Trigger window size (0..100 %)*)
		TriggerNum : UINT := 1; (*Number of triggers*)
		VisionOrientationOffset : INT := 0; (*Orientation starting offset*)
		PosCameraX : REAL := 0.0; (*Camera horizontal position (mm)*)
		PosCameraY : REAL := 0.0; (*Camera vertical position (mm)*)
		PosLampY : REAL := 0.0; (*Lamp vertical position (mm)*)
		PosLampR : REAL := 0.0; (*Lamp angular position (deg)*)
	END_STRUCT;
	t_RecipeCarousel : 	STRUCT 
		Height : REAL; (*Carousel height (mm)*)
		HeadHeight : REAL; (*Head height (mm)*)
		JackPressure : UINT; (*Jack pressure setpoint (mbar)*)
		BottlePressure : UINT; (*Bottle pressure setpoint (mbar)*)
		InPhaseStopPos : UINT; (*In phase stop position (deg)*)
	END_STRUCT;
	t_RecipeWorm : 	STRUCT 
		HorizontalPos : REAL := 0.0; (*Horizontal position (mm)*)
		VerticalPos : UINT := 0; (*Vertical position (mm)*)
		Phasing : UINT := 0; (*Phasing - Master position where the axis starts (deg)*)
		Offset : UINT := 0; (*Offset - Slave position where the axis stops (deg)*)
		TorqueLimit : UINT := 100; (*Torque limit (%)*)
	END_STRUCT;
	t_RecipeBelt : 	STRUCT 
		SpeedRatio : INT := 1000; (*Belt speed at max carousel speed (rpm)*)
	END_STRUCT;
	t_RecipeConveyor : 	STRUCT 
		SpeedIn : INT := 50; (*Infeed conveyor speed (%)*)
		SpeedOut : INT := 50; (*Outfeed conveyor speed (%)*)
		EnableAutoOff : BOOL := FALSE; (*Enable power saving*)
		TimerAutoOff : UINT := 300; (*Timer for power saving (s)*)
	END_STRUCT;
	t_CoderRecipe : 	STRUCT 
		HorizontalPos : UINT := 0; (*Coder horizontal position*)
		VerticalPos : UINT := 0; (*Coder vertical position*)
		AngularPos : REAL := 0; (*Coder angular position*)
	END_STRUCT;
	t_LabelCheckRecipe : 	STRUCT 
		HorizontalPos : UINT := 0; (*Label check horizontal position*)
		VerticalPos : UINT := 0; (*Label check vertical position*)
		RadialPos : UINT := 0; (*Label check radial position*)
		BacklightHorizontalPos : UINT := 0; (*Backlight horizontal position [mm]*)
		BacklightVerticalPos1 : UINT := 0; (*Backlight vertical position 1 [mm]*)
		BacklightVerticalPos2 : UINT := 0; (*Backlight vertical position 2 [mm]*)
	END_STRUCT;
	t_IBBRecipe : 	STRUCT 
		MstDegree1 : INT := 120; (*Master cycle position start inversion move (degrees)*)
		PosInvLin : INT := 200; (*Inversion move (with nominal torque) position (dmm)*)
		SpeInvLin : INT := 250; (*Inversion move (with nominal torque) speed (mm/S)*)
		AccDecInvLin : UINT := 5000; (*Inversion move (with nominal torque) acceleration/deceleration (mm/S^2)*)
		TO_EndInvMove : INT := 100; (*Timeout after inversion move (ms)*)
		ForceNominal : INT := 500; (*Linear Slave force limit nominal value (N)*)
		PosBackLin : INT := 0; (*Back move (with nominal torque) position (dmm)*)
		BackMoveCond : BOOL := 0; (*Back move condition (0 = time, 1 = position)*)
		MstDegree1Down : INT := 185; (*Master cycle position start Back move (degrees)*)
		MstDegree2 : INT := 230; (*Master cycle position start checking move (degrees)*)
		PosCheckLin : INT := 40; (*Checking move (with reduced torque) position (dmm)*)
		SpeCheckLin : INT := 250; (*Checking move (with reduced torque) speed (mm/S)*)
		AccDecCheckLin : UINT := 5000; (*Checking move (with reduced torque) acceleration/deceleration (mm/S^2)*)
		ForceLimit : INT := 200; (*Linear Slave force limit reduced value (N)*)
		CheckPosLimitLo : INT := 30; (*Checking move good position range low limit (mm)*)
		CheckPosLimitHi : INT := 40; (*Checking move good position range high limit (mm)*)
		Cleaning : t_IBBCleaningRecipe; (*Cleaning*)
	END_STRUCT;
	t_IBBCleaningRecipe : 	STRUCT 
		Bottle : UDINT := 135000; (*Number of bottles before cleaning start cycle*)
		CleanRot : UDINT := 4; (*Cleaning phase carousel rotation setpoint*)
		RinseRot : UDINT := 10; (*Rinsing phase carousel rotation setpoint*)
	END_STRUCT;
	t_VisionRecipe : 	STRUCT 
		VisionVerPos : REAL; (*Vision system vertical position (mm)*)
		VisionRadialPos : REAL; (*Vision system radial position (mm)*)
	END_STRUCT;
END_TYPE
