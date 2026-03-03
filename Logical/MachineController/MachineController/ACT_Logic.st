(********************************************************************
 * COPYRIGHT --  
 ********************************************************************
 * Program: Handling
 * File: ACT_Logic.st
 ********************************************************************
 * Implementation of program Handling
 ********************************************************************) 

ACTION ACT_Logic:
	//Start and stop command
	StartPb				:= diStart;
	
	//Start command edge
	R_StartCmd.CLK	:= StartPb;
	F_StartCmd.CLK	:= R_StartCmd.CLK;
						
	R_StartCmd();
	F_StartCmd();

	//Spread reset command
	RemoteReset			:= PackML.Command.RemoteInterface.Reset;
	SafetyRemoteReset	:= RemoteReset OR PackML.Command.RemoteInterface.ResetSafety;
	
	LocalReset			:= diReset OR MCHmi.Reset;
	SafetyLocalReset	:= LocalReset;

	//Reset
	R_Reset.CLK	:= RemoteReset OR LocalReset;
	R_Reset();
	
	F_Reset.CLK	:= RemoteReset OR LocalReset;
	F_Reset();
	
	IF R_Reset.Q THEN
		FOR i := 1 TO MAX_MACRO DO
			IF gMM[i].Enable OR NOT gMM[i].Panel THEN
				gMM[i].Command.RemoteInterface.Reset	:= TRUE;
			END_IF
		END_FOR
		MCAlarmReset	:= TRUE;
	END_IF
	
	IF F_Reset.Q THEN
		FOR i := 1 TO MAX_MACRO DO
			IF gMM[i].Enable OR NOT gMM[i].Panel THEN
				gMM[i].Command.RemoteInterface.Reset	:= FALSE;
			END_IF
		END_FOR
		MCAlarmReset	:= FALSE;
	END_IF
	
	//Safety reset
	R_SafetyReset.CLK	:= SafetyRemoteReset OR SafetyLocalReset;
	R_SafetyReset();
	
	F_SafetyReset.CLK	:= SafetyRemoteReset OR SafetyLocalReset;
	F_SafetyReset();
	
	IF R_SafetyReset.Q THEN
		FOR i := 1 TO MAX_MACRO  DO
			gMM[i].Command.RemoteInterface.ResetSafety	:= TRUE;
		END_FOR
	END_IF
	
	IF F_SafetyReset.Q THEN
		FOR i := 1 TO MAX_MACRO  DO
			gMM[i].Command.RemoteInterface.ResetSafety	:= FALSE;
		END_FOR
	END_IF
	
	//######################################## MC initialization ########################################
	CASE StMacroBoot OF
		0: //Wait for file manager
			PackML.Status.InitDone := FALSE;
			
			IF PackML.Status.FileManager.FirstLoad THEN
				StMacroBoot := 10;
			END_IF
		
		10:	//Wait for all the macro modules
			BootMacroOk := TRUE;
			BlockingMod	:= 999;
			FOR i := 1 TO MAX_MACRO  DO
				IF gMM[i].Enable THEN
					BootMacroOk := BootMacroOk AND gMM[i].Status.InitDone;
					IF NOT gMM[i].Status.InitDone THEN
						BlockingMod	:= i;
					END_IF
				END_IF
			END_FOR

			IF BootMacroOk THEN
				StMacroBoot := 20;
			END_IF		
		
		20:	//Wait for safety
			IF gSafetyRunning THEN
				StMacroBoot := 40;
			END_IF

		40:	//Boot done
			PackML.Status.InitDone := TRUE;
		
		
		100:
			//Disable pack ml machine
			PackML.Status.InitDone := FALSE;
		
			//Send restart command to all active macromodules
			FOR i := 1 TO MAX_MACRO DO
				IF gMM[i].Enable THEN
					gMM[i].Command.RemoteInterface.RestartMacro := TRUE;
				END_IF
			END_FOR
		
			StMacroBoot	:= 110;
		
		110:
			//Wait for all macromodules to restart
			BootMacroOk := TRUE;
			BlockingMod	:= 999;
			FOR i := 1 TO MAX_MACRO DO
				IF gMM[i].Command.RemoteInterface.RestartMacro THEN
					IF gMM[i].Status.InitDone THEN
						BootMacroOk := FALSE;
						BlockingMod := i;
					ELSE
						gMM[i].Command.RemoteInterface.RestartMacro	:= FALSE;
					END_IF
				END_IF
			END_FOR

			IF BootMacroOk THEN
				StMacroBoot := 120;
			END_IF		

		120:
			//Restart machine controller
			StMacroBoot	:= 0;
		
		
	END_CASE
		
	//######################################## MC operations ########################################
	IF PackML.Status.InitDone THEN
			
		PackML.Command.MachSpeed		:= VirtualSpeedBPH / 60.0;
		PackML.Status.CurMachSpeed		:= gMM[HANDLING].Status.CurMachSpeed;
		PackML.Status.MachSpeed			:= PackML.Command.MachSpeed;
		PackML.Admin.MachDesignSpeed	:= MCRecipeRun.Speed.High / 60.0;
		
		//Send admin data to macromodules
		FOR i := 1 TO MAX_MACRO DO
			gMM[i].Admin.MachDesignSpeed	:= PackML.Admin.MachDesignSpeed;
		END_FOR
	
		//Rizzi provvisorio
		gMM[HANDLING].Command.MachSpeed					:= PackML.Status.MachSpeed;
		gHandlingInterface.Command.CloseInfeed			:= GateCmdClose;
		gHandlingInterface.Command.Freeze				:= (MCConfig.Syncro AND ConvLbr.Freeze OR FreezeReq) AND NOT PageTest;
		gHandlingInterface.Command.Complete				:= PackML.Status.StateCurrent = COMPLETING;
		gHandlingInterface.Command.RampAcc				:= VirtualRampAcc;
		gHandlingInterface.Command.RampDec				:= VirtualRampDec;
		gHandlingInterface.Command.LineCoderFault		:= ConvLbr.OutCoderNotReady;
		gHandlingInterface.Command.LineInspectorFault	:= ConvLbr.OutInspectorNotReady;
		gHandlingInterface.Command.GateAutoMode			:= GateAutoMode;
		gHandlingInterface.Command.LayoutMotion			:= MCConfig.MachineId.Layout;
		
		//Command to and from roll groups
		FOR i := 0 TO MAX_BAY - 1 DO
			gBayInterface[BAY1+i].Cmd.EnableRephase		:= NOT (gMM[HANDLING].Status.StateCurrent = RESETTING AND gMM[HANDLING].Status.UnitModeCurrent = MODE_AUTO);
			gBayInterface[BAY1+i].Cmd.PrepareForEngage	:= NOT gAfterWormEmpty;
			gBayInterface[BAY1+i].Cmd.EnableStop		:= TRUE;
		END_FOR
		
		//Hot melt reinforcement
		gBayHotMeltAuxInterface.Cmd.EnableRephase		:= FALSE;
		gBayHotMeltAuxInterface.Cmd.PrepareForEngage	:= NOT gAfterWormEmpty;
		gBayHotMeltAuxInterface.Cmd.EnableStop			:= FALSE;
		
		//Check conditions for mode change
		IF ModeAutoReq THEN
			PackML.Command.UnitMode := MODE_AUTO;
		ELSIF ModeJogReq THEN
			PackML.Command.UnitMode := MODE_JOG;
		ELSIF ModeManualReq THEN
			PackML.Command.UnitMode := MODE_MANUAL;
		ELSE
			PackML.Command.UnitMode := MODE_AUTO;
		END_IF

		PackML.Command.UnitModeChangeRequest := PackML.Status.UnitModeCurrent <> PackML.Command.UnitMode;
		
		//Check auto transitions to ABORTING, STOPPING, COMPLETING
		Trx.AutoAborting		:= FALSE;
		Trx.AutoStopping		:= FALSE;
		Trx.AutoCompleting		:= FALSE;
		Trx.ReasonAborting		:= DUMMY_ALARM;
		Trx.ReasonStopping		:= DUMMY_ALARM;
		Trx.ReasonCompleting	:= DUMMY_ALARM;
		
		FOR i := 0 TO MAX_BAY - 1 DO
			FOR j := 0 TO 1 DO
				GroupReadyToRun[GROUP1_1+i+10*j]	:= TRUE;

				IF gMM[GROUP1_1+i+10*j].Enable AND PackML.Status.UnitModeCurrent <> MODE_MANUAL THEN
					
					TON_GroupResetting[GROUP1_1+i+10*j].IN := PackML.Status.StateCurrent = RESETTING AND gMM[GROUP1_1+i+10*j].Command.CntrlCmd = RESET AND gMM[GROUP1_1+i+10*j].Command.CmdChangeRequest;
					TON_GroupResetting[GROUP1_1+i+10*j](PT := T#1s);
					
					IF (gMM[GROUP1_1+i+10*j].Status.StateCurrent = COMPLETING OR gMM[GROUP1_1+i+10*j].Status.StateCurrent = COMPLETE OR
						gMM[GROUP1_1+i+10*j].Status.StateCurrent = STOPPING OR gMM[GROUP1_1+i+10*j].Status.StateCurrent = STOPPED OR
						gMM[GROUP1_1+i+10*j].Status.StateCurrent = ABORTING OR gMM[GROUP1_1+i+10*j].Status.StateCurrent = ABORTED) 
						AND
						(PackML.Status.StateCurrent <> RESETTING OR TON_GroupResetting[GROUP1_1+i+10*j].Q)
						OR
						gMM[GROUP1_1+i+10*j].Status.UnitModeCurrent <> MODE_AUTO
						THEN
						
						Trx.AutoStopping 	:= TRUE;
						Trx.ReasonStopping	:= gMM[GROUP1_1+i+10*j].Admin.StopReason.ID;
						GroupReadyToRun[GROUP1_1+i+10*j]	:= FALSE;
					END_IF
										
				END_IF
			END_FOR
		END_FOR
		
		i := HOTMELT_AUX;
		GroupReadyToRun[i]	:= TRUE;
		IF gMM[i].Enable AND PackML.Status.UnitModeCurrent <> MODE_MANUAL THEN
			
			TON_GroupResetting[i].IN := PackML.Status.StateCurrent = RESETTING AND gMM[i].Command.CntrlCmd = RESET AND gMM[i].Command.CmdChangeRequest;
			TON_GroupResetting[i](PT := T#1s);
			
			IF (gMM[i].Status.StateCurrent = COMPLETING OR gMM[i].Status.StateCurrent = COMPLETE OR
				gMM[i].Status.StateCurrent = STOPPING OR gMM[i].Status.StateCurrent = STOPPED OR
				gMM[i].Status.StateCurrent = ABORTING OR gMM[i].Status.StateCurrent = ABORTED) 
				AND
				(PackML.Status.StateCurrent <> RESETTING OR TON_GroupResetting[i].Q)
				OR
				gMM[i].Status.UnitModeCurrent <> MODE_AUTO
				THEN
				
				Trx.AutoStopping 	:= TRUE;
				Trx.ReasonStopping	:= gMM[i].Admin.StopReason.ID;
				GroupReadyToRun[i]	:= FALSE;
			END_IF
		END_IF
		
		i	:= HANDLING;
		IF gMM[i].Enable THEN
			IF (gMM[i].Status.StateCurrent = ABORTING OR gMM[i].Status.StateCurrent = ABORTED) AND NOT Trx.AutoAborting THEN
				Trx.AutoAborting 		:= TRUE;
				Trx.ReasonAborting		:= gMM[i].Admin.StopReason.ID;
			END_IF
				
			IF (gMM[i].Status.StateCurrent = STOPPING OR gMM[i].Status.StateCurrent = STOPPED) AND NOT Trx.AutoStopping THEN
				Trx.AutoStopping 		:= TRUE;
				Trx.ReasonStopping		:= gMM[i].Admin.StopReason.ID;
			END_IF

			IF (gMM[i].Status.StateCurrent = COMPLETING OR gMM[i].Status.StateCurrent = COMPLETE) AND NOT Trx.AutoCompleting THEN
				Trx.AutoCompleting 		:= TRUE;
				Trx.ReasonCompleting	:= gMM[i].Admin.StopReason.ID;
			END_IF
		END_IF

		//Check auto transitions to SUSPEDING
		Trx.ReasonSuspending	:= DUMMY_ALARM;

		IF GroupEnabled > 0 THEN		
			//At least one group is enabled
			Trx.AutoSuspending	:= TRUE;
			FOR i := 0 TO MAX_BAY - 1 DO
				FOR j := 0 TO 1 DO
					IF gMM[GROUP1_1+i+10*j].Enable AND 
						(PackML.Status.UnitModeCurrent <> MODE_MANUAL AND gMM[GROUP1_1+i+10*j].Status.UnitModeCurrent <> MODE_MANUAL) THEN
						
						IF (gMM[GROUP1_1+i+10*j].Status.StateCurrent <> SUSPENDING AND gMM[GROUP1_1+i+10*j].Status.StateCurrent <> SUSPENDED) THEN
							Trx.AutoSuspending 		:= FALSE;
						ELSE

							Trx.ReasonSuspending	:= gMM[GROUP1_1+i+10*j].Admin.StopReason.ID;
						END_IF
										
					END_IF
				END_FOR
			END_FOR	
		ELSE
			//No groups are enabled
			Trx.AutoSuspending	:= FALSE;	
		END_IF
		
		i := HOTMELT_AUX;
		IF gMM[i].Enable THEN
			IF (gMM[i].Status.StateCurrent = SUSPENDING OR gMM[i].Status.StateCurrent = SUSPENDED) AND NOT Trx.AutoSuspending THEN
				Trx.AutoSuspending 		:= TRUE;
				Trx.ReasonSuspending	:= gMM[i].Admin.StopReason.ID;
			END_IF
		END_IF
		
		i	:= HANDLING;
		IF gMM[i].Enable THEN
			IF (gMM[i].Status.StateCurrent = SUSPENDING OR gMM[i].Status.StateCurrent = SUSPENDED) AND NOT Trx.AutoSuspending THEN
				Trx.AutoSuspending 		:= TRUE;
				Trx.ReasonSuspending	:= gMM[i].Admin.StopReason.ID;
			END_IF
		END_IF
		
		
		//Check auto transitions to HOLDING
		Trx.AutoHolding		:= FALSE;
		Trx.ReasonHolding	:= DUMMY_ALARM;
			
		FOR i := 0 TO MAX_BAY-1 DO
			FOR j := 0 TO 1 DO
				IF gMM[GROUP1_1+i+10*j].Enable AND 
					(PackML.Status.UnitModeCurrent <> MODE_MANUAL AND gMM[GROUP1_1+i+10*j].Status.UnitModeCurrent <> MODE_MANUAL) THEN
						
					IF (gMM[GROUP1_1+i+10*j].Status.StateCurrent = HOLDING OR gMM[GROUP1_1+i+10*j].Status.StateCurrent = HELD) THEN
						Trx.AutoHolding 	:= TRUE;
						Trx.ReasonHolding	:= gMM[GROUP1_1+i+10*j].Admin.StopReason.ID;
					END_IF
										
				END_IF
			END_FOR
		END_FOR	
		
		i := HOTMELT_AUX;
		IF gMM[i].Enable THEN 
			IF (gMM[i].Status.StateCurrent = HOLDING OR gMM[i].Status.StateCurrent = HELD) AND NOT Trx.AutoHolding THEN
				Trx.AutoHolding 	:= TRUE;
				Trx.ReasonHolding	:= gMM[i].Admin.StopReason.ID;
			END_IF
		END_IF
		
		i	:= HANDLING;
		IF gMM[i].Enable THEN
			IF (gMM[i].Status.StateCurrent = HOLDING OR gMM[i].Status.StateCurrent = HELD) AND NOT Trx.AutoHolding THEN
				Trx.AutoHolding 	:= TRUE;
				Trx.ReasonHolding	:= gMM[i].Admin.StopReason.ID;
			END_IF
		END_IF
		
		
		//If we are in jog mode and we release the jog button, we go back to stop
		Trx.AutoStopping	:= Trx.AutoStopping OR (PackML.Status.UnitModeCurrent = MODE_JOG AND PackML.Status.GroupStop AND NOT gJogCmd);

		//Suspend condition
		Trx.TotalSuspending		:= PackML.Admin.TotalAlarm.Suspend OR Trx.AutoSuspending;
		Trx.TotalUnsuspending	:= NOT Trx.TotalSuspending;
				
		//Hold condition
		Trx.TotalHolding	:= PackML.Admin.TotalAlarm.Hold OR Trx.AutoHolding;
		
		//Completing condition
		Trx.TotalCompleting	:= PackML.Admin.TotalAlarm.Complete OR Trx.AutoCompleting;
		
		ProvvReadyForReset	:= NOT (PackML.Admin.TotalAlarm.Stop OR gMM[HANDLING].Admin.TotalAlarm.Stop OR gMM[HOTMELT_AUX].Admin.TotalAlarm.Stop AND gMM[HOTMELT_AUX].Enable);						//Ready to get a reset signal
		
		CASE PackML.Status.StateCurrent OF
			
			ABORTED:			//PackML State 9
				//Operations

				//Restart macromodule on request
				IF EDGEPOS(PackML.Command.RemoteInterface.RestartMacro) THEN
					StMacroBoot	:= 100;
				END_IF	
				
				IF SafetyLocalReset THEN
					PackML.Command.CntrlCmd 		:= CLEAR;
					PackML.Command.CmdChangeRequest	:= TRUE;
				END_IF
				
				//ABORTED to CLEARING condition
				IF PackML.Command.CmdChangeRequest AND PackML.Command.CntrlCmd = CLEAR THEN
					//Operations on exit
					
					
					Trx.Clearing := TRUE;
				ELSE
					Trx.Clearing := FALSE;
				END_IF
			
			CLEARING:			//PackML State 1
				//Operations
				ClearingOk := FALSE;

				CASE StClearing	OF
					0:
						//Clear CmdChangeRequest
						FOR i := 1 TO MAX_MACRO DO
							IF gMM[i].Enable AND 
								(PackML.Status.UnitModeCurrent <> MODE_MANUAL AND gMM[i].Status.UnitModeCurrent <> MODE_MANUAL OR i = HANDLING) THEN
							
								gMM[i].Command.CmdChangeRequest	:= FALSE;			//Disable CmdChangeRequest
							END_IF
						END_FOR
					
						StClearing	:= 10;
						
					10:
						ClearingOk := TRUE;
						
						//Send CntrlCmd and CmdChangeRequest
						FOR i := 1 TO MAX_MACRO DO
							IF gMM[i].Enable AND 
								(PackML.Status.UnitModeCurrent <> MODE_MANUAL AND gMM[i].Status.UnitModeCurrent <> MODE_MANUAL OR i = HANDLING) THEN
								
								IF gMM[i].Status.StateCurrent = ABORTED OR gMM[i].Status.StateCurrent = CLEARING THEN
									gMM[i].Command.CntrlCmd 		:= CLEAR;
									gMM[i].Command.CmdChangeRequest	:= TRUE;
		
									IF i = HANDLING THEN
										ClearingOk := FALSE;
									END_IF
									
								ELSIF gMM[i].Status.StateCurrent = STOPPED THEN
									//Disable CmdChangeRequest
									gMM[i].Command.CmdChangeRequest	:= FALSE;
								END_IF
							END_IF
						END_FOR
				END_CASE
				
				//CLEARING to STOPPED condition
				IF ClearingOk THEN
					//Operations on exit
					
					PackML.Command.CmdChangeRequest	:= FALSE;
					Trx.ClearStopped 				:= TRUE;
				ELSE
					Trx.ClearStopped				:= FALSE;
				END_IF
			
			STOPPED:			//PackML State 2
				//Operations
				CASE PackML.Status.UnitModeCurrent OF
					MODE_AUTO, MODE_MANUAL:
						IF LocalReset THEN
							PackML.Command.CntrlCmd 		:= RESET;
							PackML.Command.CmdChangeRequest	:= TRUE;
						END_IF

					MODE_JOG:
						//Siren before starting in jog mode (standalone or LF)
						TON_StartTimeStop.IN :=  gJogCmd AND ProvvReadyForReset;
						
						//Wait siren before going to resetting
						IF TON_StartTimeStop.Q THEN
							PackML.Command.CntrlCmd 		:= RESET;
							PackML.Command.CmdChangeRequest	:= TRUE;
						END_IF
				END_CASE
				
				//STOPPED to RESETTING condition
				IF PackML.Command.CmdChangeRequest AND PackML.Command.CntrlCmd = RESET THEN
					Trx.Resetting 					:= TRUE;
					//Operations on exit
					
					
				ELSE
					Trx.Resetting 					:= FALSE;
				END_IF	
			
			RESETTING:			//PackML State 15			
				//Operations
				ResettingOk := FALSE;
				
				CASE StResetting OF
					0:
						//Clear CmdChangeRequest
						FOR i := 1 TO MAX_MACRO DO
							IF gMM[i].Enable AND 
								PackML.Status.UnitModeCurrent <> MODE_MANUAL AND (gMM[i].Status.UnitModeCurrent = MODE_AUTO OR i = HANDLING) THEN
							
								gMM[i].Command.CmdChangeRequest	:= FALSE;			//Disable CmdChangeRequest
							END_IF
						END_FOR
					
						StResetting	:= 10;
					
					10:
						//Send CntrlCmd and CmdChangeRequest
						IF gMM[HANDLING].Status.StateCurrent = STOPPED OR gMM[HANDLING].Status.StateCurrent = COMPLETE THEN
							gMM[HANDLING].Command.CntrlCmd 			:= RESET;
							gMM[HANDLING].Command.CmdChangeRequest 	:= TRUE;
						ELSE
							gMM[HANDLING].Command.CmdChangeRequest 	:= FALSE;
						END_IF
						
						IF gMM[HANDLING].Status.StateCurrent = IDLE THEN
							StResetting	:= 15;
						END_IF
						
					15:
						//Send CntrlCmd and CmdChangeRequest
						IF gMM[HOTMELT_AUX].Enable AND (gMM[HOTMELT_AUX].Status.StateCurrent = STOPPED OR gMM[HOTMELT_AUX].Status.StateCurrent = COMPLETE) THEN
							gMM[HOTMELT_AUX].Command.CntrlCmd 			:= RESET;
							gMM[HOTMELT_AUX].Command.CmdChangeRequest 	:= TRUE;
						ELSIF gMM[HOTMELT_AUX].Status.StateCurrent <> STOPPING AND gMM[HOTMELT_AUX].Status.StateCurrent <> RESETTING THEN
							gMM[HOTMELT_AUX].Command.CmdChangeRequest 	:= FALSE;
						END_IF
						
						IF gMM[HOTMELT_AUX].Status.StateCurrent = IDLE OR NOT gMM[HOTMELT_AUX].Enable THEN
							StResetting	:= 20;
						END_IF

					20:
						ResettingOk := TRUE;

						FOR i := 1 TO MAX_MACRO DO
							IF gMM[i].Enable AND PackML.Status.UnitModeCurrent <> MODE_MANUAL AND gMM[i].Status.UnitModeCurrent = MODE_AUTO THEN
								IF gMM[i].Status.StateCurrent <> IDLE AND NOT gMM[i].Status.GroupExecute THEN
									gMM[i].Command.CntrlCmd 		:= RESET;
									gMM[i].Command.CmdChangeRequest	:= TRUE;
									ResettingOk 					:= FALSE;
								ELSE
									gMM[i].Command.CmdChangeRequest	:= FALSE;
								END_IF
							END_IF
						END_FOR
				END_CASE

				//RESETTING to IDLE condition
				IF ResettingOk THEN
					//Operations on exit
	
					PackML.Command.CmdChangeRequest	:= FALSE;	
					Trx.Idle 						:= TRUE;
				ELSE
					Trx.Idle 						:= FALSE;
				END_IF			
				
			IDLE:			//PackML State 4
				//Operations
				CASE PackML.Status.UnitModeCurrent OF
					MODE_AUTO:
						IF R_StartCmd.Q THEN
							TON_StartTimeIdle.IN	:= TRUE;
						ELSIF F_StartCmd.Q THEN
							TON_StartTimeIdle.IN	:= FALSE;
						END_IF
						
						//Wait two seconds before going to starting
						IF TON_StartTimeIdle.Q  THEN
							PackML.Command.CntrlCmd 		:= START;
							PackML.Command.CmdChangeRequest	:= TRUE;
						END_IF

					MODE_JOG:
						PackML.Command.CntrlCmd 		:= START;
						PackML.Command.CmdChangeRequest	:= TRUE;
					
					MODE_MANUAL:
						
				END_CASE
				
				//IDLE to STARTING condition
				IF PackML.Command.CmdChangeRequest AND PackML.Command.CntrlCmd = START THEN		//TON on the START button checked on HMI MacroModule
					//Operations on exit
					
					Trx.Starting := TRUE;
				ELSE
					Trx.Starting := FALSE;
				END_IF
				
			STARTING:			//PackML State 3	
				//Operations				
				CASE PackML.Status.UnitModeCurrent OF
					MODE_AUTO, MODE_JOG:
						StartingOk := FALSE;
						
						CASE StStarting OF
							0:
								FOR i := 1 TO MAX_MACRO DO
									IF gMM[i].Enable AND (gMM[i].Status.UnitModeCurrent = MODE_AUTO OR i = HANDLING OR i = HOTMELT_AUX) THEN
										gMM[i].Command.CmdChangeRequest := FALSE;
									END_IF
								END_FOR
							
								StStarting	:= 10;
							
							10:
								//Send start signal to macromodules excluding handling and hot melt reinforcement
								AllStart	:= TRUE;
								
								FOR i := 1 TO MAX_MACRO DO
									IF i <> HANDLING AND i <> HOTMELT_AUX THEN
										//Send CntrlCmd and CmdChangeRequest
										IF gMM[i].Enable AND gMM[i].Status.UnitModeCurrent = MODE_AUTO AND gMM[i].Status.StateCurrent = IDLE THEN
											gMM[i].Command.CntrlCmd 		:= START;
											gMM[i].Command.CmdChangeRequest	:= TRUE;
										ELSE
											gMM[i].Command.CmdChangeRequest := FALSE;
										END_IF
	
										IF gMM[i].Enable AND 
											gMM[i].Status.UnitModeCurrent = MODE_AUTO AND (gMM[i].Status.StateCurrent = IDLE OR gMM[i].Status.StateCurrent = STARTING) THEN
											AllStart := FALSE;
										END_IF
									END_IF
								END_FOR
								
								IF AllStart THEN
									StStarting	:= 20;
								END_IF
								
							20://Send start command to hot melt reinforcement
								IF gMM[HOTMELT_AUX].Enable THEN
									gMM[HOTMELT_AUX].Command.CntrlCmd 			:= START;
									gMM[HOTMELT_AUX].Command.CmdChangeRequest	:= TRUE;
								END_IF
								
								//Remove start command if handling is no more in starting
								IF (gMM[HOTMELT_AUX].Status.StateCurrent <> IDLE AND gMM[HOTMELT_AUX].Status.StateCurrent <> STARTING) OR 
									NOT gMM[HOTMELT_AUX].Enable THEN
									
									gMM[HOTMELT_AUX].Command.CmdChangeRequest	:= FALSE;
									StStarting		:= 30;
								END_IF

							30:
								//Send start command to handling
								gMM[HANDLING].Command.CntrlCmd 			:= START;
								gMM[HANDLING].Command.CmdChangeRequest	:= TRUE;
								
								//Remove start command if handling is no more in starting
								IF gMM[HANDLING].Status.StateCurrent <> IDLE AND gMM[HANDLING].Status.StateCurrent <> STARTING THEN
									gMM[HANDLING].Command.CmdChangeRequest	:= FALSE;
									StStarting		:= 40;
								END_IF
							
							40:
								StartingOk := TRUE;
								
						END_CASE
				
					MODE_MANUAL:
					
				END_CASE
				
				
				//STARTING to EXECUTE condition
				IF StartingOk THEN
					//Operations on exit

					PackML.Command.CmdChangeRequest	:= FALSE;
					Trx.Execute 					:= TRUE;
				ELSE
					Trx.Execute 					:= FALSE;
				END_IF
						
			EXECUTE:			//PackML State 6
				//Operations
				
				//EXECUTE to HOLDING condition
				IF (PackML.Command.CmdChangeRequest AND PackML.Command.CntrlCmd = HOLD) OR Trx.TotalHolding THEN
					//Operations on exit
					
					Trx.Holding := TRUE;
				ELSE
					Trx.Holding := FALSE;
				END_IF
				
				//EXECUTE to SUSPENDING condition
				IF (PackML.Command.CmdChangeRequest AND PackML.Command.CntrlCmd = SUSPEND) OR Trx.TotalSuspending THEN
					//Operations on exit
					
					Trx.Suspending 	:= TRUE;
				ELSE
					Trx.Suspending 	:= FALSE;
				END_IF
			
				//EXECUTE to COMPLETING condition
				IF Trx.TotalCompleting THEN
					//Operations on exit
					
					Trx.Completing 	:= TRUE;
				ELSE
					Trx.Completing 	:= FALSE;
				END_IF
					
			HOLDING:			//PackML State 10 
				//Operations
				
				//HOLDING to HELD condition
				IF gMM[HANDLING].Status.StateCurrent = HELD OR gMM[HANDLING].Status.StateCurrent = SUSPENDED OR gMachineStopped OR 
					NOT Trx.TotalHolding OR Trx.TotalCompleting THEN
					//Operations on exit
					
					PackML.Command.CmdChangeRequest	:= FALSE;
					Trx.Held := TRUE;
				ELSE
					Trx.Held := FALSE;
				END_IF
			
			HELD:			//PackML State 11
				//Operations
				
				//HELD to UNHOLDING	
				IF (PackML.Command.CntrlCmd = UNHOLD AND PackML.Command.CmdChangeRequest) OR 
					NOT Trx.TotalHolding OR Trx.TotalCompleting OR UnfreezeReq THEN
					//Operations on exit
							
					Trx.Unholding	:= TRUE;
				ELSE
					Trx.Unholding	:= FALSE;
				END_IF
			
			UNHOLDING:			//PackML State 12
				//Operations
				
				//UNHOLDING to EXECUTE condition
				IF ((gMM[HANDLING].Status.StateCurrent = EXECUTE OR 
					gMM[HOTMELT_AUX].Enable AND gMM[HOTMELT_AUX].Status.StateCurrent = EXECUTE OR
					gMM[GROUP1_1].Enable AND gMM[GROUP1_1].Status.StateCurrent = EXECUTE OR
					gMM[GROUP2_1].Enable AND gMM[GROUP2_1].Status.StateCurrent = EXECUTE OR
					gMM[GROUP3_1].Enable AND gMM[GROUP3_1].Status.StateCurrent = EXECUTE OR
					gMM[GROUP4_1].Enable AND gMM[GROUP4_1].Status.StateCurrent = EXECUTE OR
					gMM[GROUP5_1].Enable AND gMM[GROUP5_1].Status.StateCurrent = EXECUTE OR
					gMM[GROUP1_2].Enable AND gMM[GROUP1_2].Status.StateCurrent = EXECUTE OR
					gMM[GROUP2_2].Enable AND gMM[GROUP2_2].Status.StateCurrent = EXECUTE OR
					gMM[GROUP3_2].Enable AND gMM[GROUP3_2].Status.StateCurrent = EXECUTE OR
					gMM[GROUP4_2].Enable AND gMM[GROUP4_2].Status.StateCurrent = EXECUTE OR
					gMM[GROUP5_2].Enable AND gMM[GROUP5_2].Status.StateCurrent = EXECUTE) OR
					Trx.TotalHolding OR Trx.TotalSuspending) AND NOT gMachineStopped OR 
					Trx.TotalCompleting THEN
					//Operations on exit
					
					UnfreezeReq 	:= FALSE;
					
					PackML.Command.CmdChangeRequest	:= FALSE;
					Trx.UnholdExe	:= TRUE;
				ELSE
					Trx.UnholdExe	:= FALSE;
				END_IF
			
			SUSPENDING:			//PackML State 13
				//Operations
				
				//SUSPENDING to SUSPENDED condition
				IF gMM[HANDLING].Status.StateCurrent = SUSPENDED OR gMachineStopped OR 
					NOT Trx.TotalSuspending OR Trx.TotalCompleting THEN
					//Operations on exit
					
					PackML.Command.CmdChangeRequest	:= FALSE;
					Trx.Suspended	:= TRUE;
				ELSE
					Trx.Suspended	:= FALSE;
				END_IF
			
			SUSPENDED:			//PackML State 5
				//Operations
				
				//SUSPENDED to UNSUSPENDING condition
				IF (PackML.Command.CmdChangeRequest AND PackML.Command.CntrlCmd = UNSUSPEND) 
					OR Trx.TotalUnsuspending OR Trx.TotalCompleting OR UnfreezeReq THEN
					//Operations on exit
					
					Trx.Unsuspending	:= TRUE;
				ELSE
					Trx.Unsuspending	:= FALSE;
				END_IF
			
			UNSUSPENDING:			//PackML State 14
				//Operations
				
				//UNSUSPENDING to EXECUTE condition
				IF (gMM[HANDLING].Status.StateCurrent = EXECUTE AND
					(gMM[HOTMELT_AUX].Status.StateCurrent = EXECUTE OR NOT gMM[HOTMELT_AUX].Enable) AND (
					gMM[GROUP1_1].Enable AND gMM[GROUP1_1].Status.StateCurrent = EXECUTE OR
					gMM[GROUP2_1].Enable AND gMM[GROUP2_1].Status.StateCurrent = EXECUTE OR
					gMM[GROUP3_1].Enable AND gMM[GROUP3_1].Status.StateCurrent = EXECUTE OR
					gMM[GROUP4_1].Enable AND gMM[GROUP4_1].Status.StateCurrent = EXECUTE OR
					gMM[GROUP5_1].Enable AND gMM[GROUP5_1].Status.StateCurrent = EXECUTE OR
					gMM[GROUP1_2].Enable AND gMM[GROUP1_2].Status.StateCurrent = EXECUTE OR
					gMM[GROUP2_2].Enable AND gMM[GROUP2_2].Status.StateCurrent = EXECUTE OR
					gMM[GROUP3_2].Enable AND gMM[GROUP3_2].Status.StateCurrent = EXECUTE OR
					gMM[GROUP4_2].Enable AND gMM[GROUP4_2].Status.StateCurrent = EXECUTE OR
					gMM[GROUP5_2].Enable AND gMM[GROUP5_2].Status.StateCurrent = EXECUTE OR
					GroupEnabled = 0) OR
					Trx.TotalHolding OR (Trx.TotalSuspending AND NOT Trx.TotalUnsuspending)) AND NOT gMachineStopped
					OR Trx.TotalCompleting THEN
					//Operations on exit
					
					UnfreezeReq			:= FALSE;
					
					Trx.UnsuspendExe	:= TRUE;
				ELSE
					Trx.UnsuspendExe	:= FALSE;
				END_IF
			
			COMPLETING:			//PackML State 16
				//Operations

				//COMPLETING to COMPLETE condition
				IF gMM[HANDLING].Status.StateCurrent = COMPLETE THEN
					//Operations on exit
					
					PackML.Command.CmdChangeRequest	:= FALSE;
					Trx.Complete	:= TRUE;
				ELSE
					Trx.Complete	:= FALSE;
				END_IF
			
			COMPLETE:			//PackML State 17
				//Operations
				IF LocalReset THEN
					PackML.Command.CntrlCmd 		:= RESET;
					PackML.Command.CmdChangeRequest	:= TRUE;
				END_IF			
				
				//COMPLETE to RESETTING condition
				IF PackML.Command.CmdChangeRequest AND PackML.Command.CntrlCmd = RESET THEN
					//Operations on exit
					
					Trx.CompReset	:= TRUE;
				ELSE
					Trx.CompReset	:= FALSE;
				END_IF
			
			ABORTING:			//PackML State 8
				//Operations
				AbortingOk := FALSE;
				
				//Send ABORT command to handling
				IF gMM[HANDLING].Status.StateCurrent <> ABORTED THEN
					gMM[HANDLING].Command.CntrlCmd 			:= ABORT;
					gMM[HANDLING].Command.CmdChangeRequest	:= TRUE;
				ELSE
					gMM[HANDLING].Command.CmdChangeRequest := FALSE;
				END_IF
				
				//Send ABORT command to hot melt reinforcement
				IF gMM[HOTMELT_AUX].Status.StateCurrent <> ABORTED AND gMM[HOTMELT_AUX].Enable THEN
					gMM[HOTMELT_AUX].Command.CntrlCmd			:= ABORT;
					gMM[HOTMELT_AUX].Command.CmdChangeRequest	:= TRUE;
				ELSE
					gMM[HOTMELT_AUX].Command.CmdChangeRequest	:= FALSE;
				END_IF
				
				IF gMM[HANDLING].Status.StateCurrent = ABORTED AND 
					(gMM[HOTMELT_AUX].Status.StateCurrent = ABORTED OR NOT gMM[HOTMELT_AUX].Enable) THEN
					
					AbortingOk := TRUE;
				END_IF
				
				//ABORTING to ABORTED condition
				IF AbortingOk THEN
					//Operations on exit
					
					PackML.Command.CmdChangeRequest	:= FALSE;
					Trx.Aborted 					:= TRUE;
				ELSE
					Trx.Aborted 					:= FALSE;
				END_IF
		
			STOPPING:			//PackML State 7
				//Operations
				StoppingOk := FALSE;
				
				//Send STOP command to handling
				IF gMM[HANDLING].Status.StateCurrent <> STOPPED THEN
					gMM[HANDLING].Command.CntrlCmd 			:= STOP;
					gMM[HANDLING].Command.CmdChangeRequest 	:= TRUE;
				ELSE
					gMM[HANDLING].Command.CmdChangeRequest 	:= FALSE;
				END_IF
				
				//Send STOP command to hot melt reinforcement
				IF gMM[HOTMELT_AUX].Status.StateCurrent <> STOPPED AND gMM[HOTMELT_AUX].Enable THEN
					gMM[HOTMELT_AUX].Command.CntrlCmd 			:= STOP;
					gMM[HOTMELT_AUX].Command.CmdChangeRequest 	:= TRUE;
				ELSE
					gMM[HOTMELT_AUX].Command.CmdChangeRequest 	:= FALSE;
				END_IF
				
				IF gMM[HANDLING].Status.StateCurrent = STOPPED AND 
					(gMM[HOTMELT_AUX].Status.StateCurrent = STOPPED OR NOT gMM[HOTMELT_AUX].Enable) THEN
					
					StoppingOk := TRUE;
				END_IF
				
				//STOPPING to STOPPED condition
				IF StoppingOk THEN
					//Operations on exit
					
					PackML.Command.CmdChangeRequest	:= FALSE;
					Trx.Stopped 					:= TRUE;
				ELSE
					Trx.Stopped 					:= FALSE;
				END_IF
	
		END_CASE
		
	END_IF
	
	//Partial empty machine	
	IF PackML.Status.UnitModeCurrent = MODE_AUTO AND PackML.Status.GroupExecute THEN
		
		IF (PackML.Status.EquipmentInterlock.Blocked OR gMM[HANDLING].Status.EquipmentInterlock.Blocked) AND MCRecipeRun.PartialEmptyEn THEN
			IF NOT(ShiftNotEmpty(ADR(gShiftBottle), 0, MCRecipeRun.StepForPartialEmpty)) AND NOT gMachineEmpty THEN
				FreezeReq		:= TRUE;
				
				IF gMachineStopped THEN
					Frozen		:= TRUE;
				END_IF
			END_IF
	
		ELSIF Frozen THEN
			UnfreezeReq	:= TRUE;
		END_IF
	
	ELSIF PackML.Status.StateCurrent = STOPPED OR PackML.Status.StateCurrent = COMPLETE OR PackML.Status.StateCurrent = ABORTED THEN		//Reset freeze variables if machine stops because of other alarms
		FreezeReq		:= FALSE;
		Frozen			:= FALSE;
		UnfreezeReq		:= FALSE;
	END_IF
	
	TON_StartTimeStop.IN		:= TON_StartTimeStop.IN AND PackML.Status.StateCurrent = STOPPED;
	TON_StartTimeStop			(PT := T#2s);
	TON_StartTimeIdle.IN		:= TON_StartTimeIdle.IN AND PackML.Status.StateCurrent = IDLE;
	TON_StartTimeIdle			(PT := T#2s);
	TON_StartTimeUnfreeze.IN 	:= (PackML.Status.StateCurrent = UNSUSPENDING OR PackML.Status.StateCurrent = UNHOLDING) AND gMachineStopped;
	TON_StartTimeUnfreeze		(PT := T#2s);
	
	MCAcousticSignalStart 		:= (TON_StartTimeStop.IN AND NOT TON_StartTimeStop.Q) OR
									(TON_StartTimeIdle.IN AND NOT TON_StartTimeIdle.Q) OR
									PackML.Status.StateCurrent = STARTING OR
									(TON_StartTimeUnfreeze.IN AND NOT TON_StartTimeUnfreeze.Q);
	MCAcousticSignalMaint		:= PackML.Status.UnitModeCurrent = MODE_JOG AND (PackML.Status.GroupExecute OR PackML.Status.StateCurrent = STARTING) AND MCHmi.Alarm.Door;
	
	//Reset freeze bits after machine is restarted
	IF TON_StartTimeUnfreeze.Q THEN
		FreezeReq 		:= FALSE;
		Frozen			:= FALSE;
	END_IF
	
END_ACTION
