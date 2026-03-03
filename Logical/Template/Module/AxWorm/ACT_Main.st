(********************************************************************
 * COPYRIGHT -- Sidel
 ********************************************************************
 * Program: AxWorm
 * File: ACT_Main.st
 ********************************************************************
 * Main logic of generic axes
 ********************************************************************) 

ACTION ACT_Main: 
	//////////////////////////////////////////////////////////////////////////////
	//
	// Direct parameters
	//
	//Apply new parameters
	AxisBasicPar.Stop.Phase		:= Parameters.PhaseStopPos;
	
	Phase						:= Parameters.Phase;
	Offset						:= Parameters.Offset;
	
	AxisBasic.TorqueLimit		:= (TorqueLimit <> 0 OR  Parameters.TorqueLim) AND gModules[ModNum].Status.InitDone;
	
	TorqueLimitVal	:= PeakTorque;
	
	IF Parameters.TorqueLim THEN
		TorqueLimitVal	:= MIN(TorqueLimitVal, NominalTorque * Parameters.TorqueLimVal / 100);
	END_IF
	
	IF TorqueLimit <> 0 THEN
		TorqueLimitVal	:= MIN(TorqueLimitVal, TorqueLimit);
	END_IF
	
	AxisBasicPar.Torque.Limit	:= TorqueLimitVal;

	//////////////////////////////////////////////////////////////////////////////
	//
	// Command
	//

	CASE StControl OF
		0:
			//Wait for axis to be ready
			IF AxisBasic.Info.BootState = mpAXIS_BLP_DONE AND AxisBasic.Active AND AxisConfig.Active AND diOperational AND diNotErrEnc THEN
				StControl := 60;
			END_IF
		
		60:
			//Catch fault at boot
			IF gModules[ModNum].Status.Fault THEN
				StControl 	:= 9060;					//Error at boot
			ELSE
				StControl	:= 70;
			END_IF
		
		70:
			//Autodiscover the type of axis
			pAxis ACCESS AxisBasic.Axis;

			Virtual	:= pAxis.nc_obj_inf.nc_obj_typ = ncV_AXIS;
			StControl := 80;
			
		80:
			IF Virtual THEN
				//Skip if virtual axis
				StControl := 81;
			ELSE
				//Read nominal torque
				ReadParID.Axis			:= AxisBasic.Axis;
				ReadParID.ParID			:= ACP10PAR_MOTOR_TORQ_RATED;
				ReadParID.DataAddress	:= ADR(NominalTorque);
				ReadParID.DataType		:= ncPAR_TYP_REAL;
				ReadParID.Execute		:= TRUE;
				
				IF ReadParID.Done THEN
					StControl		:= 81;
				ELSIF ReadParID.Error THEN
					NominalTorque	:= 0;
					StControl		:= 81;
				END_IF
			END_IF
		
		81:
			//Wait for function to terminate
			ReadParID.Execute := FALSE;
		
			IF NOT ReadParID.Busy AND NOT ReadParID.Done THEN
				StControl	:= 85;
			END_IF
	
		85:
			IF Virtual THEN
				//Skip if virtual axis
				StControl := 86;
			ELSE
				//Read peak torque
				ReadParID.Axis			:= AxisBasic.Axis;
				ReadParID.ParID			:= ACP10PAR_MOTOR_TORQ_MAX;
				ReadParID.DataAddress	:= ADR(PeakTorque);
				ReadParID.DataType		:= ncPAR_TYP_REAL;
				ReadParID.Execute		:= TRUE;
				
				IF ReadParID.Done THEN
					StControl		:= 86;
				ELSIF ReadParID.Error THEN
					PeakTorque		:= 0;
					StControl		:= 86;
				END_IF
			END_IF
		
		86:
			//Wait for function to terminate
			ReadParID.Execute := FALSE;
		
			IF NOT ReadParID.Busy AND NOT ReadParID.Done THEN
				StControl	:= 90;
			END_IF
	
		90:
			//Read actual source of actual position
			ReadParID.Axis			:= AxisBasic.Axis;
			ReadParID.ParID			:= ACP10PAR_PCTRL_S_ACT_PARID;
			ReadParID.DataAddress	:= ADR(OldLagPar);
			ReadParID.DataType		:= ncPAR_TYP_UINT;
			ReadParID.Execute		:= TRUE;
		
			IF ReadParID.Done THEN
				LagMonitoring		:= TRUE;
				StControl			:= 91;
			ELSIF ReadParID.Error THEN
				OldLagPar			:= 0;
				StControl			:= 91;
			END_IF
		
		91:
			//Wait for function to terminate
			ReadParID.Execute := FALSE;
		
			IF NOT ReadParID.Busy AND NOT ReadParID.Done THEN
				StControl	:= 100;
			END_IF
	
		
		//Configure axis
		100: //Load new AxisBasicConfig parameters
			AxisConfig.Load		:= TRUE;

			//Wait for command to end
			IF AxisConfig.CommandDone THEN
				StControl := 110;
			ELSIF gModules[ModNum].Status.Fault THEN
				StControl := 9100;					//Error loading axis configuration
			END_IF

		110:
			AxisConfig.Load := FALSE;
			StControl := 120;

		120: //Configure MpAxisBasicConfigType
			//Axis
			AxisConfigPar.Axis.BaseType 				:= BaseType;
			AxisConfigPar.Axis.MeasurementUnit 			:= MeasurementUnit;
			AxisConfigPar.Axis.MeasurementResolution 	:= MeasurementResolution;
			AxisConfigPar.Axis.PeriodSettings.Period	:= Period;
			
			AxisConfigPar.Axis.MovementLimits.VelocityPositive	:= LimitSpeed;
			AxisConfigPar.Axis.MovementLimits.VelocityNegative	:= LimitSpeed;
			AxisConfigPar.Axis.MovementLimits.Acceleration		:= LimitAccDec;
			AxisConfigPar.Axis.MovementLimits.Deceleration		:= LimitAccDec;

			IF Parameters.Pitch > 0 AND PosErrorLimit > 0 THEN
				AxisConfigPar.Axis.MovementLimits.PositionErrorStopLimit := PosErrorLimit * AxisPeriod / Parameters.Pitch;
			END_IF
	
			//Drive
			AxisConfigPar.Drive.Gearbox.Input			:= GearIn;
			AxisConfigPar.Drive.Gearbox.Output			:= GearOut;
			IF Parameters.AxisDirection THEN
				AxisConfigPar.Drive.Gearbox.Direction	:= mpAXIS_DIR_CLOCKWISE;
			ELSE
				AxisConfigPar.Drive.Gearbox.Direction	:= mpAXIS_DIR_COUNTERCLOCKWISE;
			END_IF
			AxisConfigPar.Drive.Transformation.ReferenceDistance := ReferenceDistance;

			//Calculate window size for stand still detection
			StandStillWindow	:= LREAL_TO_REAL(Period) / 150;
			
			//Save new parameters
			AxisConfig.Save := TRUE;
			
			//Wait for command to end
			IF AxisConfig.CommandDone THEN
				StControl := 149;
			ELSIF gModules[ModNum].Status.Fault THEN
				StControl := 9120;					//Error saving axis configuration
			END_IF

		149:
			AxisConfig.Save	:= FALSE;
			StControl		:= 150;
		
		//Wait for parameter transfer
		150:
			TON_TransferPar.IN	:= TRUE;
			StControl	:= 155;
			
		155:
			IF AxisBasic.CommandBusy OR NOT AxisBasic.Info.AxisInitialized OR TON_TransferPar.Q THEN
				StControl	:= 160;
			END_IF
		
		160:
			IF NOT AxisBasic.CommandBusy THEN
				TON_TransferPar.IN	:= FALSE;
				StControl			:= 200;
			END_IF

		//Home axis
		200:
			StHome			:= 0;
			StControl		:= 210;

		210:
			IF Endless = 0 OR Virtual THEN
				CASE StHome OF
					0:		
						//Restore position
						AxisBasicPar.Home.Mode := mpAXIS_HOME_MODE_DIRECT;
						AxisBasicPar.Home.Position := 0;
						AxisBasic.Home := TRUE;
			
						//Wait for command to begin
						IF AxisBasic.CommandBusy THEN
							StHome := 10;
						END_IF
					10:
						//Wait for command to end
						IF NOT AxisBasic.CommandBusy THEN
							//Cycle home command
							AxisBasic.Home := FALSE;
						END_IF
					ELSE
					//Big error
				END_CASE;
					
			ELSE		//Real axis
				CASE StHome OF
					0:
						//Set offset
						AxisBasicPar.Home.Mode := mpAXIS_HOME_MODE_RESTORE_POS;
						AxisBasic.Home := TRUE;
				
						//Wait for command to begin
						IF AxisBasic.CommandBusy THEN
							StHome := 10;
						END_IF
					10:
						//Wait for command to end
						IF NOT AxisBasic.CommandBusy THEN
							//Reset command and exit
							AxisBasic.Home := FALSE;
						END_IF
					ELSE
						//Big error
				END_CASE;
			END_IF //Virtual
		
			//Home done
			IF gModules[ModNum].Status.Fault THEN
				StControl := 9200;										//Error during home procedure
			ELSIF NOT AxisBasic.Home THEN
				StControl := 250;
			END_IF
		
		250:
			IF MpLinkMaster <> 0 THEN
				//If the axis is slave of a master, compile cam
				StControl := 251;
			ELSE
				//If the axis is not slave of a master, skip cam compilation
				StControl := 260;
			END_IF
			
		251: //Compile and download cam
			CalcCamCmd	:= TRUE;
			IF CalcCamDone THEN
				CalcCamCmd		:= FALSE;
				AxisCam.Enable	:= TRUE;
				StControl		:= 260;
			END_IF
		
			//Provvisorio
			IF CalcCamFault THEN
				StControl := 9250;
			END_IF
		
		260:
			AxisBasic.Update	:= TRUE;
			
			IF gModules[ModNum].Status.Fault THEN
				StControl 		:= 9260;									//Error during initialization
			ELSIF AxisBasic.Info.AxisInitialized THEN
				gModules[ModNum].Status.InitDone := TRUE;
				StControl		:= 300;
			END_IF
		
		//Power off
		300:
			//Power off the axis
			AxisBasic.Power	:= FALSE;
			
			//Wait for init clear or power on
			IF gModules[ModNum].Control.InitClear THEN
				RestartMode	:= RESTART_COMPLETE;
				StControl	:= 600;											//Restart module
			
			ELSIF Values.NeedRestart THEN
				RestartMode	:= RESTART_POWER_LOSS;
				StControl	:= 600;											//Reinitialize axis
				
			ELSIF gModules[ModNum].Control.PowerOn THEN
				StControl	:= 390;											//Power on the axis
				
			ELSIF gModules[ModNum].Control.FirstHomeReq THEN
				StHome		:= 0;
				StControl	:= 500;											//First home

			END_IF

			//Release brake
			AxisBasic.ReleaseBrake	:= Parameters.BrakeRel;

			IF gModules[ModNum].Status.Fault THEN
				StControl := 9300;											//Error
			END_IF

		//Wait for axis to be powered	
		390:
			AxisBasic.Power 		:= TRUE;

			IF NOT gModules[ModNum].Control.PowerOn THEN
				StControl := 300;											//Go back to poweroff
			ELSIF AxisBasic.PowerOn THEN
				StControl := 400;											//Go to idle
			ELSIF gModules[ModNum].Status.Fault THEN
				StControl := 9300;											//Error
			END_IF
				
		//Idle
		400:		
			//Power on the axis
			IF NOT gModules[ModNum].Control.PowerOn THEN
				StControl := 300;
			ELSIF OldLagPar <> 0 AND NOT LagMonitoring THEN
				//Restore lag error monitoring
				NewLagPar		:= OldLagPar;
			
				//Write source of actual position
				WriteParID.Axis			:= AxisBasic.Axis;
				WriteParID.ParID		:= ACP10PAR_PCTRL_S_ACT_PARID;
				WriteParID.DataAddress	:= ADR(NewLagPar);
				WriteParID.DataType		:= ncPAR_TYP_UINT;
				IF NOT AxisBasic.MoveActive THEN
					WriteParID.Execute		:= TRUE;
				END_IF
				
				IF WriteParID.Done THEN
					WriteParID.Execute	:= FALSE;
					LagMonitoring		:= TRUE;
				ELSIF WriteParID.Error	THEN
					WriteParID.Execute	:= FALSE;
				END_IF
				
			ELSE
				IF gModules[ModNum].Control.PosReq THEN
					StAuto		:= 0;
					StControl	:= 1100;
				ELSIF gModules[ModNum].Control.AutoReq THEN
					StAuto		:= 0;
					StControl	:= 1200;
				ELSIF gModules[ModNum].Control.HomeReq THEN
					StHome		:= 0;
					StControl	:= 1300;
				ELSIF gModules[ModNum].Control.JogReq THEN
					StControl	:= 1400;
				END_IF
			END_IF			

			IF gModules[ModNum].Status.Fault THEN
				StControl := 9400;										//Error
			END_IF
			
			IF StControl <> 400 THEN
				WriteParID.Execute	:= FALSE;							//Disable on exit
			END_IF

		//First home
		500:
			IF Virtual THEN
				CASE StHome OF
					0:	
						//Set position to Pos
						AxisBasicPar.Home.Mode		:= mpAXIS_HOME_MODE_DIRECT;
						AxisBasicPar.Home.Position	:= Parameters.Pos;
						AxisBasic.Home				:= TRUE;
					
						//Wait for command to begin
						IF AxisBasic.CommandBusy THEN
							StHome := 10;
						END_IF
					10:
						//Wait for command to end
						IF NOT AxisBasic.CommandBusy THEN
							//Cycle home command
							AxisBasic.Home 	:= FALSE;
							gModules[ModNum].Status.FirstHomeDone := TRUE;
						END_IF
					ELSE
					//Big error
				END_CASE;
					
			ELSE		//Real axis
				CASE StHome OF
					0:	
						//Set position to Pos
						AxisBasicPar.Home.Mode		:= mpAXIS_HOME_MODE_DIRECT;
						AxisBasicPar.Home.Position	:= Parameters.Pos;
						AxisBasic.Home				:= TRUE;
					
						//Wait for command to begin
						IF AxisBasic.CommandBusy THEN
							StHome := 10;
						END_IF
					10:
						//Wait for command to end
						IF NOT AxisBasic.CommandBusy THEN
							//Cycle home command
							AxisBasic.Home 	:= FALSE;
							gModules[ModNum].Status.FirstHomeDone := TRUE;
						END_IF
					ELSE
						//Big error
				END_CASE;
			
			END_IF //Virtual
		
			//First home done
			IF NOT gModules[ModNum].Control.FirstHomeReq THEN
				gModules[ModNum].Status.FirstHomeDone := FALSE;
				AxisBasic.Home	:= FALSE;								//Reset command
				StControl := 300;										//Go to power off
			END_IF

			IF gModules[ModNum].Status.Fault THEN
				gModules[ModNum].Status.FirstHomeDone := FALSE;
				StControl := 9500;										//Error during first home
			END_IF
		
		//Restart module
		600:
			//Disable automat, if active
			IF AxisCam.Active THEN
				StControl := 605;
			ELSE
				StControl := 610;
			END_IF
		
		605:
			//Stop sequence, if active
			AxisCam.EndSequence	:= AxisCam.Standby;
			
			//Wait for automat to be stopped
			IF NOT AxisCam.Standby THEN
				StControl := 610;
			END_IF
			
		610:
			StControl := 615;
		
		615:
			CASE RestartMode OF
				RESTART_COMPLETE:
					RestartReq 	:= TRUE;
				
				RESTART_POWER_LOSS:
					StControl	:= 0;
					
				ELSE
					//Panic
					
			END_CASE

			gModules[ModNum].Status.InitDone := FALSE;
			RestartMode	:= RESTART_NONE;

		//Positioning
		1100:
			CASE StAuto OF
				0:				
					//Basic movement
					AxisBasicPar.Acceleration 	:= MoveAccDec;
					AxisBasicPar.Deceleration 	:= MoveAccDec;
					AxisBasicPar.Velocity 		:= MoveSpeed;
					AxisBasicPar.Direction 		:= PosDirection;
					AxisBasicPar.Position		:= Parameters.Pos;
					
					AxisBasic.MoveAbsolute		:= TRUE;
					
					StAuto := 10;

				10:
					AxisBasic.MoveAbsolute	:= gModules[ModNum].Control.PosReq AND NOT AxisBasic.InPosition;

					IF NOT gModules[ModNum].Control.PosReq THEN
						StAuto	:= 20;									//Wait for axis to be standstill
					END_IF
				
				20:
					IF NOT gModules[ModNum].Status.ModuleInMovement THEN
						StControl := 400;								//Go to idle
					END_IF
				
			END_CASE
			
			IF gModules[ModNum].Status.Fault THEN
				StControl := 9610;										//Error during move absolute
			END_IF

		//Automatic cycle
		1200:
			// vedere come fare la gestione errori dei vari fb
			IF NOT AxisBasic.IsHomed THEN
				HomeRequired	:= TRUE;								//Home is required before starting automat
				
			ELSIF MpLinkMaster = 0 THEN
				MasterRequired	:= TRUE;								//Master axis not configured
				
			ELSIF gModules[ModNum].Control.AutoReq THEN
				CASE StAuto OF
					0: 
						//Init variables
						PhaseRev	:= 0;
						
						//If the axis is virtual, set limits (used for compensation)
						IF Virtual THEN
							AxisBasicPar.Acceleration 	:= LimitAccDec;
							AxisBasicPar.Deceleration 	:= LimitAccDec;
							AxisBasicPar.Velocity 		:= LimitSpeed;
							AxisBasicPar.Distance		:= 0;
						
							AxisBasic.MoveAdditive		:= TRUE;
					
							StAuto	:= 5;
						ELSE
							StAuto	:= 10;
						END_IF
					
					5:
						//Wait for end of movement
						IF AxisBasic.InPosition THEN
							AxisBasic.MoveAdditive	:= FALSE;
							StAuto	:= 10;
						END_IF
					
					10:
						//Set correct master axis
						AxisCam.MpLinkMaster	:= MpLinkMaster;
						StAuto := 20;
					
					20: //Set automat start state
						IF Parameters.OnTheFly THEN
							IdStartState	:= CAM_STOP;		//On the fly engage
						ELSE
							CASE AutoState OF
								0:				//Initial state
									IdStartState := CAM_STOP;	//Default stop
					
								CAM_STOP:		//Stop
									IdStartState := CAM_STOP;
					
								CAM_ENGAGE:		//Engage
									IdStartState := CAM_RUN;
					
								CAM_RUN:		//Run
									IdStartState := CAM_RUN;
					
								CAM_DISENGAGE:	//Disenage
									IdStartState := CAM_STOP;
					
								ELSE
									IdStartState := CAM_STOP;	//Default stop
							END_CASE;
						END_IF
						
						StAuto := 30;
				
					30: //Set start state
						AxisCamPar.Configuration.StartState := IdStartState;
										
						//Update MpAxisCamSequencer configuration
						AxisCam.Update := TRUE;
							
						IF AxisCam.UpdateDone THEN
							AxisCam.Update := FALSE;
							StAuto := 40;
						END_IF
					
					40:
						//Move axis to correct position on cam
						PhaseStatic		:= Phase;
						OffsetStatic	:= Offset;

						AxisCamPar.Recovery.OffsetShift := OffsetStatic;
						AxisCamPar.Recovery.PhaseShift	:= -PhaseStatic;

						IF NoPhase OR Parameters.OnTheFly THEN
							StAuto := 50;					//Axis doesn't need recovey
						ELSE
							//Add shift if on cam run or disengage
							IF IdStartState = CAM_STOP OR IdStartState = CAM_ENGAGE THEN
								EngageFactor := 1 - CamXRest - CamXAcc + CamYAcc;
								AxisCamPar.Recovery.OffsetShift	:= brmfmod(OffsetStatic + AxisPeriod / MasterGearIn * (1-EngageFactor), AxisPeriod);
								AxisCamPar.Recovery.PhaseShift	:= brmfmod(-PhaseStatic + 0*Parameters.MasterPeriod / MasterGearOut * EngageFactor, Parameters.MasterPeriod);
							END_IF
						
							AxisCam.Recovery	:= TRUE;
							StAuto				:= 45;
						END_IF

					45: //Wait for end of movement
						IF AxisCam.RecoveryDone THEN
							AxisCam.Recovery	:= FALSE;
							StAuto				:= 50;
						END_IF
				
					50: //Start automat
						IF AxisCam.Active THEN
							AxisCam.Continue := TRUE;
							StAuto := 60;
						END_IF
				
					60:
						IF AxisCam.InSync THEN
							//Link signals
							AxisCam.Signal1 := gModules[ModNum].Control.Start AND (AxisCam.ActualStateIndex = CAM_STOP OR AxisCam.ActualStateIndex = CAM_DISENGAGE);
							AxisCam.Signal4 := NOT gModules[ModNum].Control.Start AND (AxisCam.ActualStateIndex = CAM_ENGAGE OR AxisCam.ActualStateIndex = CAM_RUN);
						
							//Calculate dynamic phase shift
							PhaseDynamic := Phase - PhaseStatic;
								
							IF AxisCam.PhasingDone THEN
								AxisCam.PhaseShift	:= FALSE;	
							
							ELSIF NOT AxisCam.PhaseShift AND PhaseDynamic <> ParOld.Phase THEN
								IF ParOld.Phase > PhaseDynamic AND AxisBasic.Velocity < AxisCamPar.PhaseShift.Velocity AND 
									RecoveryMode = mpAXIS_RECOVERY_FORWARD
									OR
									(ParOld.Phase - AxisCamPar.Recovery.ToleranceWindow) > PhaseDynamic AND AxisBasic.Velocity < AxisCamPar.PhaseShift.Velocity AND 
									RecoveryMode = mpAXIS_RECOVERY_FORWARD_WINDOW
									THEN

									PhaseRev	:= PhaseRev + 1;
								END_IF
								
								AxisCamPar.PhaseShift.Distance	:= PhaseRev * AxisPeriod + PhaseDynamic;
								ParOld.Phase					:= PhaseDynamic;
								AxisCam.PhaseShift	:= TRUE;
							END_IF
							
							//Calculate dynamic offset shift
							OffsetDynamic := Offset - OffsetStatic;
							IF AxisCam.OffsetDone THEN
								IF Offset <> ParOld.Offset THEN
									ParOld.Offset				:= Offset;
									AxisCam.OffsetShift			:= FALSE;
								END_IF						
							ELSE
								AxisCamPar.OffsetShift.Distance	:= OffsetDynamic;
								AxisCam.OffsetShift 			:= TRUE;
							END_IF

						END_IF
						
				END_CASE
			ELSIF gModules[ModNum].Control.JogReq THEN
				//Disable other movements
				AxisBasic.MoveAdditive	:= FALSE;
			
				StControl	:= 1400;
				
			ELSE
				//Stop cam sequencer
				AxisCam.Continue 	:= FALSE;
				AxisCam.EndSequence	:= AxisCam.Standby;
				
				//Reset signals
				AxisCam.Signal1 	:= FALSE;
				AxisCam.Signal2 	:= FALSE;
				AxisCam.Signal3 	:= FALSE;
				AxisCam.Signal4 	:= FALSE;
				
				//Disable offset and phasing
				AxisCam.OffsetShift	:= FALSE;
				AxisCam.PhaseShift	:= FALSE;
				
				//Disable recovery
				AxisCam.Recovery	:= FALSE;
				
				//Disable update
				AxisCam.Update		:= FALSE;
				
				//Disable other movements
				AxisBasic.MoveAdditive	:= FALSE;
			
				IF NOT gModules[ModNum].Status.ModuleInMovement AND NOT AxisCam.Standby AND NOT AxisCam.CommandBusy THEN
					StControl := 400;										//Go to idle
				END_IF
			END_IF

			IF gModules[ModNum].Status.Fault THEN
				StControl := 9620;											//Error during automatic cycle
			END_IF
	
		//Home with touch probe
		1300:
			//TBD
			gModules[ModNum].Status.HomeDone := TRUE;
			IF NOT gModules[ModNum].Control.HomeReq THEN
				StControl := 400;											//Go to idle
			END_IF

			IF gModules[ModNum].Status.Fault THEN
				StControl := 9630;											//Error during home with tp
			END_IF
		
		//Jog
		1400:
			//Apply new parameters
			AxisBasicPar.Acceleration 		:= Parameters.Acc;
			AxisBasicPar.Deceleration 		:= Parameters.Dec;		
			AxisBasicPar.Velocity 			:= Parameters.Speed;
			AxisBasicPar.Stop.Deceleration	:= AxisBasicPar.Deceleration;
			
			IF OldLagPar <> 0 AND LagMonitoring AND DisableLagErr AND Parameters.TorqueLim THEN
				//Stop movement
				AxisBasic.MoveVelocity	:= FALSE;
				
				//Remove lag error monitoring
				NewLagPar		:= ACP10PAR_PCTRL_S_SET;
				
				//Write source of actual position
				WriteParID.Axis			:= AxisBasic.Axis;
				WriteParID.ParID		:= ACP10PAR_PCTRL_S_ACT_PARID;
				WriteParID.DataAddress	:= ADR(NewLagPar);
				WriteParID.DataType		:= ncPAR_TYP_UINT;
				
				IF NOT AxisBasic.MoveActive THEN
					WriteParID.Execute	:= TRUE;
				END_IF
				
				IF WriteParID.Done THEN
					WriteParID.Execute	:= FALSE;
					LagMonitoring		:= FALSE;
				ELSIF WriteParID.Error	THEN
					WriteParID.Execute	:= FALSE;
				END_IF

			ELSE
				IF Parameters.JogDirection THEN
					AxisBasicPar.Direction := mpAXIS_DIR_POSITIVE;
				ELSE
					AxisBasicPar.Direction := mpAXIS_DIR_NEGATIVE;
				END_IF;
				AxisBasic.MoveVelocity := gModules[ModNum].Control.JogReq;
			END_IF
			
			//Halt via stop command if stop in phase is required
			IF NOT gModules[ModNum].Control.JogReq AND Parameters.InPhaseStop THEN
				AxisBasic.Stop 	:= TRUE;
			ELSIF gModules[ModNum].Control.JogReq THEN
				AxisBasic.Stop 	:= FALSE;
			END_IF
		
			IF NOT gModules[ModNum].Control.JogReq AND NOT AxisBasic.MoveActive THEN
				AxisBasic.Stop	:= FALSE;
				StControl		:= 400;										//Go to idle
			END_IF

			IF gModules[ModNum].Status.Fault THEN
				StControl := 9640;											//Error during jog
			END_IF
		
			IF StControl <> 1400 THEN
				WriteParID.Execute	:= FALSE;								//Disable on exit
			END_IF
	
			//If coming directly from automat
			AxisCam.EndSequence		:= AxisCam.Standby;
			
			IF AxisCam.CommandAborted THEN
				//Stop cam sequencer
				AxisCam.Continue 	:= FALSE;
					
				//Reset signals
				AxisCam.Signal1 	:= FALSE;
				AxisCam.Signal2 	:= FALSE;
				AxisCam.Signal3 	:= FALSE;
				AxisCam.Signal4 	:= FALSE;
					
				//Disable offset and phasing
				AxisCam.OffsetShift	:= FALSE;
				AxisCam.PhaseShift	:= FALSE;
					
				//Disable recovery
				AxisCam.Recovery	:= FALSE;
					
				//Disable update
				AxisCam.Update		:= FALSE;
			END_IF
		
		//Error during boot
		9060:
			IF NOT gModules[ModNum].Status.Fault THEN
				StControl := 60;											//Restart init procedure
			END_IF
			
		//Error during axis configuration
		9100,
		9120:
			//Reset commands
			AxisConfig.Load	:= FALSE;
			AxisConfig.Save	:= FALSE;
			
			IF NOT gModules[ModNum].Status.Fault THEN
				StControl := 100;											//Restart init procedure
			END_IF
		
		//Error during initial home
		9200:
			//Reset commands
			AxisBasic.Home	:= FALSE;
			
			IF NOT gModules[ModNum].Status.Fault THEN
				StControl := 250;											//Skip home procedure
			END_IF
		
		//Error calculating cam
		9250:
			//Reset commands
			CalcCamCmd		:= FALSE;
			
			IF NOT CalcCamFault THEN
				StControl := 250;
			END_IF
			
		//Error during initialization
		9260: 
			//Reset commands
			AxisBasic.Update := FALSE;
			IF NOT gModules[ModNum].Status.Fault THEN
				StControl := 260;											//Restart init procedure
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
			AxisBasic.Home			:= FALSE;
			AxisBasic.MoveVelocity	:= FALSE;
			AxisBasic.MoveAbsolute	:= FALSE;
			AxisBasic.MoveAdditive	:= FALSE;
			AxisBasic.Stop			:= FALSE;
			AxisBasic.JogPositive	:= FALSE;
			AxisBasic.JogNegative	:= FALSE;
			AxisBasic.ReleaseBrake	:= FALSE;
	
			//Stop cam sequencer
			AxisCam.Continue 		:= FALSE;
			AxisCam.Signal1			:= FALSE;
			AxisCam.Signal2 		:= FALSE;
			AxisCam.Signal3 		:= FALSE;
			AxisCam.Signal4 		:= FALSE;
			AxisCam.OffsetShift		:= FALSE;
			AxisCam.PhaseShift		:= FALSE;
			AxisCam.Recovery		:= FALSE;
			AxisCam.Update			:= FALSE;

			//End sequence, if active
			AxisCam.EndSequence		:= AxisCam.Standby;
			
			//Power off the axis if requested
			IF NOT gModules[ModNum].Control.PowerOn THEN
				AxisBasic.Power		:= FALSE;
			END_IF
			
			IF NOT gModules[ModNum].Status.Fault THEN
				IF AxisBasic.PowerOn THEN
					StControl := 400;										//Go to idle
				ELSE
					StControl := 300;										//Go to power off	
				END_IF	
			END_IF

	END_CASE;
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Error handling
	//

	AxisBasic.ErrorReset 	:= gModules[ModNum].Status.Fault AND gModules[ModNum].Control.Reset;
	AxisConfig.ErrorReset	:= gModules[ModNum].Status.Fault AND gModules[ModNum].Control.Reset;
	AxisCam.ErrorReset		:= gModules[ModNum].Status.Fault AND gModules[ModNum].Control.Reset;

	IF gModules[ModNum].Control.Reset THEN
		HomeRequired	:= FALSE;
		MasterRequired	:= FALSE;
	END_IF

	//////////////////////////////////////////////////////////////////////////////
	//
	// Call mapp functions
	//

	AxisBasic();
	AxisConfig();
	AxisCam();
	ReadParID();
	WriteParID();
	TON_TransferPar(PT := T#1s);
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Error code
	//
	
	IF AxisBasic.Error THEN
		CASE AxisBasic.Info.Diag.StatusID.ID OF
			mpAXIS_WRN_PLC_OPEN, mpAXIS_ERR_PLC_OPEN:
				ErrorBasic := AxisBasic.Info.Diag.Internal.Code;
			ELSE
				ErrorBasic := AxisBasic.Info.Diag.StatusID.Code;
		END_CASE
	ELSE
		ErrorBasic := 0;
	END_IF

	IF AxisConfig.Error THEN
		ErrorConfig := AxisConfig.Info.Diag.StatusID.Code;
	ELSE
		ErrorConfig := 0;
	END_IF

	IF AxisCam.Error THEN
		CASE AxisCam.Info.Diag.StatusID.ID OF
			mpAXIS_WRN_PLC_OPEN, mpAXIS_ERR_PLC_OPEN:
				ErrorCam :=  AxisCam.Info.Diag.Internal.Code;
			ELSE
				ErrorCam := AxisCam.Info.Diag.StatusID.Code;
		END_CASE
	ELSE
		ErrorCam := 0;
	END_IF

	gModules[ModNum].Status.Fault := AxisBasic.Error OR AxisConfig.Error OR AxisCam.Error 
										OR HomeRequired OR MasterRequired;

	IF HomeRequired THEN
		gModules[ModNum].Status.Error	:= ERR_MODULE_HOME_REQUIRED;
	ELSIF MasterRequired THEN
		gModules[ModNum].Status.Error	:= ERR_MODULE_MASTER_REQUIRED;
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
	Values.Pos				:= LREAL_TO_REAL(AxisBasic.Position);
	Values.Speed			:= AxisBasic.Velocity;
	Values.IsHomed			:= AxisBasic.IsHomed;
	Values.BrakeRel			:= AxisBasic.BrakeReleased;
	gModules[ModNum].Status.Powered		:= AxisBasic.PowerOn;
	gModules[ModNum].Status.PosDone		:= AxisBasic.InPosition AND gModules[ModNum].Status.PosActive AND NOT EDGEPOS(gModules[ModNum].Status.PosActive);
	gModules[ModNum].Status.ModuleInMovement := ABS(AxisBasic.Velocity) > StandStillWindow;

	gModules[ModNum].Status.SyncActive	:= AxisCam.InSync;
	Values.CamEngage		:= AxisCam.InSync AND AxisCam.ActualStateIndex = CAM_ENGAGE;
	Values.CamRun			:= AxisCam.InSync AND AxisCam.ActualStateIndex = CAM_RUN;
	Values.CamDisengage		:= AxisCam.InSync AND AxisCam.ActualStateIndex = CAM_DISENGAGE;
	IF AxisCam.Standby OR AxisCam.InSync THEN
		AutoState := AxisCam.ActualStateIndex;
	END_IF

	//Restart condition
	IF gModules[ModNum].Status.InitDone AND	(NOT AxisBasic.Info.AxisInitialized OR EDGENEG(Values.IsHomed) AND StControl <> 500) THEN
		Values.NeedRestart := TRUE;
	ELSIF NOT gModules[ModNum].Status.InitDone THEN
		Values.NeedRestart := FALSE;
	END_IF
	
	//Temporary - Lag error
	LagFilter.Enable		:= AxisBasic.Info.CyclicRead.LagError.Valid;
	LagFilter.WindowLength	:= UDINT_TO_UINT(3 * 1000000 / CycleTime);						//3 s of buffer
	LagFilter.In			:= LREAL_TO_REAL(AxisBasic.Info.CyclicRead.LagError.Value);
	
	LagFilter();

	IF LagFilter.Active THEN
		Values.TempLag := LagFilter.Out;
	ELSE
		Values.TempLag := 0;
	END_IF
	
	//Motor temperature
	IF AxisBasic.Info.CyclicRead.MotorTemperature.Valid THEN
		Values.Temp := LREAL_TO_REAL(AxisBasic.Info.CyclicRead.MotorTemperature.Value);
	ELSE
		Values.Temp := 0;
	END_IF

	//Actual torque
	TorqueFilter.Enable			:= AxisBasic.Info.CyclicRead.Torque.Valid;
	TorqueFilter.WindowLength	:= UDINT_TO_UINT(3 * 1000000 / CycleTime);					//3 s of buffer
	TorqueFilter.In				:= LREAL_TO_REAL(AxisBasic.Info.CyclicRead.Torque.Value);
	
	TorqueFilter();

	IF TorqueFilter.Active AND NominalTorque <> 0 THEN
		Values.Torque := 100.0 * TorqueFilter.Out / NominalTorque;
	ELSE
		Values.Torque := 0;
	END_IF
	
	//Torque negative if axis direction is CCW
	IF NOT Parameters.AxisDirection THEN
		Values.Torque := -Values.Torque;
	END_IF
	

	//////////////////////////////////////////////////////////////////////////////
	//
	// Check if parameters changed
	//

	//Axis basic
	IF AxisBasic.UpdateDone OR NOT AxisBasic.Active OR AxisBasic.StatusID <> 0 THEN
		AxisBasic.Update := FALSE;
	END_IF
		
	IF (AxisBasicPar.Velocity <> ParOld.Speed OR 
		AxisBasicPar.Acceleration <> ParOld.Acc OR
		AxisBasicPar.Deceleration <> ParOld.Dec OR
		AxisBasicPar.Torque.Limit <> ParOld.TorqueLimVal OR
		AxisBasicPar.Stop.Phase <> ParOld.PhaseStopPos)
		AND	AxisBasic.Active AND NOT AxisBasic.UpdateDone AND AxisBasic.Info.AxisInitialized THEN
		
		// Save old parameters
		ParOld.Speed 			:= AxisBasicPar.Velocity;
		ParOld.Acc				:= AxisBasicPar.Acceleration;
		ParOld.Dec				:= AxisBasicPar.Deceleration;
		
		ParOld.TorqueLimVal		:= LREAL_TO_REAL(AxisBasicPar.Torque.Limit);
		ParOld.PhaseStopPos		:= LREAL_TO_REAL(AxisBasicPar.Stop.Phase);
		
		AxisBasic.Update := TRUE;
	END_IF

END_ACTION
