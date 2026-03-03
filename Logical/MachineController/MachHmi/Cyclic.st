(********************************************************************
 * COPYRIGHT -- Sidel
 ********************************************************************
 * Program: Hmi
 * File: HmiCyclic.st
 ********************************************************************
 * Implementation of program Hmi
 ********************************************************************)

PROGRAM _CYCLIC
	//Call variables only for reference
	MCRecipeEdit;
	MCRecipeRun;
	MCConfig;
	
	//Software version
	MCConfig.MachineId.SWVersion	:= SwVersion;
	
	//Decode actual page id
	PageTest		:= MCHmi.PageTest;
	
	ACT_ConvXchg;
	ACT_Alarm;
	ACT_Stats;
	ACT_TPM;
	
	//Life bit
	MCHmi.Panel.LifeBit := gClock1;
	
	//Machine stopped
	MCHmi.Panel.MachineRunning	:= NOT gMachineStopped;

	//Omac mode and state
	MCHmi.OmacMode	:= gMM[MC].Status.UnitModeCurrent;
	MCHmi.OmacState	:= gMM[MC].Status.StateCurrent;

	//Machine controller
	gMM[MC].Presence 		:= TRUE;
	gMM[MC].Enable			:= FALSE;
	
	//Handling
	gMM[HANDLING].Presence 	:= TRUE;
	gMM[HANDLING].Enable	:= TRUE;
	
	//Bay
	gBayConfig	:= MCConfig.Bay;

	//Machine maximum speed
	gMachineMaxSpeed	:= MCConfig.MachineMaxSpeed;
	
	//Machine speed limit from user
	MCHmi.Speed.UserSpeedShow := TRUE;
	
	RF_NewRecRun.CLK := gMM[MC].Status.FileManager.RecRunTrigger;
	RF_NewRecRun();

	IF NOT MCHmi.Speed.UserSpeedShow OR RF_NewRecRun.Q THEN
		MCHmi.Speed.UserSpeed := MCRecipeRun.Speed.High;
	END_IF

	//Counters
	gBottleCount		:= MCStats.Bottle.Tot;
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Repeat for every group
	//
	FOR i := 1 TO MAX_BAY DO
		//Limit group 2 enable flag 
		MCRecipeEdit.Bay[i].Enable2				:= MCRecipeEdit.Bay[i].Enable2 AND MCRecipeEdit.Bay[i].Type = (GROUP_PSL OR GROUP_MODE_DOUBLE);
		
		//Enable
		gMM[GROUP1_1 +i -1].Enable				:= MCConfig.Bay[i].Presence AND MCRecipeRun.Bay[i].Enable1 AND gMM[GROUP1_1 +i -1].Presence;
		gMM[GROUP1_2 +i -1].Enable				:= MCConfig.Bay[i].Presence AND MCRecipeRun.Bay[i].Enable2 AND gMM[GROUP1_2 +i -1].Presence;

		//Ready to run
		IF NOT gMM[GROUP1_1 +i -1].Enable THEN
			MCHmi.Bay[i].ReadyToRun1			:= 0;	//Grey
		ELSIF gMM[GROUP1_1 +i -1].Status.UnitModeCurrent = MODE_AUTO AND
			(gMM[GROUP1_1 +i -1].Status.GroupStop OR gMM[GROUP1_1 +i -1].Status.StateCurrent = STOPPED) AND
				NOT gMM[GROUP1_1 +i -1].Admin.TotalAlarm.Stop THEN
			MCHmi.Bay[i].ReadyToRun1			:= 2;	//Green
		ELSE
			MCHmi.Bay[i].ReadyToRun1			:= 1;	//Red
		END_IF
		
		//No material
		IF gMM[GROUP1_1 +i -1].Enable AND gMM[GROUP1_1 +i -1].Admin.TotalAlarm.NoMaterial THEN
			MCHmi.Bay[i].NoMaterial1			:= 1;	//Steady on
		ELSE
			MCHmi.Bay[i].NoMaterial1			:= 0;	//Off
		END_IF
		
		//Configuration
		gBayInterface[i].Config.Flexible		:= MCConfig.Bay[i].Flexible;
		gBayInterface[i].Config.VacuumPump		:= MCConfig.Bay[i].VacuumPump;
		gBayInterface[i].Config.FumesExtractor	:= MCConfig.Bay[i].FumesExtractor;
		gBayInterface[i].Config.OnTheFly		:= FALSE;
		gBayInterface[i].Config.ShiftOffset		:= MCConfig.Bay[i].ShiftOffset;

		gBayInterface[i].Cmd.GroupType			:= MCRecipeRun.Bay[i].Type;
		
		//Group type
		R_GroupTypeSel[i].CLK := MCHmi.GroupTypeSel[i];
		R_GroupTypeSel[i]();
		
		IF MCRecipeEdit.Bay[i].Type = (GROUP_ROLL OR GROUP_MODE_SINGLE) THEN
			IF R_GroupTypeSel[i].Q THEN
				MCRecipeEdit.Bay[i].Type	:= GROUP_ROLL OR GROUP_MODE_DUAL;
			END_IF
			
		ELSIF MCRecipeEdit.Bay[i].Type = (GROUP_ROLL OR GROUP_MODE_DUAL) THEN
			IF R_GroupTypeSel[i].Q THEN
				MCRecipeEdit.Bay[i].Type	:= GROUP_ROLL OR GROUP_MODE_TRIPLE;
			END_IF
			
		ELSIF MCRecipeEdit.Bay[i].Type = (GROUP_ROLL OR GROUP_MODE_TRIPLE) THEN
			IF R_GroupTypeSel[i].Q THEN
//				MCRecipeEdit.Bay[i].Type	:= GROUP_ROLL OR GROUP_MODE_MASTER;		//Temporary don't show roll master slave on hmi
				MCRecipeEdit.Bay[i].Type	:= GROUP_PSL OR GROUP_MODE_SINGLE;
			END_IF
			
		ELSIF MCRecipeEdit.Bay[i].Type = (GROUP_ROLL OR GROUP_MODE_MASTER) THEN
			IF R_GroupTypeSel[i].Q THEN
				MCRecipeEdit.Bay[i].Type	:= GROUP_PSL OR GROUP_MODE_SINGLE;
			END_IF
			
		ELSIF MCRecipeEdit.Bay[i].Type = (GROUP_PSL OR GROUP_MODE_SINGLE) THEN
			IF R_GroupTypeSel[i].Q THEN
				MCRecipeEdit.Bay[i].Type	:= GROUP_PSL OR GROUP_MODE_DOUBLE;
			END_IF
			
		ELSIF MCRecipeEdit.Bay[i].Type = (GROUP_PSL OR GROUP_MODE_DOUBLE) THEN
			IF R_GroupTypeSel[i].Q THEN
				MCRecipeEdit.Bay[i].Type	:= GROUP_PSL OR GROUP_MODE_MASTER;
			END_IF
		
		ELSIF MCRecipeEdit.Bay[i].Type = (GROUP_PSL OR GROUP_MODE_MASTER) THEN
			IF R_GroupTypeSel[i].Q THEN
				MCRecipeEdit.Bay[i].Type	:= GROUP_COLDGLUE;
			END_IF
			
		ELSIF MCRecipeEdit.Bay[i].Type = GROUP_COLDGLUE THEN
			IF R_GroupTypeSel[i].Q THEN
				MCRecipeEdit.Bay[i].Type	:= GROUP_HOTMELT;
			END_IF
			
		ELSIF MCRecipeEdit.Bay[i].Type = GROUP_HOTMELT THEN
			IF R_GroupTypeSel[i].Q THEN
				MCRecipeEdit.Bay[i].Type	:= 0;
			END_IF
			
		ELSIF MCRecipeEdit.Bay[i].Type = 0 THEN
			IF R_GroupTypeSel[i].Q THEN
				MCRecipeEdit.Bay[i].Type	:= GROUP_ROLL OR GROUP_MODE_SINGLE;
			END_IF
			
		ELSIF gMM[MC].Status.FileManager.InitDone THEN
			MCRecipeEdit.Bay[i].Type		:= 0;
		END_IF

	END_FOR
	
	//Hot Melt reinforcement
	gMM[HOTMELT_AUX].Enable := MCConfig.Optional.HotMeltAux AND MCRecipeRun.HotMeltAux.Enable AND gMM[HOTMELT_AUX].Presence;
	
	//Ready to run
	IF NOT gMM[HOTMELT_AUX].Enable THEN
		MCHmi.HotMeltAux.ReadyToRun			:= 0;	//Grey
	ELSIF gMM[HOTMELT_AUX].Status.UnitModeCurrent = MODE_AUTO AND
		(gMM[HOTMELT_AUX].Status.GroupStop OR gMM[HOTMELT_AUX].Status.StateCurrent = STOPPED) AND
			NOT gMM[HOTMELT_AUX].Admin.TotalAlarm.Stop THEN
		MCHmi.HotMeltAux.ReadyToRun			:= 2;	//Green
	ELSE
		MCHmi.HotMeltAux.ReadyToRun			:= 1;	//Red
	END_IF
	
	//No material
	IF gMM[HOTMELT_AUX].Enable AND gMM[HOTMELT_AUX].Admin.TotalAlarm.NoMaterial THEN
		MCHmi.HotMeltAux.NoMaterial			:= 1;	//Steady on
	ELSE
		MCHmi.HotMeltAux.NoMaterial			:= 0;	//Off
	END_IF
	
	gBayHotMeltAuxInterface.Config.Flexible			:= FALSE;
	gBayHotMeltAuxInterface.Config.VacuumPump		:= FALSE;
	gBayHotMeltAuxInterface.Config.FumesExtractor	:= FALSE;
	gBayHotMeltAuxInterface.Config.OnTheFly			:= FALSE;
	gBayHotMeltAuxInterface.Config.ShiftOffset		:= MCConfig.HotMeltAux.ShiftOffset;
	gBayHotMeltAuxInterface.Cmd.GroupType			:= GROUP_HOTMELT;
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Group working mode
	//
	
	//Repet for every group
	TmpGroupModeOther	:= 0;				//Undefined
	TmpGroupModeRoll	:= 0;				//Undefined
	
	FOR i := 1 TO MAX_BAY DO
		TmpGroupModeArray[i]	:= 0;		//Undefined
		TmpGroupNthArray[i]		:= 0;		//Undefined

		//First group on bay
		IF MCConfig.Bay[i].Presence AND MCRecipeRun.Bay[i].Enable1 THEN
			IF MCRecipeRun.Bay[i].Type = (GROUP_ROLL OR GROUP_MODE_SINGLE) THEN
				IF gMM[GROUP1_1 + i - 1].Status.RemoteInterface.MacroType = MACRO_TYPE_ROLL THEN
					TmpGroupNthArray[i]			:= 1;	//Single aggregate
					IF TmpGroupModeRoll = 0 THEN
						TmpGroupModeRoll		:= 11;	//Single aggregate
						TmpGroupModeArray[i]	:= 1;	//First group
					ELSIF TmpGroupModeRoll = 11 OR TmpGroupModeRoll = 19 THEN
						TmpGroupModeRoll		:= 19;	//Too many groups in single aggregate
					ELSE
						TmpGroupModeRoll		:= -1;	//Error
					END_IF
				ELSE
					TmpGroupModeRoll			:= -11;	//Error - group configured but non present
				END_IF
				
			ELSIF MCRecipeRun.Bay[i].Type = (GROUP_ROLL OR GROUP_MODE_DUAL) THEN
				IF gMM[GROUP1_1 + i - 1].Status.RemoteInterface.MacroType = MACRO_TYPE_ROLL THEN
					TmpGroupNthArray[i]			:= 2;	//Dual aggregate
					IF TmpGroupModeRoll = 0 THEN
						TmpGroupModeRoll		:= 21;	//First group of dual aggregate
						TmpGroupModeArray[i]	:= 1;	//First group
					ELSIF TmpGroupModeRoll = 21 THEN
						TmpGroupModeRoll		:= 22;	//Second group of dual aggregate
						TmpGroupModeArray[i]	:= 2;	//Second group
					ELSIF TmpGroupModeRoll = 22 OR TmpGroupModeRoll = 29 THEN
						TmpGroupModeRoll		:= 29;	//Too many groups in dual aggregate
					ELSE
						TmpGroupModeRoll		:= -2;	//Error
					END_IF
				ELSE
					TmpGroupModeRoll			:= -12;	//Error - group configured but non present
				END_IF
				
			ELSIF MCRecipeRun.Bay[i].Type = (GROUP_ROLL OR GROUP_MODE_TRIPLE) THEN
				IF gMM[GROUP1_1 + i - 1].Status.RemoteInterface.MacroType = MACRO_TYPE_ROLL THEN
					TmpGroupNthArray[i]			:= 3;	//Triple aggregate
					IF TmpGroupModeRoll = 0 THEN
						TmpGroupModeRoll		:= 31;	//First group of triple aggregate
						TmpGroupModeArray[i]	:= 1;	//First group
					ELSIF TmpGroupModeRoll = 31 THEN
						TmpGroupModeRoll		:= 32;	//Second group of triple aggregate
						TmpGroupModeArray[i]	:= 2;	//Second group
					ELSIF TmpGroupModeRoll = 32 THEN
						TmpGroupModeRoll		:= 33;	//Third group of triple aggregate
						TmpGroupModeArray[i]	:= 3;	//Third group
					ELSIF TmpGroupModeRoll = 33 OR TmpGroupModeRoll = 39 THEN
						TmpGroupModeRoll		:= 39;	//Too many groups in triple aggregate
					ELSE
						TmpGroupModeRoll		:= -3;	//Error
					END_IF
				ELSE
					TmpGroupModeRoll			:= -13;	//Error - group configured but non present
				END_IF	
							
			ELSIF (MCRecipeRun.Bay[i].Type AND GROUP_PSL) = (GROUP_PSL) THEN
				IF gMM[GROUP1_1 + i - 1].Status.RemoteInterface.MacroType = MACRO_TYPE_PSL THEN
					TmpGroupNthArray[i]			:= 1;	//Single aggregate
					TmpGroupModeArray[i]		:= 1;	//First group
					TmpGroupModeOther			:= TmpGroupModeOther + 1;
				ELSE
					TmpGroupModeOther			:= -19;	//Error - group configured but non present
				END_IF
				
			ELSIF MCRecipeRun.Bay[i].Type = (GROUP_COLDGLUE) THEN
				IF gMM[GROUP1_1 + i - 1].Status.RemoteInterface.MacroType = MACRO_TYPE_COLDGLUE THEN
					TmpGroupNthArray[i]			:= 1;	//Single aggregate
					TmpGroupModeArray[i]		:= 1;	//First group
					TmpGroupModeOther			:= TmpGroupModeOther + 1;
				ELSE
					TmpGroupModeOther			:= -19;	//Error - group configured but non present
				END_IF
					
			ELSIF MCRecipeRun.Bay[i].Type = (GROUP_HOTMELT) THEN
				IF gMM[GROUP1_1 + i - 1].Status.RemoteInterface.MacroType = MACRO_TYPE_HOTMELT THEN
					TmpGroupNthArray[i]			:= 1;	//Single aggregate
					TmpGroupModeArray[i]		:= 1;	//First group
					TmpGroupModeOther			:= TmpGroupModeOther + 1;
				ELSE
					TmpGroupModeOther			:= -19;
				END_IF
				
			ELSE
				TmpGroupModeOther				:= -19;	//Error - group configured but non present
			END_IF
		END_IF

		//Second group on bay
		IF MCConfig.Bay[i].Presence AND MCRecipeRun.Bay[i].Enable2 THEN
			IF (MCRecipeRun.Bay[i].Type AND GROUP_PSL) = (GROUP_PSL) THEN
				IF gMM[GROUP1_1 + i - 1].Status.RemoteInterface.MacroType = MACRO_TYPE_PSL THEN	
					TmpGroupNthArray[i]			:= 1;	//Single aggregate
					TmpGroupModeArray[i]		:= 1;	//First group
					TmpGroupModeOther			:= TmpGroupModeOther + 1;
				ELSE
					TmpGroupModeOther			:= -9;
				END_IF
			ELSE
				TmpGroupModeOther				:= -19;	//Error - group configured but non present
			END_IF
		END_IF
	END_FOR
	
	GroupModeOther	:= TmpGroupModeOther;
	GroupModeRoll	:= TmpGroupModeRoll;
	GroupModeArray	:= TmpGroupModeArray;
	GroupNthArray	:= TmpGroupNthArray;
	
	gGroupModeArray	:= GroupModeArray;
	gGroupModeRoll	:= GroupModeRoll;
	
	GroupModeValid	:= ((GroupModeRoll = 11 OR GroupModeRoll = 22 OR GroupModeRoll = 33) AND GroupModeOther >= 0) OR
						(GroupModeRoll = 0 AND GroupModeOther > 0) OR
						gHandlingInterface.Status.IBB;
	
	TmpGroupEnabled	:= 0;
	FOR i := 1 TO MAX_BAY DO
		IF MCConfig.Bay[i].Presence AND MCRecipeRun.Bay[i].Enable1 THEN
			TmpGroupEnabled	:= TmpGroupEnabled + 1;
		END_IF
		IF MCConfig.Bay[i].Presence AND MCRecipeRun.Bay[i].Enable2 THEN
			TmpGroupEnabled	:= TmpGroupEnabled + 1;
		END_IF
	END_FOR
	GroupEnabled	:= TmpGroupEnabled;
	
	//Calculate virtual axis position at "group to carousel" transfer position
	FOR i := 1 TO MAX_BAY DO
		IF GroupNthArray[i] <> 0 THEN
			gBayInterface[i].Config.AngPos	:= ((MCConfig.Bay[i].AngPos * gNumberOfPlates + 360 * (GroupModeArray[i] - 1)) / GroupNthArray[i]) MOD 360;
		ELSE
			gBayInterface[i].Config.AngPos	:= 0;
		END_IF
	END_FOR
	
	//Hot melt reinforcement
	gBayHotMeltAuxInterface.Config.AngPos	:= (MCConfig.HotMeltAux.AngPos * gNumberOfPlates) MOD 360;
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Reset and start push button
	//
	doResetLamp	:= diReset OR gClock1 AND 
								(MCHmi.Alarm.Alarm OR 
								gMM[MC].Status.StateCurrent = ABORTED OR
								(gMM[MC].Status.UnitModeCurrent <> MODE_JOG AND (gMM[MC].Status.StateCurrent = STOPPED OR gMM[MC].Status.StateCurrent = COMPLETE)));

	StartLampBlink	:= gMM[MC].Status.StateCurrent = IDLE;
	IF GroupEnabled > 0 THEN
		FOR i := 0 TO MAX_BAY - 1 DO
			FOR j := 0 TO 1 DO
				IF gMM[GROUP1_1+i+10*j].Enable AND
					(gMM[GROUP1_1+i+10*j].Status.UnitModeCurrent <> MODE_AUTO OR
					gMM[GROUP1_1+i+10*j].Status.StateCurrent <> IDLE AND gMM[GROUP1_1+i+10*j].Status.StateCurrent <> STARTING AND NOT gMM[GROUP1_1+i+10*j].Status.GroupExecute) THEN
						
					StartLampBlink	:= FALSE;
					
				END_IF
			END_FOR
		END_FOR
	END_IF

	IF gMM[MC].Status.UnitModeCurrent = MODE_AUTO AND (gMM[MC].Status.GroupExecute OR gMM[MC].Status.StateCurrent = STARTING) THEN
		StartLampFix	:= TRUE;
	ELSIF gMM[MC].Status.StateCurrent = STOPPING OR gMM[MC].Status.StateCurrent = COMPLETING OR gMM[MC].Status.StateCurrent = ABORTING THEN
		StartLampFix	:= FALSE;
	END_IF
		
	doStartLamp	:= gMM[MC].Status.UnitModeCurrent = MODE_AUTO AND 
					(StartLampFix OR gClock1 AND StartLampBlink);
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Mode change
	//
	TON_JogMode.IN		:= siJogMode AND NOT diManualMode;
	TON_ManualMode.IN	:= NOT siJogMode AND diManualMode;
	TON_AutoMode.IN		:= NOT siJogMode AND NOT diManualMode;
	
	TON_JogMode(PT := T#100ms);
	TON_ManualMode(PT := T#100ms);
	TON_AutoMode(PT := T#100ms);
	
	IF TON_JogMode.Q THEN
		ModeAutoReq		:= FALSE;
		ModeJogReq		:= TRUE;
		ModeManualReq	:= FALSE;
	ELSIF TON_ManualMode.Q THEN
		ModeAutoReq		:= FALSE;
		ModeJogReq		:= FALSE;
		ModeManualReq	:= TRUE;
	ELSIF TON_AutoMode.Q THEN
		ModeAutoReq		:= TRUE;
		ModeJogReq		:= FALSE;
		ModeManualReq	:= FALSE;
	END_IF
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Mode selector
	//
	IF siJogMode THEN
		MCHmi.ModeSelector	:=	UDINT_TO_USINT(MODE_JOG);
	ELSIF diManualMode THEN
		MCHmi.ModeSelector	:=	UDINT_TO_USINT(MODE_MANUAL);
	ELSE
		MCHmi.ModeSelector	:=	UDINT_TO_USINT(MODE_AUTO);
	END_IF
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Test page
	//
	IF PageTest THEN
		IF EDGEPOS(MCHmi.Speed.LowSpeedReq) THEN
			MCHmi.Speed.MediumSpeedReq	:= FALSE;
			MCHmi.Speed.HighSpeedReq	:= FALSE;
		ELSIF EDGEPOS(MCHmi.Speed.MediumSpeedReq) THEN
			MCHmi.Speed.LowSpeedReq		:= FALSE;
			MCHmi.Speed.HighSpeedReq	:= FALSE;
		ELSIF EDGEPOS(MCHmi.Speed.HighSpeedReq) THEN
			MCHmi.Speed.LowSpeedReq		:= FALSE;
			MCHmi.Speed.MediumSpeedReq	:= FALSE;
		END_IF
	END_IF
	
	//Low speed request is default value
	IF NOT (MCHmi.Speed.MediumSpeedReq OR MCHmi.Speed.HighSpeedReq) THEN
		MCHmi.Speed.LowSpeedReq	:= TRUE;
	END_IF
	
	//Initialize speed values
	IF gMM[MC].Status.FileManager.FirstLoad THEN
		IF MCHmi.Speed.LowSpeedVal = 0  THEN
			MCHmi.Speed.LowSpeedVal		:= MCRecipeRun.Speed.Low;
		END_IF
		
		IF MCHmi.Speed.MediumSpeedVal = 0  THEN
			MCHmi.Speed.MediumSpeedVal	:= MCRecipeRun.Speed.Medium;
		END_IF
		
		IF MCHmi.Speed.HighSpeedVal = 0  THEN
			MCHmi.Speed.HighSpeedVal	:= MCRecipeRun.Speed.High;
		END_IF
	END_IF
	
	IF MCHmi.Speed.SetProdSpeedBPH = 0 THEN
		MCHmi.Speed.SetProdSpeedBPH	:= SetProdSpeedBPH;
	END_IF
	
	//Backup set production speed
	SetProdSpeedBPH	:= MCHmi.Speed.SetProdSpeedBPH;
		
	//Limit speed values
	MCHmi.Speed.LowSpeedVal		:= MIN(MCHmi.Speed.LowSpeedVal, MCConfig.MachineMaxSpeed);
	MCHmi.Speed.MediumSpeedVal	:= MIN(MCHmi.Speed.MediumSpeedVal, MCConfig.MachineMaxSpeed);
	MCHmi.Speed.HighSpeedVal	:= MIN(MCHmi.Speed.HighSpeedVal, MCConfig.MachineMaxSpeed);
	MCHmi.Speed.SetJogSpeedBPH	:= MIN(MCHmi.Speed.SetJogSpeedBPH, MCConfig.MachineMaxSpeed);
	
	MCRecipeRun.Speed.Low		:= LIMIT(MIN_SPEED, MCRecipeRun.Speed.Low, MCConfig.MachineMaxSpeed);
	MCRecipeRun.Speed.Medium	:= LIMIT(MIN_SPEED, MCRecipeRun.Speed.Medium, MCConfig.MachineMaxSpeed);
	MCRecipeRun.Speed.High		:= LIMIT(MIN_SPEED, MCRecipeRun.Speed.High, MCConfig.MachineMaxSpeed);
	
	MCRecipeEdit.Speed.Low		:= LIMIT(MIN_SPEED, MCRecipeEdit.Speed.Low, MCConfig.MachineMaxSpeed);
	MCRecipeEdit.Speed.Medium	:= LIMIT(MIN_SPEED, MCRecipeEdit.Speed.Medium, MCConfig.MachineMaxSpeed);
	MCRecipeEdit.Speed.High		:= LIMIT(MIN_SPEED, MCRecipeEdit.Speed.High, MCConfig.MachineMaxSpeed);
	
	//Calculate maximum jog speed based on pitch
	IF gPitch <> 0 THEN
		MCHmi.Speed.MaxJogSpeedBPH	:= MIN(MIN_SPEED, TRUNC(200 * 3600 / gPitch) / 100 * 100);
	ELSE
		MCHmi.Speed.MaxJogSpeedBPH	:= MIN_SPEED;
	END_IF
	
	//Limit jog speed by handling request
	IF gHandlingInterface.Status.MaxJogSpeed <> 0 THEN
		MCHmi.Speed.MaxJogSpeedBPH	:= MIN(MCHmi.Speed.MaxJogSpeedBPH, gHandlingInterface.Status.MaxJogSpeed);
	END_IF

	//Limit maximum jog speed
	MCHmi.Speed.SetJogSpeedBPH	:= MIN(MCHmi.Speed.SetJogSpeedBPH, MCHmi.Speed.MaxJogSpeedBPH);

	//Enable test page
	MCHmi.Panel.EnableTestPage	:= TRUE;
	
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Cumulative alarm bool for HMI
	//
	MCHmi.Alarm.Jog					:= gHandJogPlugged;
	
	MCHmi.Alarm.Alarm				:= gMM[MC].Admin.TotalAlarm.AtLeast;
	MCHmi.Alarm.Door				:= gMM[HANDLING].Status.RemoteInterface.Door;
	MCHmi.Alarm.DoorConfirmed		:= gHandlingInterface.Status.DoorConfirmed;
	MCHmi.Alarm.DoorNotConfirmed	:= gHandlingInterface.Status.DoorNotConfirmed;
	MCHmi.Alarm.DoorFaulty			:= gHandlingInterface.Status.DoorFaulty;
	MCHmi.Alarm.Emergency			:= gMM[HANDLING].Status.RemoteInterface.Emergency;
	MCHmi.Alarm.Force				:= gMM[MC].Status.RemoteInterface.Force;
	FOR i := 1 TO MAX_MACRO DO
		MCHmi.Alarm.Alarm			:= MCHmi.Alarm.Alarm	OR (gMM[i].Admin.TotalAlarm.AtLeast AND gMM[i].Enable);
		MCHmi.Alarm.Force			:= MCHmi.Alarm.Force 	OR (gMM[i].Status.RemoteInterface.Force AND gMM[i].Enable);
	END_FOR

	//////////////////////////////////////////////////////////////////////////////
	//
	// Shift register
	//
	FOR i := 0 TO SHIFT_LEN_MAX DO
		MCHmi.Shift.Shift[i].0 := gShiftBottle[i];
		MCHmi.Shift.Shift[i].1 := gShiftReject[i].REJ_PRESENCE;
	END_FOR
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// File manager
	//
	
	//Generate RecName update pulse
	RF_NewRecName(CLK:=gMM[MC].Status.FileManager.RecNameTrigger);
	
	//Recipe number
	MCHmi.FileManager.NumberInUse	:= gMM[MC].Status.FileManager.RecInUse;
	MCHmi.FileManager.NumberInEdit	:= gMM[MC].Status.FileManager.RecInEdit;

	//Recipe name
	IF RF_NewRecName.Q THEN
		brsmemcpy(ADR(MCHmi.FileManager.NameArray), ADR(gMM[MC].Status.FileManager.RecName), SIZEOF(MCHmi.FileManager.NameArray));
		brsmemcpy(ADR(MCHmi.FileManager.ProductIDArray), ADR(gMM[MC].Status.FileManager.RecProductID), SIZEOF(MCHmi.FileManager.ProductIDArray));
	END_IF
	
	IF MCHmi.FileManager.SelectedNum <> OldSelectedNum THEN
		OldSelectedNum	:= MCHmi.FileManager.SelectedNum;
		MCHmi.FileManager.Source		:= MCHmi.FileManager.SelectedNum;
		MCHmi.FileManager.Destination	:= 0;
	END_IF	
	
	IF MCHmi.FileManager.SelectedNum >= 1 AND MCHmi.FileManager.SelectedNum <= REC_NUM_MAX THEN
		MCHmi.FileManager.SelectedName		:= MCHmi.FileManager.NameArray[MCHmi.FileManager.SelectedNum];
		MCHmi.FileManager.SelectedProductID	:= MCHmi.FileManager.ProductIDArray[MCHmi.FileManager.SelectedNum];
	END_IF
	
	IF MCHmi.FileManager.NumberInEdit >= 1 AND MCHmi.FileManager.NumberInEdit <= REC_NUM_MAX THEN
		MCHmi.FileManager.NameInEdit		:= MCHmi.FileManager.NameArray[MCHmi.FileManager.NumberInEdit];
		MCHmi.FileManager.ProductIDInEdit	:= MCHmi.FileManager.ProductIDArray[MCHmi.FileManager.NumberInEdit];
	END_IF
	
	IF MCHmi.FileManager.NumberInUse >= 1 AND MCHmi.FileManager.NumberInUse <= REC_NUM_MAX THEN
		MCHmi.FileManager.NameInUse			:= MCHmi.FileManager.NameArray[MCHmi.FileManager.NumberInUse];
		MCHmi.FileManager.ProductIDInUse	:= MCHmi.FileManager.ProductIDArray[MCHmi.FileManager.NumberInUse];
	END_IF
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Forced values present
	//
	ForceAlarm := MCHmi.BypassAlarm.A157;
	
	gMM[MC].Status.RemoteInterface.Force := ForceIntReject OR ForceAlarm;

	//////////////////////////////////////////////////////////////////////////////
	//
	// Panel command bar
	//
	MCHmi.CommandBar.Guards.Present	:= TRUE;
	gGuardUnlockReq					:= MCHmi.CommandBar.Guards.Cmd;
	MCHmi.CommandBar.Guards.Enable	:= gHandEnableUnlock;
	MCHmi.CommandBar.Guards.State	:= gHandUnlockState;
	
	///////////////////////////////////////////////////////////////////////////////
	//
	// Batch counter
	//
	MCHmi.Batch.Present	:= TRUE;
	
	IF MCHmi.Batch.Present THEN
		R_BatchCounterCmd.CLK		:= MCHmi.Batch.SetTarget.Cmd;
		R_BatchCounterCmd();
		
		R_BatchReached.CLK			:= MCHmi.Batch.BottlesLeft = 0;
		R_BatchReached();
			
		MCHmi.Batch.SetTarget.Status := BatchCounterEnable;
		MCHmi.Batch.SetTarget.Enable := MCHmi.Batch.Target > 0 OR BatchCounterEnable;
		
		IF R_BatchCounterCmd.Q THEN
			BatchCounterTarget	:= MCHmi.Batch.Target;
			
			IF BatchCounterTarget > 0 THEN
				OldBottleBatchCounter		:= MCStats.Bottle.Tot;
				BatchCounterEnable			:= TRUE;
			ELSE
				BatchCounterEnable			:= FALSE;
			END_IF
		END_IF
		
		IF BatchCounterTarget - MCStats.Bottle.Tot + OldBottleBatchCounter > 0 AND BatchCounterEnable THEN
			MCHmi.Batch.BottlesLeft	:= MAX(0, BatchCounterTarget - MCStats.Bottle.Tot + OldBottleBatchCounter);
		ELSE
			MCHmi.Batch.BottlesLeft	:= 0;
		END_IF
		
		IF R_BatchReached.Q AND BatchCounterEnable THEN
			BatchCounterEnable				:= FALSE;
			MCHmi.Batch.SetTarget.Enable	:= FALSE;
			TOF_AlarmBatch.IN				:= TRUE;
		ELSE
			TOF_AlarmBatch.IN				:= FALSE;
		END_IF
		
		TOF_AlarmBatch(PT := T#1s);
		AlarmBatch	:= TOF_AlarmBatch.Q;
		
	ELSE
		BatchCounterEnable				:= FALSE;
		MCHmi.Batch.SetTarget.Enable	:= FALSE;
		MCHmi.Batch.BottlesLeft			:= 0;
		AlarmBatch						:= FALSE;
	END_IF
	
	///////////////////////////////////////////////////////////////////////////////
	//
	// Start process
	//
	R_StartProcessCmd.CLK := MCHmi.CommandBar.StartProcess.Cmd;
	R_StartProcessCmd();
	
	MCHmi.CommandBar.StartProcess.Present		:= TRUE;
	MCHmi.CommandBar.StartProcess.Enable		:= gMachineStopped;

	IF GroupEnabled > 0 THEN
		MCHmi.CommandBar.StartProcess.State		:= TRUE;
		FOR i := 0 TO MAX_BAY - 1 DO
			FOR j := 0 TO 1 DO
				IF gMM[GROUP1_1+i+10*j].Enable THEN
					MCHmi.CommandBar.StartProcess.State	:= MCHmi.CommandBar.StartProcess.State AND gMM[GROUP1_1+i+10*j].Status.RemoteInterface.ProcessOk;
				END_IF
			END_FOR
		END_FOR
	ELSE
		MCHmi.CommandBar.StartProcess.State		:= FALSE;
	END_IF
	
	IF R_StartProcessCmd.Q THEN
		IF MCHmi.CommandBar.StartProcess.State THEN
			//Stop process
			gMM[HANDLING].Command.RemoteInterface.StopProcess 			:= NOT gMM[HANDLING].Command.RemoteInterface.StopProcess;
			IF gMM[HOTMELT_AUX].Enable THEN
				gMM[HOTMELT_AUX].Command.RemoteInterface.StopProcess	:= NOT gMM[HOTMELT_AUX].Command.RemoteInterface.StopProcess;
			END_IF

			FOR i := 0 TO MAX_BAY - 1 DO
				FOR j := 0 TO 1 DO
					IF gMM[GROUP1_1+i+10*j].Enable THEN
						gMM[GROUP1_1+i+10*j].Command.RemoteInterface.StopProcess := NOT gMM[GROUP1_1+i+10*j].Command.RemoteInterface.StopProcess;
					END_IF
				END_FOR
			END_FOR

		ELSE
			//Start process
			gMM[HANDLING].Command.RemoteInterface.StartProcess 			:= NOT gMM[HANDLING].Command.RemoteInterface.StartProcess;
			IF gMM[HOTMELT_AUX].Enable THEN
				gMM[HOTMELT_AUX].Command.RemoteInterface.StartProcess 	:= NOT gMM[HOTMELT_AUX].Command.RemoteInterface.StartProcess;
			END_IF
			
			FOR i := 0 TO MAX_BAY - 1 DO
				FOR j := 0 TO 1 DO
					IF gMM[GROUP1_1+i+10*j].Enable THEN
						gMM[GROUP1_1+i+10*j].Command.RemoteInterface.StartProcess := NOT gMM[GROUP1_1+i+10*j].Command.RemoteInterface.StartProcess;
					END_IF
				END_FOR
			END_FOR

		END_IF
	END_IF
 		
	//////////////////////////////////////////////////////////////////////////////
	//
	// Change format state machine - common code
	//	
	
	//Edge on leaving manual idle
	F_MCManIdle.CLK			:= gMM[MC].Status.UnitModeCurrent = MODE_MANUAL AND gMM[MC].Status.StateCurrent = IDLE;
	F_MCManIdle();
	
	F_HandlingManIdle.CLK	:= gMM[HANDLING].Status.UnitModeCurrent = MODE_MANUAL AND gMM[HANDLING].Status.StateCurrent = IDLE;
	F_HandlingManIdle();
	
	FOR i := 0 TO MAX_BAY - 1 DO
		FOR j := 0 TO 1 DO
			F_GroupManIdle[GROUP1_1+i+10*j].CLK	:= gMM[GROUP1_1+i+10*j].Status.UnitModeCurrent = MODE_MANUAL AND gMM[GROUP1_1+i+10*j].Status.StateCurrent = IDLE;
			F_GroupManIdle[GROUP1_1+i+10*j]();
		END_FOR
	END_FOR
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Change format state machine - home
	//

	//Reset manual command on exit
	IF F_MCManIdle.Q OR
		F_HandlingManIdle.Q OR
		F_GroupManIdle[GROUP1_1].Q AND NOT gMM[GROUP1_1].Status.RemoteInterface.AtHome OR
		F_GroupManIdle[GROUP2_1].Q AND NOT gMM[GROUP2_1].Status.RemoteInterface.AtHome OR
		F_GroupManIdle[GROUP3_1].Q AND NOT gMM[GROUP3_1].Status.RemoteInterface.AtHome OR
		F_GroupManIdle[GROUP4_1].Q AND NOT gMM[GROUP4_1].Status.RemoteInterface.AtHome OR
		F_GroupManIdle[GROUP5_1].Q AND NOT gMM[GROUP5_1].Status.RemoteInterface.AtHome OR
		F_GroupManIdle[GROUP1_2].Q AND NOT gMM[GROUP1_2].Status.RemoteInterface.AtHome OR
		F_GroupManIdle[GROUP2_2].Q AND NOT gMM[GROUP2_2].Status.RemoteInterface.AtHome OR
		F_GroupManIdle[GROUP3_2].Q AND NOT gMM[GROUP3_2].Status.RemoteInterface.AtHome OR
		F_GroupManIdle[GROUP4_2].Q AND NOT gMM[GROUP4_2].Status.RemoteInterface.AtHome OR
		F_GroupManIdle[GROUP5_2].Q AND NOT gMM[GROUP5_2].Status.RemoteInterface.AtHome OR
		MCHmi.ChangeFormat.Automatic.Status AND MCHmi.ChangeFormat.Home.Status THEN

		StFormatHome	:= 90;
	END_IF
	
	CASE StFormatHome OF
		0:
			//Wait for pushbutton
			IF MCHmi.ChangeFormat.Home.Enable AND MCHmi.ChangeFormat.Home.Cmd THEN
				StFormatHome	:= 10;
			END_IF
		
		10:
			//Request handling to go to home position
			gMM[HANDLING].Command.RemoteInterface.GoToHome	:= TRUE;
			
			//Wait for handling to be in home position
			IF gMM[HANDLING].Status.RemoteInterface.AtHome THEN
				//Reset home command
				gMM[HANDLING].Command.RemoteInterface.GoToHome	:= FALSE;
				
				StFormatHome	:= 20;
			END_IF
		
		20:
			//Request to every group to go to home position
			GroupAtHome	:= TRUE;
			FOR i := 0 TO MAX_BAY - 1 DO
				FOR j := 0 TO 1 DO
					IF gMM[GROUP1_1+i+10*j].Presence THEN
						gMM[GROUP1_1+i+10*j].Command.RemoteInterface.GoToHome	:= TRUE;
						GroupAtHome	:= GroupAtHome AND gMM[GROUP1_1+i+10*j].Status.RemoteInterface.AtHome;
					END_IF
				END_FOR
			END_FOR
		
			//Wait for every group to be in home position
			IF GroupAtHome THEN
				//Reset home command
				FOR i := 0 TO MAX_BAY - 1 DO
					gMM[GROUP1_1+i].Command.RemoteInterface.GoToHome := gMM[GROUP1_2+i].Command.RemoteInterface.GoToHome := FALSE;
				END_FOR
				
				StFormatHome	:= 30;
			END_IF
		
		30:
			IF NOT MCHmi.ChangeFormat.Home.Cmd THEN
				StFormatHome	:= 0;
			END_IF

		90:
			//Reset all commands
			gMM[HANDLING].Command.RemoteInterface.GoToHome	:= FALSE;
			FOR i := 0 TO MAX_BAY - 1 DO
				gMM[GROUP1_1+i].Command.RemoteInterface.GoToHome := gMM[GROUP1_2+i].Command.RemoteInterface.GoToHome := FALSE;
			END_FOR
		
			IF NOT MCHmi.ChangeFormat.Home.Cmd THEN
				StFormatHome	:= 0;
			END_IF

	END_CASE
	

	MCHmi.ChangeFormat.Home.Enable := F_MCManIdle.CLK AND
										F_HandlingManIdle.CLK AND
										(F_GroupManIdle[GROUP1_1].CLK OR gMM[GROUP1_1].Status.RemoteInterface.AtHome OR NOT gMM[GROUP1_1].Presence) AND
										(F_GroupManIdle[GROUP2_1].CLK OR gMM[GROUP2_1].Status.RemoteInterface.AtHome OR NOT gMM[GROUP2_1].Presence) AND
										(F_GroupManIdle[GROUP3_1].CLK OR gMM[GROUP3_1].Status.RemoteInterface.AtHome OR NOT gMM[GROUP3_1].Presence) AND
										(F_GroupManIdle[GROUP4_1].CLK OR gMM[GROUP4_1].Status.RemoteInterface.AtHome OR NOT gMM[GROUP4_1].Presence) AND
										(F_GroupManIdle[GROUP5_1].CLK OR gMM[GROUP5_1].Status.RemoteInterface.AtHome OR NOT gMM[GROUP5_1].Presence) AND
										(F_GroupManIdle[GROUP1_2].CLK OR gMM[GROUP1_2].Status.RemoteInterface.AtHome OR NOT gMM[GROUP1_2].Presence) AND
										(F_GroupManIdle[GROUP2_2].CLK OR gMM[GROUP2_2].Status.RemoteInterface.AtHome OR NOT gMM[GROUP2_2].Presence) AND
										(F_GroupManIdle[GROUP3_2].CLK OR gMM[GROUP3_2].Status.RemoteInterface.AtHome OR NOT gMM[GROUP3_2].Presence) AND
										(F_GroupManIdle[GROUP4_2].CLK OR gMM[GROUP4_2].Status.RemoteInterface.AtHome OR NOT gMM[GROUP4_2].Presence) AND
										(F_GroupManIdle[GROUP5_2].CLK OR gMM[GROUP5_2].Status.RemoteInterface.AtHome OR NOT gMM[GROUP5_2].Presence);
	
	MCHmi.ChangeFormat.Home.Status := StFormatHome > 0 AND StFormatHome < 30;
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Change format state machine - auto
	//

	//Reset manual command on exit
	IF F_MCManIdle.Q OR
		F_HandlingManIdle.Q OR
		F_GroupManIdle[GROUP1_1].Q AND NOT gMM[GROUP1_1].Status.RemoteInterface.AtRecipe AND gMM[GROUP1_1].Enable OR
		F_GroupManIdle[GROUP2_1].Q AND NOT gMM[GROUP2_1].Status.RemoteInterface.AtRecipe AND gMM[GROUP2_1].Enable OR
		F_GroupManIdle[GROUP3_1].Q AND NOT gMM[GROUP3_1].Status.RemoteInterface.AtRecipe AND gMM[GROUP3_1].Enable OR
		F_GroupManIdle[GROUP4_1].Q AND NOT gMM[GROUP4_1].Status.RemoteInterface.AtRecipe AND gMM[GROUP4_1].Enable OR
		F_GroupManIdle[GROUP5_1].Q AND NOT gMM[GROUP5_1].Status.RemoteInterface.AtRecipe AND gMM[GROUP5_1].Enable OR
		F_GroupManIdle[GROUP1_2].Q AND NOT gMM[GROUP1_2].Status.RemoteInterface.AtRecipe AND gMM[GROUP1_2].Enable OR
		F_GroupManIdle[GROUP2_2].Q AND NOT gMM[GROUP2_2].Status.RemoteInterface.AtRecipe AND gMM[GROUP2_2].Enable OR
		F_GroupManIdle[GROUP3_2].Q AND NOT gMM[GROUP3_2].Status.RemoteInterface.AtRecipe AND gMM[GROUP3_2].Enable OR
		F_GroupManIdle[GROUP4_2].Q AND NOT gMM[GROUP4_2].Status.RemoteInterface.AtRecipe AND gMM[GROUP4_2].Enable OR
		F_GroupManIdle[GROUP5_2].Q AND NOT gMM[GROUP5_2].Status.RemoteInterface.AtRecipe AND gMM[GROUP5_2].Enable OR
		MCHmi.ChangeFormat.Automatic.Status AND MCHmi.ChangeFormat.Home.Status THEN
		
		StFormatAuto	:= 90;
	END_IF
	
	CASE StFormatAuto OF
		0:
			//Wait for pushbutton
			IF MCHmi.ChangeFormat.Automatic.Enable AND MCHmi.ChangeFormat.Automatic.Cmd THEN
				StFormatAuto	:= 10;
			END_IF
		
		10:
			//Request to enabled group to go to recipe position
			GroupAtRecipe	:= TRUE;
			FOR i := 0 TO MAX_BAY - 1 DO
				FOR j := 0 TO 1 DO
					IF gMM[GROUP1_1+i+10*j].Enable THEN
						gMM[GROUP1_1+i+10*j].Command.RemoteInterface.GoToRecipe	:= TRUE;
						GroupAtRecipe	:= GroupAtRecipe AND gMM[GROUP1_1+i+10*j].Status.RemoteInterface.AtRecipe;
					END_IF
				END_FOR
			END_FOR
		
			//Wait for every group to be in recipe position
			IF GroupAtRecipe THEN
				//Reset go to recipe command
				FOR i := 0 TO MAX_BAY - 1 DO
					gMM[GROUP1_1+i].Command.RemoteInterface.GoToRecipe := gMM[GROUP1_2+i].Command.RemoteInterface.GoToRecipe := FALSE;
				END_FOR
				
				StFormatAuto	:= 20;
			END_IF
		
		20:
			//Request handling to go to recipe position
			gMM[HANDLING].Command.RemoteInterface.GoToRecipe	:= TRUE;
			
			//Wait for handling to be in recipe position
			IF gMM[HANDLING].Status.RemoteInterface.AtRecipe THEN
				//Reset home command
				gMM[HANDLING].Command.RemoteInterface.GoToRecipe	:= FALSE;
				
				StFormatAuto	:= 30;
			END_IF

		30:
			IF NOT MCHmi.ChangeFormat.Automatic.Cmd THEN
				StFormatAuto	:= 0;
			END_IF

		90:
			//Reset all commands
			gMM[HANDLING].Command.RemoteInterface.GoToRecipe := FALSE;
			
			FOR i := 0 TO MAX_BAY - 1 DO
				gMM[GROUP1_1+i].Command.RemoteInterface.GoToRecipe := gMM[GROUP1_2+i].Command.RemoteInterface.GoToRecipe := FALSE;
			END_FOR
		
			IF NOT MCHmi.ChangeFormat.Automatic.Cmd THEN
				StFormatAuto	:= 0;
			END_IF		
	END_CASE

	MCHmi.ChangeFormat.Automatic.Enable := F_MCManIdle.CLK AND
											F_HandlingManIdle.CLK AND
											(F_GroupManIdle[GROUP1_1].CLK OR gMM[GROUP1_1].Status.RemoteInterface.AtRecipe OR NOT gMM[GROUP1_1].Enable) AND
											(F_GroupManIdle[GROUP2_1].CLK OR gMM[GROUP2_1].Status.RemoteInterface.AtRecipe OR NOT gMM[GROUP2_1].Enable) AND
											(F_GroupManIdle[GROUP3_1].CLK OR gMM[GROUP3_1].Status.RemoteInterface.AtRecipe OR NOT gMM[GROUP3_1].Enable) AND
											(F_GroupManIdle[GROUP4_1].CLK OR gMM[GROUP4_1].Status.RemoteInterface.AtRecipe OR NOT gMM[GROUP4_1].Enable) AND
											(F_GroupManIdle[GROUP5_1].CLK OR gMM[GROUP5_1].Status.RemoteInterface.AtRecipe OR NOT gMM[GROUP5_1].Enable) AND
											(F_GroupManIdle[GROUP1_2].CLK OR gMM[GROUP1_2].Status.RemoteInterface.AtRecipe OR NOT gMM[GROUP1_2].Enable) AND
											(F_GroupManIdle[GROUP2_2].CLK OR gMM[GROUP2_2].Status.RemoteInterface.AtRecipe OR NOT gMM[GROUP2_2].Enable) AND
											(F_GroupManIdle[GROUP3_2].CLK OR gMM[GROUP3_2].Status.RemoteInterface.AtRecipe OR NOT gMM[GROUP3_2].Enable) AND
											(F_GroupManIdle[GROUP4_2].CLK OR gMM[GROUP4_2].Status.RemoteInterface.AtRecipe OR NOT gMM[GROUP4_2].Enable) AND
											(F_GroupManIdle[GROUP5_2].CLK OR gMM[GROUP5_2].Status.RemoteInterface.AtRecipe OR NOT gMM[GROUP5_2].Enable);
			
	MCHmi.ChangeFormat.Automatic.Status	:= StFormatAuto > 0 AND StFormatAuto < 30;
	
	
	/////////////////////////////////////////////////////////////////////////////////////////////
	//
	// Meters
	//
	//Power meter
	MachPowerMeter.TotalActivePower	:= aiTotalActivePower;
	MachPowerMeter.AverageCurrent	:= aiAverageCurrent;
	MachPowerMeter.CurrentPhase1	:= aiCurrentPhase1;
	MachPowerMeter.CurrentPhase2	:= aiCurrentPhase2;
	MachPowerMeter.CurrentPhase3	:= aiCurrentPhase3;
	MachPowerMeter.Voltage12		:= aiVoltage12;
	MachPowerMeter.Voltage23		:= aiVoltage23;
	MachPowerMeter.Voltage31		:= aiVoltage31;
		
	IF MachPowerMeter.TotalActivePower > 0 THEN
		MCHmi.ActPower	:= REAL_TO_UDINT(MachPowerMeter.TotalActivePower);
	ELSE
		MCHmi.ActPower	:= 0;
	END_IF
	
	//Machine flow meter
	//SD8000 - ISO 2533 - 225 m3/h
	MCHmi.ActAirFlow	:= REAL_TO_UDINT(Normalizer(aiAirFlow, ANALOG_LOW_LIMIT, ANALOG_HIGH_LIMIT, 0, 225, TRUE, TRUE));

	//////////////////////////////////////////////////////////////////////////////
	//
	// Set timezone and DST
	//
	IF MCHmi.TimeZoneOffset <> SetTimeOffset.timeoffset OR SetTimeOffset.status = ERR_FUB_BUSY THEN
		SetTimeOffset.enable		:= TRUE;
		SetTimeOffset.option		:= cfgOPTION_VOLATILE;
		SetTimeOffset.timeoffset	:= MCHmi.TimeZoneOffset;
		SetTimeOffset();
	END_IF
	
	/////////////////////////////////////////////////////////////////////////////////////////////
	//
	// Disable labeling
	//
	IF MCHmi.Startup.DisableLabeling THEN
		gShiftBay1[1]	:= FALSE;
		gShiftBay2[1]	:= FALSE;
		gShiftBay3[1]	:= FALSE;
		gShiftBay4[1]	:= FALSE;
		gShiftBay5[1]	:= FALSE;
	END_IF
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Operator presence
	//
	TON_ScreenTouched.IN	:= MCHmi.Panel.ScreenTouched;
	TON_ScreenTouched(PT := T#500ms);
	MCHmi.Panel.ScreenTouched	:= MCHmi.Panel.ScreenTouched AND NOT TON_ScreenTouched.Q;
		
	TOF_ScreenTouched.IN	:= MCHmi.Panel.ScreenTouched;
	TOF_ScreenTouched(PT := T#1s);
	ScreenTouched	:= TOF_ScreenTouched.Q;
	
	TP_OperatorPresence.IN := NOT gAllGuardsOk OR diReset OR diStart OR NOT diStop OR gMM[HANDLING].Status.RemoteInterface.Emergency OR gJogCmd OR MCHmi.ModeSelector <> OldModeSelector;
	TP_OperatorPresence.PT	:= T#10s;
	TP_OperatorPresence();
	
	OldModeSelector	:= MCHmi.ModeSelector;
	
	gMM[MC].Status.RemoteInterface.OperatorPresence	:= ScreenTouched OR TP_OperatorPresence.Q;
	
END_PROGRAM
