
ACTION ACT_SpeedManager: 
//######################################## Hmi widget ###########################################
	MCHmi.Speed.SetProdSpeedBPH := VirtualSpeedBPH;

	MCHmi.Speed.WidgetMode		:= gMM[MC].Status.UnitModeCurrent = MODE_JOG;
	MCHmi.Speed.WidgetSettings	:= gMM[MC].Status.UnitModeCurrent = MODE_MANUAL;
	MCHmi.Speed.WidgetShow		:= gMM[MC].Status.UnitModeCurrent = MODE_JOG;

	//######################################## Test page manager ###########################################
	IF PageTest THEN
		IF MCHmi.Speed.LowSpeedReq THEN
			SpeedTestPage	:= MCHmi.Speed.LowSpeedVal;
		
		ELSIF MCHmi.Speed.MediumSpeedReq THEN
			SpeedTestPage	:= MCHmi.Speed.MediumSpeedVal;
			
		ELSIF MCHmi.Speed.HighSpeedReq THEN
			SpeedTestPage	:= MCHmi.Speed.HighSpeedVal;
		END_IF			
	END_IF

	//######################################## Conveyor sensor manager #####################################
	IF MCConfig.Optional.AirConveyor THEN
		//Air conveyors
		TON_Stuck(PT := (UINT_TO_TIME(MCConfig.Interlock.Hw.FallenBottleDelayOn)));
	
		TON_Stuck.IN := MCConfig.Interlock.Hw.FallenBottle AND diStuckBottle AND NOT GateCmdClose;
		
		ErrFallenBottle := TON_Stuck.Q;
		
		ErrEmergencyArea := FALSE;
		
		IF REAL_TO_DINT(gMM[MC].Status.CurMachSpeed * 60) > 0 THEN
			GapDetectCtrlTime 	:= (MCConfig.MachineMaxSpeed * MCConfig.Interlock.Hw.GapDetectDelayOn) / REAL_TO_DINT(gMM[MC].Status.CurMachSpeed * 60);
			TON_GapDetect.IN 	:= MCConfig.Interlock.Hw.GapDetect AND NOT diStuckBottle AND NOT GateCmdClose;
		ELSE
			TON_GapDetect.IN 	:= FALSE;
		END_IF
	
		TON_GapDetect 	(PT := DINT_TO_TIME(GapDetectCtrlTime));
		ErrGapDetect 	:= TON_GapDetect.Q;
	
	ELSE
		//Chain conveyors
		TON_Fallen			(PT := (UINT_TO_TIME(MCConfig.Interlock.Hw.FallenBottleDelayOn)));
		TON_Emergency		(PT := (UINT_TO_TIME(MCConfig.Interlock.Hw.EmergencyAreaDelayOn)));
	
		TON_Fallen.IN := MCConfig.Interlock.Hw.FallenBottle AND ( 
		(MCConfig.Interlock.Hw.FallenBottleType AND diFallenBottleDown AND NOT diFallenBottleUp) OR
		(NOT MCConfig.Interlock.Hw.FallenBottleType AND NOT diFallenBottleUp));
	
		ErrFallenBottle	:= TON_Fallen.Q AND NOT gHandlingInterface.Status.BypassWorm;
	
		TON_Emergency.IN := MCConfig.Interlock.Hw.EmergencyArea AND ( 
		(MCConfig.Interlock.Hw.EmergencyAreaType AND diEmergencyArea) OR
		(NOT MCConfig.Interlock.Hw.EmergencyAreaType AND NOT diEmergencyArea));
	
		ErrEmergencyArea := TON_Emergency.Q;
		
		IF REAL_TO_DINT(gMM[MC].Status.CurMachSpeed * 60) > 0 THEN
			GapDetectCtrlTime 	:= (MCConfig.MachineMaxSpeed * MCConfig.Interlock.Hw.GapDetectDelayOn) / REAL_TO_DINT(gMM[MC].Status.CurMachSpeed * 60);
			TON_GapDetect.IN 	:= MCConfig.Interlock.Hw.GapDetect AND NOT diFallenBottleUp AND NOT diFallenBottleDown AND NOT GateCmdClose;
		ELSE
			TON_GapDetect.IN 	:= FALSE;
		END_IF
		
		TON_GapDetect 	(PT := DINT_TO_TIME(GapDetectCtrlTime));
		ErrGapDetect 	:= TON_GapDetect.Q;

	END_IF
	
	//######################################## Conveyor sensor speed manager ###############################
	IF NOT MCConfig.Syncro THEN
		//Infeed
		IF ConvLbr.LowMediumInfeed AND ConvLbr.MediumHighInfeed THEN
			SpeedInfeed		:= MCRecipeRun.Speed.High;
		ELSIF ConvLbr.LowMediumInfeed AND NOT ConvLbr.MediumHighInfeed THEN
			SpeedInfeed		:= MCRecipeRun.Speed.Medium;
		ELSE
			SpeedInfeed		:= MCRecipeRun.Speed.Low;
		END_IF
		
		//Outfeed
		IF NOT ConvLbr.MediumLowDischarge AND NOT ConvLbr.HighMediumDischarge THEN
			SpeedOutfeed	:= MCRecipeRun.Speed.High;
		ELSIF NOT ConvLbr.MediumLowDischarge AND ConvLbr.HighMediumDischarge THEN
			SpeedOutfeed	:= MCRecipeRun.Speed.Medium;
		ELSE
			SpeedOutfeed	:= MCRecipeRun.Speed.Low;
		END_IF

		SpeedStandAlone		:= MIN(SpeedInfeed, SpeedOutfeed);
		
	ELSE
	
		SpeedStandAlone 	:= 0;

	END_IF

	//######################################## Ext speed manager ###########################################
	IF MCConfig.Syncro THEN
		SpeedExt := ConvLbr.SetPoint * 60;
	ELSE
		SpeedExt := 0;
	END_IF	


	//######################################## 			 #########################################################
	IF MCConfig.Syncro THEN
		SpeedGateAuto := SpeedExt;
	ELSE
		SpeedGateAuto := SpeedStandAlone;
	END_IF
	
	MCHmi.Speed.LineSpeed := SpeedGateAuto;

	//################################ Speed from macro modules ############################################
	ServiceSpeed	:= UDINT_MAX;
	ServiceSpeedReq	:= FALSE;
	FOR i := 1 TO MAX_MACRO DO
		IF gMM[i].Enable AND gMM[i].Status.RemoteInterface.ServiceSpeedReq THEN
			ServiceSpeedReq	:= TRUE;
			TmpServiceSpeed	:= gMM[i].Status.RemoteInterface.ServiceSpeed * 60;
			
			IF (i >= BAY1 AND i <= MAX_BAY) THEN
				IF MCRecipeRun.Bay[i].Type = (GROUP_ROLL OR GROUP_MODE_DUAL) THEN
					TmpServiceSpeed	:= TmpServiceSpeed * 2;
				ELSIF MCRecipeRun.Bay[i].Type = (GROUP_ROLL OR GROUP_MODE_TRIPLE) THEN
					TmpServiceSpeed	:= TmpServiceSpeed * 3;
				END_IF
			END_IF
			
			ServiceSpeed := MIN(ServiceSpeed, TmpServiceSpeed);
		END_IF
	END_FOR

	//######################################## Speed manager 2 #############################################
	IF gMM[MC].Status.UnitModeCurrent = MODE_JOG THEN
		SpeedLimited		:= TRUE;
		UserSpeedLimited	:= FALSE;
		VirtualSpeedBPH		:= MCHmi.Speed.SetJogSpeedBPH;
		
	ELSIF PageTest THEN
		SpeedLimited		:= TRUE;
		UserSpeedLimited	:= FALSE;
		VirtualSpeedBPH 	:= SpeedTestPage;
	
	ELSE 
		SpeedLimited	:= FALSE;
		VirtualSpeedBPH := LIMIT(MIN_SPEED, SpeedGateAuto, MCRecipeRun.Speed.High);
	
		IF GateCmdClose OR GateCloseMode OR GateManualMode THEN
			SpeedLimited	:= TRUE;
			VirtualSpeedBPH := MIN(VirtualSpeedBPH, MCRecipeRun.Speed.Gate);
		END_IF
	
		IF ServiceSpeedReq THEN
			SpeedLimited	:= TRUE;
			VirtualSpeedBPH := MIN(VirtualSpeedBPH, ServiceSpeed);
		END_IF
		
		VirtualSpeedBPH 	:= MIN(VirtualSpeedBPH, MCHmi.Speed.UserSpeed);
		UserSpeedLimited 	:= MCHmi.Speed.UserSpeed < MCRecipeRun.Speed.High;			//Speed limited by user
	END_IF

	VirtualSpeedBPH := MIN(VirtualSpeedBPH, MCConfig.MachineMaxSpeed);					//Limit calculated speed
	VirtualSpeed := VirtualSpeedBPH / 10;												//Convert to deg/s for virtual master

	//######################################## Actual machine speed ########################################
	MCHmi.Speed.ActualSpeedBPH := REAL_TO_UDINT(gMM[MC].Status.CurMachSpeed * 60);
	MCHmi.Speed.ActualSpeedBPM := UDINT_TO_UINT(MCHmi.Speed.ActualSpeedBPH / 60);

	//######################################## Speed threshold #############################################
	GateSpeedOk		:= MCHmi.Speed.ActualSpeedBPH <= MCRecipeRun.Speed.Gate;

	//######################################## Ramp #############################################
	//Quick ramp from macromodule
	QuickRampMacro := FALSE;
	FOR i := 0 TO MAX_BAY - 1 DO
		FOR j := 0 TO 1 DO
			QuickRampMacro := QuickRampMacro OR (gMM[GROUP1_1+i+10*j].Admin.TotalAlarm.QuickRamp AND gMM[GROUP1_1+i+10*j].Enable);
		END_FOR
	END_FOR
	QuickRampMacro := QuickRampMacro OR gMM[HANDLING].Admin.TotalAlarm.QuickRamp OR 
						gMM[HOTMELT_AUX].Admin.TotalAlarm.QuickRamp AND gMM[HOTMELT_AUX].Enable;
						
	//Acceleration ramp
	IF MCRecipeRun.Speed.Ramp1Acc <> 0 THEN
		RampAcc1	:= UDINT_TO_UINT(MCRecipeRun.Speed.High / 10 * 1000 /  MCRecipeRun.Speed.Ramp1Acc);
	END_IF
	
	//Deceleration ramp for normal stop and change velocity
	IF MCRecipeRun.Speed.Ramp1Dec <> 0 THEN
		RampDecFast	:= UDINT_TO_UINT(MCRecipeRun.Speed.High / 10 * 1000 /  MCRecipeRun.Speed.Ramp1Dec);
	END_IF
	
	//Deceleration ramp for quick stop
	IF MCRecipeRun.Speed.EmergencyDec <> 0 THEN
		RampDecEmgy	:= UDINT_TO_UINT(MCRecipeRun.Speed.High / 10 * 1000 /  MCRecipeRun.Speed.EmergencyDec);
	END_IF
	
	IF gMM[MC].Status.UnitModeCurrent = MODE_AUTO THEN
		//Select acceleration ramp
		VirtualRampAcc := RampAcc1;
		
		//Select deceleration ramp
		IF gMM[MC].Status.StateCurrent = ABORTING THEN
			VirtualRampDec	:= RAMP_SAFETY;
			
		ELSIF gMM[MC].Admin.TotalAlarm.QuickRamp OR QuickRampMacro THEN
			VirtualRampDec := RampDecEmgy;
			
		ELSE
			VirtualRampDec := RampDecFast;

		END_IF
	ELSE
		//Jog and manual
		VirtualRampAcc	:= RampAcc1;
		VirtualRampDec	:= RampDecEmgy;
	END_IF

END_ACTION
