(********************************************************************
 * COPYRIGHT -- Sidel
 ********************************************************************
 * Program: DanfossInverter
 * File: ACT_Main.st
 ********************************************************************
 * Main logic of Danfoss inverter
 ********************************************************************) 

ACTION ACT_Main: 
	//////////////////////////////////////////////////////////////////////////////
	//
	// Direct parameters
	//
	Control.Reverse	:= NOT Parameters.Direction;
	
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
			Control.DataValid := TRUE;
			gModules[ModNum].Status.InitDone := TRUE;
			StControl := 300;
		
		//Power off
		300:
			//Power off motor
			Control.Coasting	:= FALSE;
			Control.Start		:= FALSE;

			//Wait for init clear or power on
			IF gModules[ModNum].Control.InitClear THEN
				gModules[ModNum].Status.InitDone := FALSE;				//Clear init done bit
				RestartReq	:= TRUE;									//Reinitialize module
			
			ELSIF gModules[ModNum].Control.PowerOn THEN
				StControl	:= 390;										//Power on the motor
				
			ELSIF gModules[ModNum].Control.FirstHomeReq THEN
				StControl	:= 500;										//First home

			END_IF

			IF gModules[ModNum].Status.Fault THEN
				StControl	:= 9300;									//Error
			END_IF

		//Wait for drive to be ready for poweron
		390:
			IF NOT gModules[ModNum].Control.PowerOn THEN
				StControl := 300;											//Go back to poweroff
			ELSIF Status.ControlReady AND Status.FreqReady THEN
				StControl := 395;											//Go to power on procedure
			ELSIF gModules[ModNum].Status.Fault THEN
				StControl := 9300;											//Error
			END_IF
		
		//Wait for motor to be powered
		395:
			//Power on motor		
			Control.Coasting	:= TRUE;
			Control.Start		:= FALSE;

			IF NOT gModules[ModNum].Control.PowerOn THEN
				StControl := 300;											//Go back to poweroff
			ELSIF Status.Enable THEN
				StControl := 400;											//Go to idle
			ELSIF gModules[ModNum].Status.Fault THEN
				StControl := 9300;											//Error
			END_IF
				
		//Idle
		400:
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
			//First home not existent
			gModules[ModNum].Status.FirstHomeDone := TRUE;
		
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
			//Positioning not existent
			SpeedSetpoint	:= 0;
			Control.Start	:= FALSE;

			IF NOT gModules[ModNum].Control.PosReq THEN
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
				Control.Start	:= gModules[ModNum].Control.Start;
				SpeedSetpoint	:= Parameters.Speed;

			ELSE
				Control.Start	:= FALSE;
				
				//Wait for end of movement
				IF NOT gModules[ModNum].Status.ModuleInMovement THEN
					StControl	:= 400;									//Go to idle
				END_IF
				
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
				Control.Start	:= TRUE;
				SpeedSetpoint	:= MoveSpeed;

			ELSE
				Control.Start	:= FALSE;
				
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
			SpeedSetpoint	:= 0;										//Zero speed
			Control.Start	:= FALSE;									//Stop motor
			
			IF NOT gModules[ModNum].Status.Fault THEN
				IF gModules[ModNum].Status.Powered THEN
					StControl := 400;									//Go to idle
				ELSE
					StControl := 300;									//Go to power off	
				END_IF
			END_IF

	END_CASE;
	
	//Convert from percent to analog value
	doMRV := REAL_TO_INT(Normalizer(SpeedSetpoint, 0, 100, MIN_ANALOG, MAX_ANALOG, TRUE, TRUE));

	//////////////////////////////////////////////////////////////////////////////
	//
	// Error handling
	//

	Control.Reset	:= gModules[ModNum].Control.Reset;					//Reset Alarms
	
	//Timeout during poweron
	TON_TimeoutPower.IN	:= gModules[ModNum].Control.PowerOn AND NOT gModules[ModNum].Status.Powered;
	TON_TimeoutPower(PT:=T#5s);
	
	IF TON_TimeoutPower.Q THEN
		TimeoutPower := TRUE;
	ELSIF gModules[ModNum].Control.Reset THEN
		TimeoutPower := FALSE;
	END_IF
	
	//Check if there is local or remote control
	NoBusControl	:= gModules[ModNum].Status.InitDone AND NOT Status.BusControl;
		
	//////////////////////////////////////////////////////////////////////////////
	//
	// Error code
	//
	gModules[ModNum].Status.Fault := Status.TripNo68 OR Status.Error OR TimeoutPower OR NoBusControl;

	IF NoBusControl THEN
		gModules[ModNum].Status.Error	:= ERR_MODULE_NO_REMOTE_CONTROL;
	ELSIF TimeoutPower THEN
		gModules[ModNum].Status.Error	:= ERR_MODULE_TIMEOUT_POWER;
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
	Values.Speed		:= Normalizer(diMAV, MIN_ANALOG, MAX_ANALOG, 0, 100, FALSE, FALSE);	//Speed setpoint and not feedback
	Values.AtReference	:= Status.SpeedReferece;
	
	IF ExtBreaker THEN
		Values.Breaker	:= NOT diBreaker;											//External circuit breaker
	ELSE
		Values.Breaker	:= Status.T27Status OR NOT ModuleOk;						//Internal circuit breaker
	END_IF
	
	gModules[ModNum].Status.Powered			:= Status.Enable;
	gModules[ModNum].Status.PosDone			:= gModules[ModNum].Status.PosActive;
	gModules[ModNum].Status.ModuleInMovement := ABS(Values.Speed) > StandStillWindow;
	gModules[ModNum].Status.SyncActive		:= gModules[ModNum].Status.AutoActive;

	//////////////////////////////////////////////////////////////////////////////
	//
	// Check if parameters changed
	//

	
END_ACTION