(********************************************************************
 * COPYRIGHT -- Sidel
 ********************************************************************
 * Program: DunkerMove
 * File: ACT_Main.st
 ********************************************************************
 * Main logic of lifting with Dunkermotoren
 ********************************************************************) 

ACTION ACT_Main: 
	//////////////////////////////////////////////////////////////////////////////
	//
	// Direct parameters
	//

	//////////////////////////////////////////////////////////////////////////////
	//
	// Command
	//

	CASE StControl OF
		0:
			StControl := 100;
		
		//Configure module
		100: //Load and apply parameters
			StControl := 220;
		
		220:
			gModules[ModNum].Status.InitDone := TRUE;
			StControl := 300;
		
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

			//Reset counter if different than zero
			doResetPulse := dcPulseCount <> 0;
			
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

			IF StControl <> 400 THEN
				doResetPulse	:= FALSE;								//Clean reset pulse on exit
			END_IF
		
		//First home
		500:
			ActPosPts	:= SetPosPts;
			gModules[ModNum].Status.FirstHomeDone	:= TRUE;
			
			//First home done
			IF NOT gModules[ModNum].Control.FirstHomeReq THEN
				gModules[ModNum].Status.FirstHomeDone := FALSE;
				doResetPulse	:=	FALSE;
				StControl := 300;										//Go to power off
			END_IF
		
			IF gModules[ModNum].Status.Fault THEN
				StControl := 9500;										//Error during first home
			END_IF
		
		//Positioning
		1100:
			IF gModules[ModNum].Status.PosDone THEN
				//In position
				RefSetpoint 	:= 0;
				Movement		:= LIFT_POWER_OFF;
				
			ELSE
				//Check movement direction
				IF SetPosPts > ActPosPts THEN
					Movement	:= LIFT_MOVE_FWD;						//Move forward
				ELSE
					Movement	:= LIFT_MOVE_BACK;						//Move backward
				END_IF
				RefSetpoint	:= MoveRef;
			END_IF
			
			IF NOT gModules[ModNum].Control.PosReq THEN
				RefSetpoint 	:= 0;
				Movement		:= LIFT_POWER_OFF;
				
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
				StControl := 400;											//Go to idle
			END_IF

			IF gModules[ModNum].Status.Fault THEN
				StControl := 9630;											//Error during home with tp
			END_IF
		
		//Jog
		1400:
			IF gModules[ModNum].Control.JogReq THEN
				IF Parameters.JogDirection THEN
					Movement	:= LIFT_MOVE_FWD;
				ELSE
					Movement	:= LIFT_MOVE_BACK;
				END_IF
				RefSetpoint		:= MoveRef;
			ELSE
				RefSetpoint 	:= 0;									//Zero reference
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
			RefSetpoint	:= 0;											//Zero reference
			Movement		:= LIFT_POWER_OFF;							//Power off motor
			
			IF NOT gModules[ModNum].Status.Fault THEN
				IF gModules[ModNum].Status.Powered THEN
					StControl := 400;									//Go to idle
				ELSE
					StControl := 300;									//Go to power off	
				END_IF
			END_IF

	END_CASE;
	
	//Check limit switches
	IF (Movement = LIFT_MOVE_FWD AND AtTopBypass) OR
		(Movement = LIFT_MOVE_BACK AND AtBottomBypass) THEN
				
		//Motor on limit switch. Stop
		Movement	:= LIFT_POWER_OFF;									//Power off motor
		OnSwitch	:= TRUE;
	ELSE
		OnSwitch	:= FALSE;
	END_IF
	
	//Convert from units to analog value
	//Reference setpoint
	aoSpeed := REAL_TO_INT(Normalizer(RefSetpoint, 0, 100, MIN_ANALOG, MAX_ANALOG, TRUE, TRUE));
	
	//Send movement command
	CASE Movement OF
		LIFT_POWER_OFF:
			doIN0 := FALSE;
			doIN1 := FALSE;
		
		LIFT_MOVE_FWD:
			IF AxisDirection THEN
				doIN0 := FALSE;
				doIN1 := TRUE;
			ELSE
				doIN0 := TRUE;
				doIN1 := FALSE;
			END_IF				
			
		LIFT_MOVE_BACK:
			IF AxisDirection THEN
				doIN0 := TRUE;
				doIN1 := FALSE;
			ELSE
				doIN0 := FALSE;
				doIN1 := TRUE;				
			END_IF
		
		LIFT_HOLD:
			doIN0 := TRUE;
			doIN1 := TRUE;
		
	END_CASE
	
	IF RefTorqueSpeed THEN
		//Select speed setpoint
		doIN2	:= FALSE;
		doIN3	:= FALSE;
	ELSE
		//Select torque setpoint
		doIN2	:= FALSE;
		doIN3	:= TRUE;
	END_IF
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Error handling
	//

	//Stall detection
	TOF_Stall.IN := gModules[ModNum].Status.ModuleInMovement OR (Movement <> LIFT_MOVE_FWD AND Movement <> LIFT_MOVE_BACK);
	TOF_Stall(PT := T#1s);
	IF NOT TOF_Stall.Q THEN
		Timeout := TRUE;
	ELSIF gModules[ModNum].Control.Reset THEN
		Timeout	:= FALSE;
	END_IF
	
	//Error input
	TON_MotorFault.IN := NOT diNoFault AND gModules[ModNum].Status.Powered;
	TON_MotorFault(PT := T#500MS);
	IF TON_MotorFault.Q THEN
		MotorFault	:= TRUE;
	ELSIF gModules[ModNum].Control.Reset THEN
		MotorFault	:= FALSE;
	END_IF
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Error code
	//
	gModules[ModNum].Status.Fault := Timeout OR MotorFault;

	IF Timeout THEN
		gModules[ModNum].Status.Error	:= ERR_MODULE_TIMEOUT;
	ELSIF MotorFault THEN
		gModules[ModNum].Status.Error	:= ERR_MODULE_GENERIC_FAULT;	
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

	//Update actual position
	IF EDGEPOS(Movement = LIFT_MOVE_FWD) THEN
		SamplePosPts	:= ActPosPts; 
		SampleCounter	:= dcPulseCount;
		OldPulseOverflow	:= dcPulseCount;
		
	ELSIF Movement = LIFT_MOVE_FWD THEN
		MoveDir			:= 1;											//Positive
	
	ELSIF EDGEPOS(Movement = LIFT_MOVE_BACK) THEN
		SamplePosPts	:= ActPosPts; 
		SampleCounter	:= dcPulseCount;
		OldPulseOverflow	:= dcPulseCount;
		
	ELSIF Movement = LIFT_MOVE_BACK THEN
		MoveDir			:= 0;											//Negative
		
	END_IF
	
	IF gModules[ModNum].Status.ModuleInMovement THEN
		IF dcPulseCount < OldPulseOverflow THEN
			SampleCounter	:= SampleCounter - 65536;
		END_IF
		
		OldPulseOverflow	:= dcPulseCount;
		
		IF MoveDir THEN
			ActPosPts	:= SamplePosPts + (dcPulseCount - SampleCounter);
		ELSE
			ActPosPts	:= SamplePosPts - (dcPulseCount - SampleCounter);
		END_IF
	END_IF
	
	Values.AnalogPos := ActPosPts;
	Values.Pos	:= 1.0 * ActPosPts / PulsePerRev * GearOut / GearIn * FeedConstant;
	SetPosPts	:= REAL_TO_UDINT(Parameters.Pos / FeedConstant * GearIn / GearOut * PulsePerRev);
	
	//Stand still detection
	IF dcPulseCount <> OldPulseCount AND dcPulseCount <> 0 THEN 
		OldPulseCount := dcPulseCount;
		MoveActive := TRUE;
	ELSE
		MoveActive := FALSE;		
	END_IF
	
	TOF_Movement.IN := MoveActive AND (Movement = LIFT_MOVE_BACK OR Movement = LIFT_MOVE_FWD);
	TOF_Movement(PT := T#500ms);
	gModules[ModNum].Status.ModuleInMovement := TOF_Movement.Q;
	
	gModules[ModNum].Status.Powered		:= gModules[ModNum].Control.PowerOn;
	
	IF (ABS(SetPosPts - ActPosPts) < DeadBand) AND gModules[ModNum].Status.PosActive THEN
		gModules[ModNum].Status.PosDone	:= TRUE;
	ELSIF NOT gModules[ModNum].Status.PosActive THEN
		gModules[ModNum].Status.PosDone	:= FALSE;
	END_IF
	
	gModules[ModNum].Status.SyncActive	:= gModules[ModNum].Status.AutoActive;
	
	AtTopBypass			:= NOT Parameters.DisableTimeout AND (Values.Pos >= Parameters.PosMax) OR (ExtLimitEnable AND NOT diExtMaxHeight);
	AtBottomBypass		:= NOT Parameters.DisableTimeout AND (Values.Pos <= Parameters.PosMin) OR (ExtLimitEnable AND NOT diExtMinHeight);

	Values.AtTop		:= (Values.Pos >= Parameters.PosMax) OR (ExtLimitEnable AND NOT diExtMaxHeight);
	Values.AtBottom		:= (Values.Pos <= Parameters.PosMin) OR (ExtLimitEnable AND NOT diExtMinHeight);
	Values.JogLimited	:= OnSwitch;
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Check if parameters changed
	//

	
END_ACTION