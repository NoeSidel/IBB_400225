(********************************************************************
 * COPYRIGHT -- Sidel
 ********************************************************************
 * Program: LiftAsyncCount
 * File: ACT_Main.st
 ********************************************************************
 * Main logic of lifting with asynchronous motor and counter
 ********************************************************************) 

ACTION ACT_Main: 
	//////////////////////////////////////////////////////////////////////////////
	//
	// Command
	//

	CASE StControl OF
		0:
			StControl := 100;
		
		//Configure module
		100: //Load and apply parameters
			StControl		:= 220;
		
		220:
			gModules[ModNum].Status.InitDone := TRUE;
			StControl		:= 300;
		
		//Power off
		300:
			//Power off motor
			Movement	:= LIFT_POWER_OFF;

			//Wait for init clear or power on
			IF gModules[ModNum].Control.InitClear THEN
				gModules[ModNum].Status.InitDone := FALSE;				//Clear init done bit
				RestartReq	:= TRUE;									//Reinitialize module
			
			ELSIF gModules[ModNum].Control.PowerOn THEN
				StControl	:= 400;										//Go to idle
				
			ELSIF gModules[ModNum].Control.FirstHomeReq THEN
				StControl	:= 500;										//First home

			END_IF

			IF gModules[ModNum].Status.Fault THEN
				StControl	:= 9300;									//Error
			END_IF
		
		//Idle
		400:		
			//Power off motor
			Movement	:= LIFT_POWER_OFF;

			IF gModules[ModNum].Control.HomeClear THEN
				gModules[ModNum].Status.HomeDone := FALSE;
			END_IF

			IF NOT gModules[ModNum].Control.PowerOn THEN
				StControl := 300;
			ELSE
				IF gModules[ModNum].Control.PosReq THEN
					StControl := 1100;
				ELSIF gModules[ModNum].Control.AutoReq THEN
					StControl := 1200;
				ELSIF gModules[ModNum].Control.HomeReq THEN
					StControl := 1300;
				ELSIF gModules[ModNum].Control.JogReq THEN
					StControl := 1400;
				END_IF
			END_IF			

			IF gModules[ModNum].Status.Fault THEN
				StControl := 9400;										//Error
			END_IF

		//First home
		500:
			ActPosPts	:= SetPosPts;
			gModules[ModNum].Status.FirstHomeDone	:= TRUE;
			
			//First home done
			IF NOT gModules[ModNum].Control.FirstHomeReq THEN
				gModules[ModNum].Status.FirstHomeDone := FALSE;
				StControl := 300;										//Go to power off
			END_IF
		
			IF gModules[ModNum].Status.Fault THEN
				StControl := 9500;										//Error during first home
			END_IF
		
		//Positioning
		1100:
			IF gModules[ModNum].Status.PosDone THEN
				//In position
				Movement	:= LIFT_POWER_OFF;
				
			ELSE
				//Check movement direction
				IF SetPosPts > ActPosPts THEN
					Movement	:= LIFT_MOVE_FWD;						//Move forward
				ELSE
					Movement	:= LIFT_MOVE_BACK;						//Move backward
				END_IF
		
			END_IF
			
			IF NOT gModules[ModNum].Control.PosReq THEN
				Movement	:= LIFT_POWER_OFF;
				
				//Wait for end of movement
				IF NOT gModules[ModNum].Status.ModuleInMovement THEN
					StControl	:= 400;									//Go to idle
				END_IF
			END_IF
			
			IF gModules[ModNum].Status.Fault THEN
				StControl := 9610;										//Error during move absolute
			END_IF

		//Automatic cycle
		1200:
			IF gModules[ModNum].Control.AutoReq THEN
				//Automatic cycle not existent
			ELSE
				StControl := 400;										//Go to idle
			END_IF

			IF gModules[ModNum].Status.Fault THEN
				StControl := 9620;										//Error during automatic cycle
			END_IF

		//Home with touch probe
		1300:
			//Home with touch probe not existent
			gModules[ModNum].Status.HomeDone := TRUE;
			IF NOT gModules[ModNum].Control.HomeReq THEN
				StControl := 400;										//Go to idle
			END_IF

			IF gModules[ModNum].Status.Fault THEN
				StControl := 9630;										//Error during home with tp
			END_IF

		//Jog
		1400:
			IF gModules[ModNum].Control.JogReq THEN
				IF Parameters.JogDirection THEN
					Movement	:= LIFT_MOVE_FWD;
				ELSE
					Movement	:= LIFT_MOVE_BACK;
				END_IF
			ELSE
				Movement		:= LIFT_POWER_OFF;						//Power off motor
				
				//Wait for end of movement
				IF NOT gModules[ModNum].Status.ModuleInMovement THEN
					StControl	:= 400;									//Go to idle
				END_IF
			END_IF

			IF gModules[ModNum].Status.Fault THEN
				StControl := 9640;										//Error during jog
			END_IF

		//Error in power off state
		9300,
		//Error in idle state
		9400, 
		//Error during first home
		9500,
		//Error during positioning
		9610,
		//Error during automatic cycle
		9620,
		//Error during home with tp
		9630,
		//Error during jog
		9640:
			//Reset commands
			Movement	:= LIFT_POWER_OFF;								//Power off motor
			
			IF NOT gModules[ModNum].Status.Fault THEN
				IF gModules[ModNum].Status.Powered THEN
					StControl := 400;									//Go to idle
				ELSE
					StControl := 300;									//Go to power off	
				END_IF
			END_IF

	END_CASE
	
	//Check limit switches
	TOF_OnSwitch.IN	:= (Movement = LIFT_MOVE_FWD AND Values.AtTop) OR
						(Movement = LIFT_MOVE_BACK AND Values.AtBottom);
	TOF_OnSwitch(PT := T#3s);
	
	IF TOF_OnSwitch.Q THEN
		//Motor on limit switch. Stop
		Movement	:= LIFT_POWER_OFF;									//Power off motor
		OnSwitch	:= TRUE;
	ELSE
		OnSwitch	:= FALSE;
	END_IF

	//Movment command change detection
	TOF_MovementCmd.IN	:= Movement <> OldMovement AND (doFwd OR doBack);
	TOF_MovementCmd(PT := T#500ms);
	
	IF Movement <> OldMovement THEN
		OldMovement	:= Movement;
	END_IF

	//Send movement command
	IF TOF_MovementCmd.Q THEN
		//Power off
		doFwd	:= FALSE;
		doBack	:= FALSE;
	ELSE
		CASE Movement OF
			LIFT_POWER_OFF:
				doFwd	:= FALSE;
				doBack	:= FALSE;
			
			LIFT_MOVE_FWD:
				doFwd	:= TRUE;
				doBack	:= FALSE;
				
			LIFT_MOVE_BACK:
				doFwd	:= FALSE;
				doBack	:= TRUE;
			
			LIFT_HOLD:
				doFwd	:= FALSE;
				doBack	:= FALSE;
			
		END_CASE
	END_IF
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Error handling
	//

	TOF_Timeout.IN := gModules[ModNum].Status.ModuleInMovement OR (Movement <> LIFT_MOVE_FWD AND Movement <> LIFT_MOVE_BACK);
	TOF_Timeout(PT := T#2s);
	
	IF NOT TOF_Timeout.Q THEN
		Timeout := TRUE;
	ELSIF gModules[ModNum].Control.Reset THEN
		Timeout	:= FALSE;
	END_IF
	
	IF (Movement = LIFT_MOVE_BACK AND MoveActiveFwd) OR (Movement = LIFT_MOVE_FWD AND MoveActiveBack) THEN
		WrongDir := TRUE;
	ELSIF gModules[ModNum].Control.Reset THEN
		WrongDir := FALSE;
	END_IF
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Error code
	//
	
	IF NOT Parameters.DisableTimeout AND Timeout OR WrongDir THEN
		gModules[ModNum].Status.Fault	:= TRUE;
	ELSIF gModules[ModNum].Control.Reset THEN
		gModules[ModNum].Status.Fault	:= FALSE;
	END_IF
	
	IF NOT Parameters.DisableTimeout AND Timeout THEN
		gModules[ModNum].Status.Error	:= ERR_MODULE_TIMEOUT;
	ELSIF WrongDir THEN
		gModules[ModNum].Status.Error	:= ERR_MODULE_WRONG_DIR;
	ELSIF gModules[ModNum].Status.Fault THEN
		gModules[ModNum].Status.Error	:= StControl;
	ELSE
		gModules[ModNum].Status.Error	:= ERR_MODULE_NO_ERROR;
	END_IF
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Status
	//

	gModules[ModNum].Status.Idle		:= StControl = 400;
	
	gModules[ModNum].Status.PosActive	:= StControl = 1100;
	gModules[ModNum].Status.AutoActive	:= StControl = 1200;
	gModules[ModNum].Status.HomeActive	:= StControl = 1300;
	gModules[ModNum].Status.JogActive	:= StControl = 1400;
		
	//////////////////////////////////////////////////////////////////////////////
	//
	// Save output values
	//

	//Sample offset at init
	IF EDGEPOS(gModules[ModNum].Status.InitDone) OR EDGEPOS(gModules[ModNum].Status.FirstHomeDone) OR EDGEPOS(diModuleOk) THEN
		SamplePosPts		:= ActPosPts; 
		SampleCounter		:= dcEncoder;
	END_IF

	//Position management
	IF gModules[ModNum].Status.InitDone AND diModuleOk THEN
		ActPosPts	:= SamplePosPts + (dcEncoder - SampleCounter);
	END_IF
	
	Values.AnalogPos := DINT_TO_REAL(ActPosPts);
	Values.Pos	:= 1.0 * ActPosPts / PulsePerRev * GearOut / GearIn * FeedConstant;
	SetPosPts	:= REAL_TO_UDINT(Parameters.Pos / FeedConstant * GearIn / GearOut * PulsePerRev);
	
	//Stand still detection
	IF dcEncoder <> 0 AND dcEncoder - OldPulseCount > StandStillHyst THEN
		OldPulseCount	:= dcEncoder;
		MoveActiveFwd	:= TRUE;
		MoveActiveBack	:= FALSE;
	ELSIF dcEncoder <> 0 AND dcEncoder - OldPulseCount < -StandStillHyst THEN
		OldPulseCount	:= dcEncoder;
		MoveActiveFwd	:= FALSE;
		MoveActiveBack	:= TRUE;
	ELSE
		MoveActiveFwd	:= FALSE;
		MoveActiveBack	:= FALSE;
	END_IF

	TOF_Movement.IN := MoveActiveFwd OR MoveActiveBack;
	TOF_Movement(PT := T#500ms);
	
	IF Movement = LIFT_MOVE_BACK OR Movement = LIFT_MOVE_FWD THEN
		gModules[ModNum].Status.ModuleInMovement	:= TRUE;
	ELSIF NOT TOF_Movement.Q THEN
		gModules[ModNum].Status.ModuleInMovement	:= FALSE;
	END_IF
		
	gModules[ModNum].Status.Powered		:= gModules[ModNum].Control.PowerOn;
	IF (ABS(SetPosPts - ActPosPts) < DeadBand) AND gModules[ModNum].Status.PosActive THEN
		gModules[ModNum].Status.PosDone	:= TRUE;
	ELSIF NOT gModules[ModNum].Status.PosActive THEN
		gModules[ModNum].Status.PosDone	:= FALSE;
	END_IF
	gModules[ModNum].Status.SyncActive	:= gModules[ModNum].Status.AutoActive;

	Values.AtTop		:= NOT diMaxHeight OR (ExtLimitEnable AND NOT diExtMaxHeight);
	Values.AtBottom		:= NOT diMinHeight OR (ExtLimitEnable AND NOT diExtMinHeight);
	Values.JogLimited	:= OnSwitch;

	//////////////////////////////////////////////////////////////////////////////
	//
	// Check if parameters changed
	//

	
END_ACTION