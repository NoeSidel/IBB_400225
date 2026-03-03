(********************************************************************
 * COPYRIGHT -- Sidel
 ********************************************************************
 * Program: Hmi
 * File: HmiCyclic.st
 ********************************************************************
 * Implementation of program Hmi
 ********************************************************************)

PROGRAM _CYCLIC
	//Refresh pointers
	PackML					ACCESS ADR(gMM[MacroNum]);
	
	//Call variables only for reference
	HandlingRecipeEdit;
	HandlingRecipeRun;
	HandlingConfig;
	
	//Decode actual page id
	PageDeviceTest	:= HandlingHMI.PageDeviceTest;
	
	ACT_Axis;
	ACT_Alarm;

	//Omac mode and state
	HandlingHMI.OmacMode		:= PackML.Status.UnitModeCurrent;
	HandlingHMI.OmacState		:= PackML.Status.StateCurrent;
	
	//Start process
	RF_StartProcessCmd.CLK		:= PackML.Command.RemoteInterface.StartProcess;
	RF_StartProcessCmd();
	
	RF_StopProcessCmd.CLK		:= PackML.Command.RemoteInterface.StopProcess;
	RF_StopProcessCmd();
	
	PackML.Status.RemoteInterface.ProcessOk := TRUE;
	
	//Change format
	F_GoToRecipe.CLK	:= PackML.Command.RemoteInterface.GoToRecipe;
	F_GoToRecipe();

	F_GoToHome.CLK		:= PackML.Command.RemoteInterface.GoToHome;
	F_GoToHome();
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Head lifting
	//
	gModules[HEADLIFT].Enable	:= TRUE;
	HeadLiftPar.Speed;
	HeadLiftPar.AnalogMin		:= HandlingConfig.HeadLifting.MinAnalog;
	HeadLiftPar.AnalogMax		:= HandlingConfig.HeadLifting.MaxAnalog;
	HeadLiftPar.PosMin			:= HandlingConfig.HeadLifting.MinPos;
	HeadLiftPar.PosMax			:= HandlingConfig.HeadLifting.MaxPos;
		
	HandlingHMI.HeadLifting.WithEncoder	:= TRUE;

	IF HandlingHMI.HeadLifting.SaveToRecipe THEN
		HandlingRecipeEdit.Carousel.HeadHeight := HeadLiftVal.Pos;
	END_IF
	
	TON_HeadLimited.IN	:= HeadLiftVal.JogLimited;
	TON_HeadLimited(PT := T#10s);
	
	TON_FirstHomeHeadLift.IN	:= HandlingHMI.HeadLifting.FirstHome;
	TON_FirstHomeHeadLift(PT := T#3s);
		
	gModules[HEADLIFT].Control.FirstHomeReq	:= TON_FirstHomeHeadLift.Q;
	IF gModules[HEADLIFT].Control.FirstHomeReq THEN
		HeadLiftPar.Pos	:= HandlingConfig.HeadLifting.MinPos;
	END_IF
	
	//Manual command
	IF gMM[HANDLING].Status.UnitModeCurrent = MODE_MANUAL AND gMM[HANDLING].Status.StateCurrent = IDLE THEN
		//Lift
		IF HandlingHMI.HeadLifting.PositiveSafe THEN
			HeadLiftPar.JogDirection			:= TRUE;
			HeadLiftPar.DisableTimeout			:= FALSE;
			gModules[HEADLIFT].Control.JogReq	:= TRUE;
		ELSIF HandlingHMI.HeadLifting.NegativeSafe THEN
			HeadLiftPar.JogDirection			:= FALSE;
			HeadLiftPar.DisableTimeout			:= FALSE;
			gModules[HEADLIFT].Control.JogReq	:= TRUE;

		ELSIF HandlingHMI.HeadLifting.PositiveUnsafe THEN
			HeadLiftPar.JogDirection			:= TRUE;
			HeadLiftPar.DisableTimeout			:= TRUE;
			gModules[HEADLIFT].Control.JogReq	:= TRUE;
		ELSIF HandlingHMI.HeadLifting.NegativeUnsafe THEN
			HeadLiftPar.JogDirection			:= FALSE;
			HeadLiftPar.DisableTimeout			:= TRUE;
			gModules[HEADLIFT].Control.JogReq	:= TRUE;

		ELSE
			gModules[HEADLIFT].Control.JogReq	:= FALSE;	
		END_IF

		//Go to recipe position
		IF (HandlingHMI.HeadLifting.Automatic OR PackML.Command.RemoteInterface.GoToRecipe) AND NOT HeadLiftAtRecipe THEN
			HeadLiftPar.Pos	:= HandlingRecipeRun.Carousel.HeadHeight;
			HeadLiftPar.DisableTimeout			:= FALSE;
			gModules[HEADLIFT].Control.PosReq	:= TRUE;
			HandlingHMI.HeadLifting.AutoActive	:= TRUE;
			HandlingHMI.HeadLifting.HomeActive	:= FALSE;
		END_IF
			
		//Go to home
		IF (HandlingHMI.HeadLifting.Home OR PackML.Command.RemoteInterface.GoToHome) AND NOT HeadLiftAtHome THEN
			HeadLiftPar.Pos	:= HeadLiftPar.PosMax;
			HeadLiftPar.DisableTimeout			:= FALSE;
			gModules[HEADLIFT].Control.PosReq	:= TRUE;
			HandlingHMI.HeadLifting.AutoActive	:= FALSE;
			HandlingHMI.HeadLifting.HomeActive	:= TRUE;
		END_IF
			
		IF gModules[HEADLIFT].Status.PosDone OR gModules[HEADLIFT].Control.JogReq OR TON_HeadLimited.Q OR
			F_GoToRecipe.Q OR F_GoToHome.Q THEN
			
			gModules[HEADLIFT].Control.PosReq	:= FALSE;
		END_IF

	END_IF
		
	//Reset auto active and home active
	IF NOT gModules[HEADLIFT].Control.PosReq THEN
		HandlingHMI.HeadLifting.AutoActive	:= FALSE;
		HandlingHMI.HeadLifting.HomeActive	:= FALSE;
	END_IF	

	//////////////////////////////////////////////////////////////////////////////
	//
	// Vision vertical
	//
	gModules[VISION_VERTICAL].Enable	:= HandlingConfig.Optional.VisionVer;
	VisionVerticalPar.Speed;
	VisionVerticalPar.AnalogMin			:= HandlingConfig.VisionVer.MinAnalog;
	VisionVerticalPar.AnalogMax			:= HandlingConfig.VisionVer.MaxAnalog;
	VisionVerticalPar.PosMin			:= HandlingConfig.VisionVer.MinPos;
	VisionVerticalPar.PosMax			:= HandlingConfig.VisionVer.MaxPos;
	
	HandlingHMI.VisionVer.WithEncoder	:= TRUE;
	
	IF HandlingHMI.VisionVer.SaveToRecipe THEN
		HandlingRecipeEdit.Vision.VisionVerPos := VisionVerticalVal.Pos;
	END_IF
		
	//Manual command in every mode
	TON_FirstHomeVisionVer.IN := HandlingHMI.VisionVer.FirstHome;
	TON_FirstHomeVisionVer(PT := T#3s);
	
	gModules[VISION_VERTICAL].Control.FirstHomeReq	:= TON_FirstHomeVisionVer.Q;
	IF gModules[VISION_VERTICAL].Control.FirstHomeReq THEN
		VisionVerticalPar.Pos	:= 0;
	END_IF
	
	//Manual command
	IF PackML.Status.UnitModeCurrent = MODE_MANUAL AND PackML.Status.StateCurrent = IDLE THEN
		IF HandlingHMI.VisionVer.PositiveSafe THEN
			VisionVerticalPar.JogDirection				:= TRUE;
			VisionVerticalPar.DisableTimeout			:= FALSE;
			gModules[VISION_VERTICAL].Control.JogReq	:= TRUE;
		ELSIF HandlingHMI.VisionVer.NegativeSafe THEN
			VisionVerticalPar.JogDirection				:= FALSE;
			VisionVerticalPar.DisableTimeout			:= FALSE;
			gModules[VISION_VERTICAL].Control.JogReq	:= TRUE;
			
		ELSIF HandlingHMI.VisionVer.PositiveUnsafe THEN
			VisionVerticalPar.JogDirection				:= TRUE;
			VisionVerticalPar.DisableTimeout			:= TRUE;
			gModules[VISION_VERTICAL].Control.JogReq	:= TRUE;
		ELSIF HandlingHMI.VisionVer.NegativeUnsafe THEN
			VisionVerticalPar.JogDirection				:= FALSE;
			VisionVerticalPar.DisableTimeout			:= TRUE;
			gModules[VISION_VERTICAL].Control.JogReq	:= TRUE;
			
		ELSE
			gModules[VISION_VERTICAL].Control.JogReq	:= FALSE;
		END_IF

		//Go to recipe position
		IF (HandlingHMI.VisionVer.Automatic OR PackML.Command.RemoteInterface.GoToRecipe) AND NOT VisionVerAtRecipe THEN
			VisionVerticalPar.Pos						:= HandlingRecipeRun.Vision.VisionVerPos;
			VisionVerticalPar.DisableTimeout			:= FALSE;
			gModules[VISION_VERTICAL].Control.PosReq	:= TRUE;
			HandlingHMI.VisionVer.AutoActive			:= TRUE;
			HandlingHMI.VisionVer.HomeActive			:= FALSE;
		END_IF
			
		//Go to home
		IF (HandlingHMI.VisionVer.Home OR PackML.Command.RemoteInterface.GoToHome) AND NOT VisionVerAtHome THEN
			VisionVerticalPar.Pos						:= VisionVerticalPar.PosMax;
			VisionVerticalPar.DisableTimeout			:= FALSE;
			gModules[VISION_VERTICAL].Control.PosReq	:= TRUE;
			HandlingHMI.VisionVer.AutoActive			:= FALSE;
			HandlingHMI.VisionVer.HomeActive			:= TRUE;
		END_IF
			
		IF gModules[VISION_VERTICAL].Status.PosDone OR gModules[VISION_VERTICAL].Control.JogReq OR VisionVerticalVal.JogLimited OR 
			F_GoToRecipe.Q OR F_GoToHome.Q THEN
			
			gModules[VISION_VERTICAL].Control.PosReq	:= FALSE;
		END_IF

	END_IF
	
	//Reset auto active and home active
	IF NOT gModules[VISION_VERTICAL].Control.PosReq THEN
		HandlingHMI.VisionVer.AutoActive	:= FALSE;
		HandlingHMI.VisionVer.HomeActive	:= FALSE;
	END_IF
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Infeed conveyor
	//
	gModules[CONVIN].Enable		:= HandlingConfig.Optional.InfeedConveyor;
	ConvInPar.Direction			:= TRUE;

	IF PackML.Admin.MachDesignSpeed <> 0 THEN
		ConvInRef		:= PackML.Status.CurMachSpeed						/ (gMachineMaxSpeed / 60) * HandlingRecipeRun.Conveyor.SpeedIn;
		ConvInRefLim	:= MAX(MIN_SPEED / 60, PackML.Status.CurMachSpeed)	/ (gMachineMaxSpeed / 60) * HandlingRecipeRun.Conveyor.SpeedIn;
	ELSE
		ConvInRef		:= 0;
		ConvInRefLim	:= 0;
	END_IF
	
	IF gMM[HANDLING].Status.UnitModeCurrent = MODE_AUTO THEN
		IF gHandlingInterface.Command.Freeze THEN
			IF gMachineStopped THEN
				ConvInPar.Speed		:= 0;
			ELSE
				ConvInPar.Speed		:= ConvInRef;
			END_IF
		
		ELSIF TON_ConvInStandby.Q THEN										//Conveyor standby
			ConvInPar.Speed		:= 0;
		
		ELSIF TON_ConvInNoScrew.Q THEN
			ConvInPar.Speed		:= 0;
			
		ELSE
			ConvInPar.Speed			:= ConvInRefLim;
		END_IF
		
	ELSIF gMM[HANDLING].Status.UnitModeCurrent = MODE_JOG THEN
		ConvInPar.Speed				:= ConvInRef;
	END_IF
	
	HandlingRecipeRun.Conveyor.TimerAutoOff := MAX(1, HandlingRecipeRun.Conveyor.TimerAutoOff);
	
	TON_ConvInStandby.IN := HandlingRecipeRun.Conveyor.EnableAutoOff AND NOT gMM[MC].Status.EquipmentInterlock.Starved AND
								(gMachineStopped OR gHandlingInterface.Command.CloseInfeed);
	TON_ConvInStandby(PT := UINT_TO_TIME(HandlingRecipeRun.Conveyor.TimerAutoOff) * 1000);
	
	TON_ConvInNoScrew.IN := HandlingConfig.Optional.NoScrew AND NOT gMM[MC].Status.EquipmentInterlock.Starved AND
								(gMachineStopped OR gHandlingInterface.Command.CloseInfeed);
	TON_ConvInNoScrew(PT := T#2s);
	
	gHandlingInterface.Status.ConvSpeedOk := gModules[CONVIN].Status.SyncActive AND ConvInVal.AtReference OR
												NOT gModules[CONVIN].Status.InitDone AND gModules[CONVOUT].Status.SyncActive AND ConvOutVal.AtReference OR
												NOT gModules[CONVOUT].Status.InitDone;

	//////////////////////////////////////////////////////////////////////////////
	//
	// Outfeed conveyor
	//
	gModules[CONVOUT].Enable	:= HandlingConfig.Optional.OutfeedConveyor;
	ConvOutPar.Direction		:= TRUE;

	IF PackML.Admin.MachDesignSpeed <> 0 THEN
		ConvOutRef		:= PackML.Status.CurMachSpeed 						/ (gMachineMaxSpeed / 60) * HandlingRecipeRun.Conveyor.SpeedOut;
		ConvOutRefLim	:= MAX(MIN_SPEED / 60, PackML.Status.CurMachSpeed)	/ (gMachineMaxSpeed / 60) * HandlingRecipeRun.Conveyor.SpeedOut;
	ELSE
		ConvOutRef		:= 0;
		ConvOutRefLim	:= 0;
	END_IF
	
	IF gMM[HANDLING].Status.UnitModeCurrent = MODE_AUTO THEN
		IF gHandlingInterface.Command.Freeze THEN
			IF gMachineStopped THEN
				ConvOutPar.Speed	:= 0;
			ELSE
				ConvOutPar.Speed	:= ConvOutRef;
			END_IF
		
		ELSIF TON_ConvOutStandby.Q THEN										//Conveyor standby
			ConvOutPar.Speed		:= 0;
		ELSE
			ConvOutPar.Speed		:= ConvOutRefLim;
		END_IF
		
	ELSIF gMM[HANDLING].Status.UnitModeCurrent = MODE_JOG THEN
		ConvOutPar.Speed			:= ConvOutRef;
	END_IF
	
	TON_ConvOutStandby.IN := HandlingRecipeRun.Conveyor.EnableAutoOff AND gMachineEmpty AND NOT gMM[MC].Status.EquipmentInterlock.Blocked AND
								(TON_ConvInStandby.IN OR NOT gModules[CONVIN].Status.InitDone);
	TON_ConvOutStandby(PT := UINT_TO_TIME(HandlingRecipeRun.Conveyor.TimerAutoOff) * 1000);
		
	//////////////////////////////////////////////////////////////////////////////
	//
	// IBB
	//
	gModules[IBB].Enable	:= HandlingConfig.Optional.IBB AND NOT (BypassMode AND Bypass2Star);
	gHandlingInterface.Status.IBB	:= HandlingConfig.Optional.IBB;

	//Common parameters
	IBBPar.ForceNominal		:= HandlingRecipeRun.IBB.ForceNominal;
	IBBPar.NumberOfPlates	:= HandlingConfig.NumberOfPlates;
	IBBPar.MstDegreeSafe	:= 340;
	
	IF HandlingConfig.NumberOfPlates <> 0 AND gModules[CAROUSEL].Status.InitDone THEN
		IBBPar.MasterPos	:= LREAL_TO_REAL(CarouselVal.Pos / HandlingConfig.NumberOfPlates);
	END_IF

	//Program drives
	IF HandlingHMI.IBB.LoadAll THEN
		//Program all drives
		IBBPar.LoadParam	:= REAL_TO_DINT(EXPT(2, IBBPar.NumberOfPlates)) - 1;
	ELSIF HandlingHMI.IBB.LoadSel THEN
		//Program only selected drive
		IF HandlingHMI.IBB.SelHead >= 1 AND HandlingHMI.IBB.SelHead <= IBBPar.NumberOfPlates THEN
			IBBPar.LoadParam	:= REAL_TO_DINT(EXPT(2, HandlingHMI.IBB.SelHead-1));
			END_IF
		
		ELSIF BypassMode AND Bypass2Star THEN
			ConvInPar.Speed		:= ConvInRef;
		
		ELSE
		//Reset mask
		IBBPar.LoadParam	:= 0;
	END_IF

	//Select working mode
	R_ChangeTool.CLK	:= HandlingHMI.IBB.ChangeToolCmd;
	R_ChangeTool();
	
	R_TestForce.CLK		:= HandlingHMI.IBB.TestForceCmd;
	R_TestForce();
	
	R_Cleaning.CLK		:= HandlingHMI.IBB.Cleaning.Cmd;
	R_Cleaning();
	
	IF R_ChangeTool.Q THEN
		IF HandlingHMI.IBB.ChangeToolState THEN
			HandlingHMI.IBB.ChangeToolState	:= FALSE;
		ELSIF gMachineEmpty AND NOT HandlingHMI.IBB.TestForceState AND NOT HandlingHMI.IBB.Cleaning.Active THEN
			HandlingHMI.IBB.ChangeToolState	:= TRUE;
		END_IF

	ELSIF R_TestForce.Q THEN
		IF HandlingHMI.IBB.TestForceState THEN
			HandlingHMI.IBB.TestForceState	:= FALSE;
		ELSIF gMachineEmpty AND NOT HandlingHMI.IBB.ChangeToolState AND NOT HandlingHMI.IBB.Cleaning.Active THEN
			HandlingHMI.IBB.TestForceState	:= TRUE;
		END_IF

	ELSIF R_Cleaning.Q THEN
		IF HandlingHMI.IBB.Cleaning.Active THEN
			HandlingHMI.IBB.Cleaning.Active	:= FALSE;
		ELSIF NOT HandlingHMI.IBB.ChangeToolState AND NOT HandlingHMI.IBB.TestForceState THEN
			HandlingHMI.IBB.Cleaning.Active	:= TRUE;
		END_IF
	END_IF

	//Working mode
	IF HandlingHMI.IBB.ChangeToolState THEN
		//Change tool
		IBBPar.SelAuto				:= 0;				//Inversion + check
		
		IBBPar.MstDegree1			:= 80;
		IBBPar.PosInvLin			:= 440;
		IBBPar.SpeInvLin			:= 500;
		IBBPar.AccDecInvLin			:= 500;
		IBBPar.TO_EndInvMove		:= 10;
		IBBPar.PosBackLin			:= IBBPar.PosInvLin;
	
		IBBPar.MstDegree2			:= 250;
		IBBPar.PosCheckLin			:= 0;
		IBBPar.SpeCheckLin			:= 500;
		IBBPar.AccDecCheckLin		:= 500;

		//Parameters not used - written only to pass sanity check
		IBBPar.CheckPosLimitLo		:= (IBBPar.PosCheckLin / 10) - 1;
		IBBPar.CheckPosLimitHi		:= (IBBPar.PosCheckLin / 10) + 1;
		IBBPar.CheckForceLimitLo	:= 0;
		IBBPar.CheckForceLimitHi	:= 0;
		
	ELSIF HandlingHMI.IBB.TestForceState THEN
		//Test motor force		
		IBBPar.SelAuto				:= 0;									//Inversion + check
		
		IBBPar.PosInvLin			:= HandlingRecipeRun.IBB.PosInvLin;
		IBBPar.SpeInvLin			:= HandlingRecipeRun.IBB.SpeInvLin;
		IBBPar.AccDecInvLin			:= 5000;
		IBBPar.TO_EndInvMove		:= 0;
		IBBPar.PosBackLin			:= 0;
		IBBPar.BackMoveCond			:= 0;									//0 = time
		IBBPar.MstDegree1			:= HandlingRecipeRun.IBB.MstDegree1 - REAL_TO_INT ((IBBPar.PosInvLin / 10.0) / IBBPar.SpeInvLin * (gMM[HANDLING].Status.CurMachSpeed * 360 / 60 / IBBPar.NumberOfPlates));
		IBBPar.MstDegree1Down		:= HandlingRecipeRun.IBB.MstDegree1Down;
		
		IBBPar.MstDegree2			:= IBBPar.MstDegree1;
		IBBPar.PosCheckLin			:= 0;
		IBBPar.SpeCheckLin			:= IBBPar.SpeInvLin;
		IBBPar.AccDecCheckLin		:= IBBPar.AccDecInvLin;

		IBBPar.CheckForceLimitLo	:= 300;								//Error if force > 300N
		IBBPar.CheckForceLimitHi	:= 0;
		
	ELSIF HandlingHMI.IBB.Cleaning.Active THEN
		//Cleaning
		IBBPar.SelAuto				:= 0;									//Inversion + check
		
		IBBPar.MstDegree1			:= 80;
		IBBPar.PosInvLin			:= 440;
		IBBPar.SpeInvLin			:= 500;
		IBBPar.AccDecInvLin			:= 50000;
		IBBPar.TO_EndInvMove		:= 500;
		IBBPar.PosBackLin			:= 0;
		IBBPar.BackMoveCond			:= 0;
	
		IBBPar.MstDegree2			:= 220;
		IBBPar.PosCheckLin			:= IBBPar.PosInvLin;
		IBBPar.SpeCheckLin			:= IBBPar.SpeInvLin;
		IBBPar.AccDecCheckLin		:= IBBPar.AccDecInvLin;

		//Parameters not used - written only to pass sanity check
		IBBPar.CheckPosLimitLo		:= (IBBPar.PosCheckLin / 10) - 1;
		IBBPar.CheckPosLimitHi		:= (IBBPar.PosCheckLin / 10) + 1;
		IBBPar.CheckForceLimitLo	:= 0;
		IBBPar.CheckForceLimitHi	:= 0;
		
	ELSE
		//Normal production
		IBBPar.SelAuto				:= 0;									//Inversion + check
		
		IBBPar.PosInvLin			:= HandlingRecipeRun.IBB.PosInvLin;
		IBBPar.SpeInvLin			:= HandlingRecipeRun.IBB.SpeInvLin;
		IBBPar.AccDecInvLin			:= 5000;
		IBBPar.TO_EndInvMove		:= 0;
		IBBPar.PosBackLin			:= 0;
		IBBPar.BackMoveCond			:= 0;									//0 = time
		IBBPar.MstDegree1			:= HandlingRecipeRun.IBB.MstDegree1 - REAL_TO_INT ((IBBPar.PosInvLin / 10.0) / IBBPar.SpeInvLin * (gMM[HANDLING].Status.CurMachSpeed * 360 / 60 / IBBPar.NumberOfPlates));
		IBBPar.MstDegree1Down		:= HandlingRecipeRun.IBB.MstDegree1Down;
		
		IBBPar.MstDegree2			:= HandlingRecipeRun.IBB.MstDegree2;
		IBBPar.PosCheckLin			:= HandlingRecipeRun.IBB.PosCheckLin;
		IBBPar.SpeCheckLin			:= HandlingRecipeRun.IBB.SpeCheckLin;
		IBBPar.AccDecCheckLin		:= 5000;
		IBBPar.ForceLimit			:= HandlingRecipeRun.IBB.ForceLimit;
		IBBPar.CheckPosLimitLo		:= HandlingRecipeRun.IBB.CheckPosLimitLo;
		IBBPar.CheckPosLimitHi		:= HandlingRecipeRun.IBB.CheckPosLimitHi;

		//Parameters not used - written only to pass sanity check
		IBBPar.CheckForceLimitLo	:= 300;
		IBBPar.CheckForceLimitHi	:= 0;
		
	END_IF
	
	//Loss of home
	IF FALSE THEN
		gModules[IBB].Control.HomeClear	:= TRUE;						//Clear home done bit
	END_IF
	
	IF NOT gModules[IBB].Status.HomeDone THEN
		gModules[IBB].Control.HomeClear	:= FALSE;						//Disable home clear
		gModules[IBB].Control.AutoReq	:= FALSE;						//Disable automatic cycle
	END_IF
	
	//Reset statistical counters
	IBBPar.ResetCount	:= HandlingHMI.IBB.ResetCount;
	
	(***** Read output values from modules ******)
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Head lifting
	//
	HandlingHMI.HeadLifting.Pos			:= HeadLiftVal.Pos;
	HandlingHMI.HeadLifting.EncoderPos	:= REAL_TO_DINT(HeadLiftVal.AnalogPos);
	HandlingHMI.HeadLifting.OnNegLimit	:= HeadLiftVal.AtBottom;
	HandlingHMI.HeadLifting.OnPosLimit	:= HeadLiftVal.AtTop;
	HandlingHMI.HeadLifting.Moving		:= gModules[HEADLIFT].Status.ModuleInMovement;
	HandlingHMI.HeadLifting.Fault		:= gModules[HEADLIFT].Status.Error <> 0;
	
	IF PackML.Status.InitDone THEN
		IF (gModules[HEADLIFT].Status.PosDone OR TON_HeadLimited.Q) AND (HeadLiftPar.Pos = HeadLiftPar.PosMax) THEN
			HeadLiftAtHome		:= TRUE;
		ELSIF gModules[HEADLIFT].Status.PosDone AND (HeadLiftPar.Pos = HandlingRecipeRun.Carousel.HeadHeight) THEN
			HeadLiftAtRecipe	:= TRUE;
			OldRecHeadLiftPos	:= HandlingRecipeRun.Carousel.HeadHeight;
		ELSIF gModules[HEADLIFT].Status.ModuleInMovement THEN
			HeadLiftAtHome		:= FALSE;
			HeadLiftAtRecipe	:= FALSE;
		ELSIF HandlingRecipeRun.Carousel.HeadHeight <> OldRecHeadLiftPos THEN
			HeadLiftAtRecipe	:= FALSE;
		END_IF
	END_IF
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Vision vertical
	//
	HandlingHMI.VisionVer.Pos			:= VisionVerticalVal.Pos;
	HandlingHMI.VisionVer.EncoderPos	:= REAL_TO_DINT(VisionVerticalVal.AnalogPos);
	HandlingHMI.VisionVer.OnPosLimit	:= VisionVerticalVal.AtTop;
	HandlingHMI.VisionVer.OnNegLimit	:= VisionVerticalVal.AtBottom;
	HandlingHMI.VisionVer.Moving		:= gModules[VISION_VERTICAL].Status.ModuleInMovement;
	HandlingHMI.VisionVer.Fault			:= gModules[VISION_VERTICAL].Status.Error <> 0;
	
	IF PackML.Status.InitDone THEN
		IF gModules[VISION_VERTICAL].Status.PosDone AND (VisionVerticalPar.Pos = VisionVerticalPar.PosMax) THEN
			VisionVerAtHome		:= TRUE;
		ELSIF gModules[VISION_VERTICAL].Status.PosDone AND (VisionVerticalPar.Pos = HandlingRecipeRun.Vision.VisionVerPos) THEN
			VisionVerAtRecipe	:= TRUE;
			OldRecVisionVerPos	:= HandlingRecipeRun.Vision.VisionVerPos;
		ELSIF gModules[VISION_VERTICAL].Status.ModuleInMovement THEN
			VisionVerAtHome		:= FALSE;
			VisionVerAtRecipe	:= FALSE;
		ELSIF HandlingRecipeRun.Vision.VisionVerPos <> OldRecVisionVerPos THEN
			VisionVerAtRecipe	:= FALSE;
		END_IF
	END_IF
	
	gMM[HANDLING].Status.RemoteInterface.AtHome		:= (HeadLiftAtHome OR NOT gModules[HEADLIFT].Status.InitDone) 
														AND (VisionVerAtHome OR NOT gModules[VISION_VERTICAL].Status.InitDone);
	gMM[HANDLING].Status.RemoteInterface.AtRecipe	:= (HeadLiftAtRecipe OR NOT gModules[HEADLIFT].Status.InitDone)
														AND (VisionVerAtRecipe OR NOT gModules[VISION_VERTICAL].Status.InitDone);

	//////////////////////////////////////////////////////////////////////////////
	//
	// Infeed conveyor
	//
	ConvInVal.Speed;
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Outfeed conveyor
	//
	ConvOutVal.Speed;
	gConvOutSpeedVal := ConvOutVal.Speed;
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// IBB
	//
	//Mask for all heads
	IF gModules[IBB].Status.InitDone THEN
		FOR i := 1 TO IBBPar.NumberOfPlates DO
			IF i >= 1 AND i <= 27 THEN
				HandlingHMI.IBB.Mask[i].Alarm			:= (SHR(IBBVal.Mask.Alarm, i-1) AND 1)<>0;
				HandlingHMI.IBB.Mask[i].Auto			:= (SHR(IBBVal.Mask.Auto, i-1) AND 1)<>0;
				HandlingHMI.IBB.Mask[i].BottleGood		:= (SHR(IBBVal.Mask.BottleGood, i-1) AND 1)<>0;
				IF HandlingHMI.IBB.TestForceState THEN
					HandlingHMI.IBB.Mask[i].ForceOk 	:= (SHR(IBBVal.Mask.ForceOk, i-1) AND 1)<>0 OR HandlingHMI.IBB.Mask[i].ForceOk;
				ELSE
					HandlingHMI.IBB.Mask[i].ForceOk 	:= FALSE;
				END_IF
				HandlingHMI.IBB.Mask[i].HomeOk			:= (SHR(IBBVal.Mask.HomeOk, i-1) AND 1)<>0;
				HandlingHMI.IBB.Mask[i].Idle			:= (SHR(IBBVal.Mask.Idle, i-1) AND 1)<>0;
				HandlingHMI.IBB.Mask[i].InvBadConsec	:= (SHR(IBBVal.Mask.InvBadConsec, i-1) AND 1)<>0;
				HandlingHMI.IBB.Mask[i].LoadDone		:= (SHR(IBBVal.Mask.LoadDone, i-1) AND 1)<>0;
				HandlingHMI.IBB.Mask[i].LoadErr			:= (SHR(IBBVal.Mask.LoadErr, i-1) AND 1)<>0;
				HandlingHMI.IBB.Mask[i].LoadRun			:= (SHR(IBBVal.Mask.LoadRun, i-1) AND 1)<>0;
				HandlingHMI.IBB.Mask[i].MissPower		:= (SHR(IBBVal.Mask.MissPower, i-1) AND 1)<>0;
			END_IF
		END_FOR
		
		//Selected heads
		HandlingHMI.IBB.Sel.Alarm			:= IBBVal.Sel.Alarm;
		HandlingHMI.IBB.Sel.CheckPos		:= IBBVal.Sel.CheckPos;
		HandlingHMI.IBB.Sel.Force			:= IBBVal.Sel.Force;
		HandlingHMI.IBB.Sel.MaxPosAuto		:= IBBVal.Sel.MaxPosAuto;
		HandlingHMI.IBB.Sel.MaxForceAuto	:= IBBVal.Sel.MaxForceAuto;
		HandlingHMI.IBB.Sel.Pos				:= IBBVal.Sel.Pos;
		HandlingHMI.IBB.Sel.TDrivePWR		:= IBBVal.Sel.TDrivePWR;
		HandlingHMI.IBB.Sel.TMot			:= IBBVal.Sel.TMot;
		
		//Number of the selected head (from Robox)
		HandlingHMI.IBB.ActHead				:= DINT_TO_USINT(IBBVal.ActHead);
		
		//Statistical counters
		IF HandlingHMI.PageIbbCounter THEN
			IF IBBStatMotor > IBBPar.NumberOfPlates THEN
				IBBStatMotor := 1;
			END_IF;
			
			IBBStatMotor	:= LIMIT(1, IBBStatMotor, 27);
			IBBPar.SelHead	:= IBBStatMotor;
			
			IF IBBVal.ActHead = IBBPar.SelHead THEN
				HandlingHMI.IBB.Mask[IBBStatMotor].CntBotFault := IBBVal.Sel.CntBotFault;  
				IBBStatMotor := IBBStatMotor + 1;
			END_IF;
		
		ELSE
			IBBPar.SelHead := HandlingHMI.IBB.SelHead;
		END_IF;
		
		//Diagnostic
		HandlingHMI.IBB.AlarmHead		:= IBBVal.AlarmHead;
		HandlingHMI.IBB.AlarmNum		:= IBBVal.AlarmNum;
		HandlingHMI.IBB.NumberDrive		:= IBBVal.NumberDrive;
	END_IF	
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Vacuum pump
	//
	
	//Repeat for every bay
	VacPumpNum := 0;
	
	FOR i := 1 TO MAX_BAY DO
		IF gBayConfig[i].Presence AND gBayConfig[i].VacuumPump THEN
			//Group with vacuum pump present
			VacPumpNum := VacPumpNum + 1;
			
			IF VacPumpNum > 0 AND VacPumpNum <= MAX_ROLL_GROUPS THEN
				IF doVacuumPump[VacPumpNum] <> gRollInterface[GROUP1_1 + i - 1].Status.VacPumpCmd AND NOT VacPumpTokenBusy THEN
					doVacuumPump[VacPumpNum] := gRollInterface[GROUP1_1 + i - 1].Status.VacPumpCmd;
					VacPumpTokenBusy := TRUE;
				END_IF
				
				TON_VacPumpOk[GROUP1_1 + i - 1].IN	:= doVacuumPump[VacPumpNum];
				TON_VacPumpOk[GROUP1_1 + i - 1](PT := T#8S);
		
				gRollInterface[GROUP1_1 + i - 1].Cmd.VacPumpOk				:= TON_VacPumpOk[GROUP1_1 + i - 1].Q;
		
				gRollInterface[GROUP1_1 + i - 1].Cmd.VacPumpTemp			:= aiVacuumPumpTemp[VacPumpNum] / 10;
				gRollInterface[GROUP1_1 + i - 1].Cmd.VacPumpTempOutOfRange	:= aiVacuumPumpTemp[VacPumpNum] = AT_OPEN_LINE OR aiVacuumPumpTemp[VacPumpNum] = AT_UPPER_LIMIT OR 
																				aiVacuumPumpTemp[VacPumpNum] = AT_LOWER_LIMIT OR aiVacuumPumpTemp[VacPumpNum] = AT_DISABLED;
		
				gRollInterface[GROUP1_1 + i - 1].Cmd.VacPumpOv				:= diVacuumPumpOv[VacPumpNum];
				gRollInterface[GROUP1_1 + i - 1].Cmd.VacPumpSwitchFbk		:= NOT diVacuumPumpSwitch[VacPumpNum];
			END_IF
		ELSE
			//Group with vacuum pump not present
			gRollInterface[GROUP1_1 + i - 1].Cmd.VacPumpOk				:= FALSE;
			gRollInterface[GROUP1_1 + i - 1].Cmd.VacPumpTemp			:= 0;
			gRollInterface[GROUP1_1 + i - 1].Cmd.VacPumpTempOutOfRange	:= FALSE;
			gRollInterface[GROUP1_1 + i - 1].Cmd.VacPumpOv				:= TRUE;
			gRollInterface[GROUP1_1 + i - 1].Cmd.VacPumpSwitchFbk		:= FALSE;
		END_IF
	END_FOR
	
	//Delay after token busy
	TON_VacPumpToken.IN := VacPumpTokenBusy;
	TON_VacPumpToken(PT := T#2s);
	
	IF TON_VacPumpToken.Q THEN
		VacPumpTokenBusy	:= FALSE;							//Release token after delay
	END_IF
	
	//Reset commands if no group with vacuum pump present
	IF VacPumpNum < MAX_ROLL_GROUPS THEN
		FOR i := VacPumpNum + 1 TO MAX_ROLL_GROUPS DO
			doVacuumPump[i] := FALSE;
		END_FOR
	END_IF
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Glue fumes extractor fan
	//

	//Repeat for every group
	FumesExtNum := 0;
	
	FOR i := 1 TO MAX_BAY DO
		IF gBayConfig[i].Presence AND gBayConfig[i].FumesExtractor THEN
			//Group with fumes extractor present
			FumesExtNum := FumesExtNum + 1;
			
			IF FumesExtNum > 0 AND FumesExtNum <= MAX_ROLL_GROUPS THEN
				doFumesExtractor[FumesExtNum]							:= gRollInterface[GROUP1_1 + i - 1].Status.FumesExtractorCmd;
				gRollInterface[GROUP1_1 + i - 1].Cmd.FumesExtractorOv	:= diFumesExtractorOv[FumesExtNum];
			END_IF
		ELSE
			//Group with fumes extractor not present
			gRollInterface[GROUP1_1 + i - 1].Cmd.FumesExtractorOv	:= TRUE;
		END_IF
	END_FOR
	
	IF FumesExtNum < MAX_ROLL_GROUPS THEN
		FOR i := FumesExtNum + 1 TO MAX_ROLL_GROUPS DO
			doFumesExtractor[i] := FALSE;
		END_FOR
	END_IF
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Machine external pitch (with bottle)
	//

	//Repeat for every group
	FOR i := 1 TO MAX_BAY DO
		IF HandlingConfig.NumberOfPlates <> 0 THEN
			gPSLInterface[GROUP1_1 + i - 1].Cmd.ExternalPitch	:= TRUNC(100.0 * (HandlingConfig.Pitch + (PI_CONST * HandlingRecipeRun.Plates.BottleDiameter) / HandlingConfig.NumberOfPlates));
		ELSE
			gPSLInterface[GROUP1_1 + i - 1].Cmd.ExternalPitch	:= 0;
		END_IF
		
		gHotMeltInterface[GROUP1_1 + i - 1].Cmd.ExternalPitch	:= gPSLInterface[GROUP1_1 + i - 1].Cmd.ExternalPitch;

	END_FOR
	
	gHotMeltAuxInterface.Cmd.ExternalPitch						:= gHotMeltInterface[GROUP1_1].Cmd.ExternalPitch;
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// UPS
	//

	//Handling
	gMM[HANDLING].Command.RemoteInterface.BatteryMode	:= diUPSBat AND HandlingConfig.Optional.UPS;
	gMM[MC].Command.RemoteInterface.BatteryMode			:= diUPSBat AND HandlingConfig.Optional.UPS;
	
	//Not feeded by UPS
	gMM[GROUP1_1].Command.RemoteInterface.BatteryMode	:= FALSE;
	gMM[GROUP1_2].Command.RemoteInterface.BatteryMode	:= FALSE;
	gMM[GROUP2_1].Command.RemoteInterface.BatteryMode	:= FALSE;
	gMM[GROUP2_2].Command.RemoteInterface.BatteryMode	:= FALSE;
	gMM[GROUP3_1].Command.RemoteInterface.BatteryMode	:= FALSE;
	gMM[GROUP3_2].Command.RemoteInterface.BatteryMode	:= FALSE;
	gMM[GROUP4_1].Command.RemoteInterface.BatteryMode	:= FALSE;
	gMM[GROUP4_2].Command.RemoteInterface.BatteryMode	:= FALSE;
	gMM[GROUP5_1].Command.RemoteInterface.BatteryMode	:= FALSE;
	gMM[GROUP5_2].Command.RemoteInterface.BatteryMode	:= FALSE;
	
	//Shutdown command to HMI
	TON_HmiShutDown.IN		:= gMM[HANDLING].Command.RemoteInterface.BatteryMode;
	TON_HmiShutDown(PT:=T#60s);
	
	SR_HmiShutDown.SET1		:= TON_HmiShutDown.Q;
	SR_HmiShutDown.RESET	:= TON_HmiWakeUp.Q;
	SR_HmiShutDown();

	HmiShutDownReq			:= SR_HmiShutDown.Q1;

	TON_HmiWakeUp.IN		:= gMM[HANDLING].Command.RemoteInterface.BatteryMode OR HmiShutDownReq;
	TON_HmiWakeUp(PT:=T#210s);

	TOF_HmiRestart.IN		:= TON_HmiWakeUp.Q AND NOT gMM[HANDLING].Command.RemoteInterface.BatteryMode;
	TOF_HmiRestart(PT:=T#5s);

	SR_HmiRestart.SET1		:= TOF_HmiRestart.Q;
	SR_HmiRestart.RESET		:= NOT TON_HmiWakeUp.Q;
	SR_HmiRestart();

	doHmiOff				:= SR_HmiRestart.Q1;
	
	HandlingHMI.BatteryMode	:= HmiShutDownReq;

	//////////////////////////////////////////////////////////////////////////////
	//
	// Jack pressure
	//
	doJackPressureOn	:= NOT (PackML.Status.UnitModeCurrent = MODE_AUTO AND gHandlingInterface.Status.DoorHandlingSide);

	//////////////////////////////////////////////////////////////////////////////
	//
	// Enable commands
	//
	IF PackML.Status.UnitModeCurrent = MODE_MANUAL AND PackML.Status.StateCurrent = ABORTED THEN 
		HandlingHMI.Panel.EnableBrakeZero		:= TRUE;
	ELSIF NOT(PackML.Status.UnitModeCurrent = MODE_MANUAL AND (PackML.Status.StateCurrent = CLEARING OR PackML.Status.StateCurrent = ABORTING)) THEN
		HandlingHMI.Panel.EnableBrakeZero		:= FALSE;
	END_IF
		
	HandlingHMI.Panel.EnableManualMovements	:= PackML.Status.UnitModeCurrent = MODE_MANUAL AND PackML.Status.StateCurrent = IDLE;

	//////////////////////////////////////////////////////////////////////////////
	//
	// 
	//
	gNumberOfPlates	:= HandlingConfig.NumberOfPlates;
	
	HandlingConfig.Pitch	:= LIMIT(94.25, HandlingConfig.Pitch, 251.33);			//Limit machine pitch
	gPitch	:= HandlingConfig.Pitch;
	
	gHandlingInterface.Status.BottleDiameter := HandlingRecipeRun.Plates.BottleDiameter;
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Carousel grease
	//
	GreaseCarousel.Enable			:= HandlingConfig.Optional.CarouselGreasing AND PackML.Status.InitDone;
	GreaseCarousel.SetPulses		:= HandlingConfig.Grease.GreaseCycle;
	GreaseCarousel.SetTurns			:= HandlingConfig.Grease.GreaseTurn * 1000;
	GreaseCarousel.ActTurns			:= TRUNC(ModuleStats.Carousel.TotalRot);
	GreaseCarousel.Test				:= HandlingHMI.Grease.Test;
	
	HandlingHMI.Grease.Active		:= GreaseCarousel.GreaseActive;
	HandlingHMI.Grease.PulsesCount	:= GreaseCarousel.PulsesCount;
	HandlingHMI.Grease.TurnsCount	:= GreaseCarousel.TurnsCount;
	HandlingHMI.Grease.Fault		:= GreaseCarousel.Fault;
	HandlingHMI.Grease.Empty		:= GreaseCarousel.Empty;
	
	GreaseCarousel(OldActTurns := GreaseCarouselOldTurns);
	
	HandlingHMI.Grease.EnableTest	:= NOT GreaseCarousel.GreaseActive AND NOT GreaseCarousel.Fault;
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Lighting
	//
	R_Light.CLK	:= HandlingHMI.Startup.Lighting.Cmd;
	R_Light();
	
	IF HandlingConfig.Optional.Lighting AND NOT diLightSwitch THEN
		//Automatic mode
		doLighting	:= doLighting XOR R_Light.Q;
	ELSE
		//Manual mode
		doLighting	:= FALSE;
	END_IF
	
	HandlingHMI.Startup.Lighting.Present	:= HandlingConfig.Optional.Lighting;
	HandlingHMI.Startup.Lighting.Enable		:= NOT diLightSwitch;
	HandlingHMI.Startup.Lighting.State		:= diLightSwitch OR doLighting;
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Chiller
	//
	doChiller	:= HandlingConfig.Optional.Chiller;
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Conveyor bar command
	//	
		
	HandlingHMI.CommandBar.Conveyor.Present	:= gModules[CONVIN].Status.InitDone OR gModules[CONVOUT].Status.InitDone;
	HandlingHMI.CommandBar.Conveyor.Enable	:= PackML.Status.UnitModeCurrent = MODE_AUTO AND PackML.Status.GroupAbort AND NOT PackML.Status.GroupExecute;
	HandlingHMI.CommandBar.Conveyor.State	:= (gModules[CONVIN].Status.AutoActive AND gModules[CONVIN].Control.Start OR NOT gModules[CONVIN].Status.InitDone) AND
												(gModules[CONVOUT].Status.AutoActive AND gModules[CONVOUT].Control.Start OR NOT gModules[CONVOUT].Status.InitDone);

	//Conveyor infeed
	IF gModules[CONVIN].Status.InitDone THEN
		CASE StConvInButton OF
			0:
				IF (HandlingHMI.CommandBar.Conveyor.Cmd OR RF_StartProcessCmd.Q) AND NOT HandlingHMI.CommandBar.Conveyor.State THEN
					StConvInButton := 100;
				ELSIF HandlingHMI.CommandBar.Conveyor.Cmd AND HandlingHMI.CommandBar.Conveyor.State THEN
					StConvInButton := 200;
				END_IF;

			100:
				gModules[CONVIN].Control.PowerOn	:= TRUE;
		
				IF gModules[CONVIN].Status.Powered THEN
					StConvInButton := 110;
				END_IF;
					
			110:
				//Start conveyor
				gModules[CONVIN].Control.AutoReq	:= TRUE;
				gModules[CONVIN].Control.Start		:= TRUE;
				
				IF gModules[CONVIN].Status.AutoActive THEN
					StConvInButton := 400;
				END_IF;
			
			200:
				//Stop conveyor
				gModules[CONVIN].Control.Start		:= FALSE;
				
				IF NOT gModules[CONVIN].Status.ModuleInMovement THEN
					StConvInButton := 400;
				END_IF;
		
			400:
				IF NOT HandlingHMI.CommandBar.Conveyor.Cmd  THEN
					StConvInButton := 0;
				END_IF;
			
			900 :
				//Error
				IF NOT gModules[CONVIN].Status.Fault THEN
					StConvInButton := 0;
				END_IF;
		END_CASE;
		
		IF gModules[CONVIN].Status.Fault THEN
			StConvInButton := 900;
		END_IF;
	END_IF;
	
	//Conveyor outfeed
	IF gModules[CONVOUT].Status.InitDone THEN
		CASE StConvOutButton OF
			0:
				IF HandlingHMI.CommandBar.Conveyor.Cmd AND NOT HandlingHMI.CommandBar.Conveyor.State THEN
					StConvOutButton := 100;
				ELSIF HandlingHMI.CommandBar.Conveyor.Cmd AND HandlingHMI.CommandBar.Conveyor.State THEN
					StConvOutButton := 200;
				END_IF;

			100:
				gModules[CONVOUT].Control.PowerOn	:= TRUE;
		
				IF gModules[CONVOUT].Status.Powered THEN
					StConvOutButton := 110;
				END_IF;
					
			110:
				//Start conveyor
				gModules[CONVOUT].Control.AutoReq	:= TRUE;
				gModules[CONVOUT].Control.Start		:= TRUE;
				
				IF gModules[CONVOUT].Status.AutoActive THEN
					StConvOutButton := 400;
				END_IF;
			
			200:
				//Stop conveyor
				gModules[CONVOUT].Control.Start		:= FALSE;
				
				IF NOT gModules[CONVOUT].Status.ModuleInMovement THEN
					StConvOutButton := 400;
				END_IF;
		
			400:
				IF NOT HandlingHMI.CommandBar.Conveyor.Cmd  THEN
					StConvOutButton := 0;
				END_IF;
			
			900 :
				//Error
				IF NOT gModules[CONVOUT].Status.Fault THEN
					StConvOutButton := 0;
				END_IF;
			
		END_CASE;
		
		IF gModules[CONVOUT].Status.Fault THEN
			StConvOutButton := 900;
		END_IF;
	END_IF;
	
	
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Diagnostic
	//
	HandlingHMI.ModuleDiag.SelMax 	:= 29; //MAX_MODULE
	HandlingHMI.ModuleDiag.Sel		:= LIMIT(0, HandlingHMI.ModuleDiag.Sel, HandlingHMI.ModuleDiag.SelMax);
		
	i := HandlingHMI.ModuleDiag.Sel;

	HandlingHMI.ModuleDiag.Enable	:= gModules[i].Enable;
	HandlingHMI.ModuleDiag.Status	:= gModules[i].Status;

	//////////////////////////////////////////////////////////////////////////////
	//
	// Bypass mode
	//
	IF NOT (BypassReq XOR BypassMode) THEN
		//Lock values if change is in progress
		IF (HandlingConfig.Optional.Star2In OR HandlingConfig.Optional.Star2Out) OR NOT HandlingRecipeRun.BypassInLine THEN
			Bypass2Star	:= FALSE;
			Bypass4Star	:= TRUE;
		ELSE
			Bypass2Star	:= TRUE;
			Bypass4Star	:= FALSE;
		END_IF
	
		BypassReq	:= HandlingRecipeRun.Bypass XOR HandlingRecipeRun.BypassInLine;
		BypassReady	:= BypassMode;
	END_IF
	
	gHandlingInterface.Status.BypassMode 	:= BypassMode;
	gHandlingInterface.Status.BypassWorm	:= BypassMode AND Bypass2Star;
	
	HandlingHMI.Panel.Show.BypassInLine		:= NOT HandlingConfig.Optional.Star2In AND NOT HandlingConfig.Optional.Star2Out;
	
	////////////////////////////////////////////////////////////////////////
	//
	// Plates file manager
	//
	
	//Refresh cam recipes list
	RefreshListCmd := HandlingHMI.Plates.CamListUpdate;
	
	IF EDGEPOS(RefreshListCmd) THEN
		StRefreshList := 10;
	END_IF
	
	CASE StRefreshList OF
		0:
			RefreshListCmd :=FALSE;
			
		10:
			IF NOT PlatesFM.Status.FileManager.CommandError AND NOT PlatesFM.Status.FileManager.CommandBusy THEN
				StRefreshList := 20;
			ELSE
				StRefreshList := 0;
			END_IF
		
		20: 
			PlatesFM.Command.FileManager.RecFileList := TRUE;
			StRefreshList := 30;
		
		30: 
			IF PlatesFM.Status.FileManager.CommandDone OR PlatesFM.Status.FileManager.CommandError THEN
				PlatesFM.Command.FileManager.RecFileList := FALSE;
				StRefreshList := 0;
			END_IF
	END_CASE
	
	//Generate RecName update pulse
	RF_PlatesNewRecName(CLK:=PlatesFM.Status.FileManager.RecNameTrigger);		

	//Concatenate recipe name string
	IF RF_PlatesNewRecName.Q THEN
		PlatesStConcat	:= 10;
	END_IF

	CASE PlatesStConcat OF
		0:
			//Wait for enable
		
		10:
			//Init variables
			PlatesjStr		:= 1;
			PlatespString	:= ADR(PlatesRecipeListTmp);
			
			PlatesStConcat	:= 20;
		
		20:
			//Concatenate recipe number and name
			IF PlatesFM.Status.FileManager.RecPresent[PlatesjStr] THEN
				brsitoa(PlatesjStr, ADR(PlatesBuffer));
				PlatespString	:= brsstrcpy(PlatespString, ADR(PlatesBuffer));
				PlatespString	:= brsstrcpy(PlatespString, ADR(','));
				
				brsitoa(PlatesjStr, ADR(PlatesBuffer));
				PlatespString	:= brsstrcpy(PlatespString, ADR(PlatesBuffer));
				PlatespString	:= brsstrcpy(PlatespString, ADR(' - '));
				PlatespString	:= brsstrcpy(PlatespString, ADR(PlatesFM.Status.FileManager.RecName[PlatesjStr]));
				PlatespString	:= brsstrcpy(PlatespString, ADR(';'));
			END_IF
		
			PlatesjStr	:= PlatesjStr + 1;
			IF PlatesjStr > REC_NUM_MAX THEN
				PlatesRecipeList := PlatesRecipeListTmp;
				
				PlatesStConcat	:= 0;
			ELSE
				PlatesStConcat	:= 20;
			END_IF
	
	END_CASE

	HandlingHMI.Plates.CamList := PlatesRecipeList;
	
	//Cam number
	HandlingHMI.Plates.CamNumberInUse	:= PlatesFM.Status.FileManager.RecInUse;

	//Cam name
	IF HandlingHMI.Plates.CamNumberInUse >= 1 AND HandlingHMI.Plates.CamNumberInUse <= REC_NUM_MAX THEN
		HandlingHMI.Plates.CamNameInUse	:= PlatesFM.Status.FileManager.RecName[HandlingHMI.Plates.CamNumberInUse];
	END_IF

	////////////////////////////////////////////////////////////////////////
	//
	// IBB cleaning
	//
	IF NOT HandlingHMI.Startup.IBBCleaning THEN
		//Stop state machine
		StCleaning	:= 0;
		
		//Disable Commands
		HandlingHMI.IBB.Cleaning.Cmd	:= FALSE;
		HandlingHMI.IBB.Cleaning.Active	:= FALSE;
	END_IF
	
	//Reset IBBCleanBottleTotMem on rising edge of startup
	R_IBBCleaningStartup.CLK	:= HandlingHMI.Startup.IBBCleaning;
	R_IBBCleaningStartup();
	
	IF R_IBBCleaningStartup.Q THEN
		IBBCleanBottleMem	:= gBottleCount;
	END_IF
	
	IF gBottleCount <> 0 THEN
		IBBCleanBottleCount	:= gBottleCount - IBBCleanBottleMem;
	ELSE
		IBBCleanBottleCount	:= 0;									//gBottleCount value not reliable. Don't start cycle
	END_IF
	
	IBBCleaningRotCount	:= LREAL_TO_UDINT(ModuleStats.Carousel.TotalRot) - IBBCleaningRotMem;
	IBBRinsingRotCount	:= LREAL_TO_UDINT(ModuleStats.Carousel.TotalRot) - IBBRinsingRotMem;
	
	CASE StCleaning OF
		0:
			//Wait for condition to start cleaning
			IF ((IBBCleanBottleCount >= HandlingRecipeRun.IBB.Cleaning.Bottle AND HandlingRecipeRun.IBB.Cleaning.Bottle <> 0) 
				OR HandlingHMI.IBB.Cleaning.Active) AND HandlingHMI.Startup.IBBCleaning THEN
				
				IBBCleanBottleMem := gBottleCount; 
				StCleaning	:= 10;
			END_IF
		
		10:
			//Wait for carousel empty
			IF gCarouselEmpty THEN
				IF NOT HandlingHMI.IBB.Cleaning.Active THEN
					HandlingHMI.IBB.Cleaning.Cmd	:= TRUE;
				END_IF
				StCleaning	:= 15;
			END_IF
		
		15:
			//Sample carousel rotation at cleaning beginning
			HandlingHMI.IBB.Cleaning.Cmd	:= FALSE;
			IBBCleaningRotMem	:= LREAL_TO_UDINT(ModuleStats.Carousel.TotalRot);
			StCleaning	:= 20;

			IF NOT HandlingHMI.IBB.Cleaning.Active THEN
				StCleaning	:= 100;									//Abort cleaning
			END_IF
				
		20:
			//Cleaning - wait for end of revolutions
			IF IBBCleaningRotCount > HandlingRecipeRun.IBB.Cleaning.CleanRot THEN
				//Start rinsing
				IBBRinsingRotMem	:= LREAL_TO_UDINT(ModuleStats.Carousel.TotalRot);
				StCleaning	:= 30;
			END_IF
				
			IF NOT HandlingHMI.IBB.Cleaning.Active THEN
				StCleaning	:= 100;									//Abort cleaning
			END_IF
				
		30:
			//Rinsing - wait for end of revolutions
			IF IBBRinsingRotCount > HandlingRecipeRun.IBB.Cleaning.RinseRot THEN
				StCleaning	:= 100;
			END_IF
		
			IF NOT HandlingHMI.IBB.Cleaning.Active THEN
				StCleaning	:= 100;									//Abort cleaning
			END_IF
				
		100:
			//End of cleaning
			HandlingHMI.IBB.Cleaning.Active	:= FALSE;
			StCleaning := 0;
		
	END_CASE

	IBBCleaningActive := StCleaning > 0 AND StCleaning < 100;
	doIBBCleaning := StCleaning = 20 AND NOT gMachineStopped;
	
	HandlingHMI.IBB.Cleaning.Bottle		:= IBBCleanBottleCount;
	HandlingHMI.IBB.Cleaning.CleanRot	:= IBBCleaningRotCount;
	HandlingHMI.IBB.Cleaning.RinseRot	:= IBBRinsingRotCount;

	////////////////////////////////////////////////////////////////////////
	//
	// Vision system for orientation
	//
	doVisionEnable := TRUE;

	//////////////////////////////////////////////////////////////////////////////
	//
	// Bottle dryer on machine
	//
	TP_StartDryer.IN	:= NOT (gCarouselEmpty AND gAfterWormEmpty) AND NOT gMachineStopped;
	TP_StartDryer(PT := T#10s);
	
	doDryerOnMachine := TP_StartDryer.Q;

	//////////////////////////////////////////////////////////////////////////////
	//
	// Blow plate on machine
	//
	TP_StartBlower.IN	:= NOT (gCarouselEmpty AND gAfterWormEmpty) AND NOT gMachineStopped;
	TP_StartBlower(PT := T#10s);

	doBlowerOnMachine := TP_StartBlower.Q;	

	//////////////////////////////////////////////////////////////////////////////
	//
	// Bottle presence between begin worm and begin of shift register
	//
	
	//Init counter value
	IF NOT HandlingConfig.Optional.Star2In THEN
		StepCount.PV := HandlingConfig.Star1In.SectorNum / 2;
	ELSE
		StepCount.PV := HandlingConfig.Star1In.SectorNum / 2 + HandlingConfig.Star2In.SectorNum / 2;
	END_IF
	
	//Count down
	StepCount.CD	:= gStepCam AND gHandlingInterface.Command.CloseInfeed;
		
	//Load value
	IF gStepCam AND NOT gHandlingInterface.Command.CloseInfeed THEN
		StepCount.LOAD	:= TRUE;
	ELSIF StepCount.CV = StepCount.PV THEN
		StepCount.LOAD	:= FALSE;
	END_IF

	StepCount();

	gAfterWormEmpty	:= StepCount.Q;

END_PROGRAM
