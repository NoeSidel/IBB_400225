(********************************************************************
 * COPYRIGHT --  
 ********************************************************************
 * Program: Handling
 * File: ACT_Logic.st
 ********************************************************************
 * Implementation of program Handling
 ********************************************************************) 

ACTION ACT_Logic:
	
	//Spread reset command
	RemoteReset			:= PackML.Command.RemoteInterface.Reset;
	SafetyRemoteReset	:= RemoteReset OR PackML.Command.RemoteInterface.ResetSafety;
	
	LocalReset			:= FALSE;
	SafetyLocalReset	:= LocalReset OR FALSE;
	
	gResetSafety	:= SafetyRemoteReset OR SafetyLocalReset;
	
	//Reset
	R_Reset.CLK	:= RemoteReset OR LocalReset;
	R_Reset();
	
	F_Reset.CLK	:= RemoteReset OR LocalReset;
	F_Reset();
	
	IF R_Reset.Q THEN
		FOR i := ModuleBase TO ModuleBase + (ModulesNumMax - 1) DO
			IF gModules[i].Enable AND gModules[i].Status.BootModuleOk THEN
				gModules[i].Control.Reset := TRUE;
			END_IF
		END_FOR
		HandlingAlarmReset	:= TRUE;
	END_IF
	
	IF F_Reset.Q THEN
		FOR i := ModuleBase TO ModuleBase + (ModulesNumMax - 1) DO
			IF gModules[i].Enable AND gModules[i].Status.BootModuleOk THEN
				gModules[i].Control.Reset := FALSE;
			END_IF
		END_FOR
		HandlingAlarmReset	:= FALSE;
	END_IF
	
	PackML.Status.MachSpeed		:= PackML.Command.MachSpeed;
	PackML.Status.CurMachSpeed	:= VMasterVal.Speed / 6;		//Convert from unit/s to bpm
	
	//######################################## Macromodule initialization ########################################
	CASE StMacroBoot OF
		0:
			PackML.Status.InitDone	:= FALSE;

			AxisBasicPSU.Power		:= FALSE;

			//Restart every module that is running
			RestartNotOk	:= FALSE;
			FOR i := ModuleBase TO ModuleBase + (ModulesNumMax - 1) DO
				gModules[i].Control.InitClear := gModules[i].Status.InitDone;
				RestartNotOk := RestartNotOk OR gModules[i].Status.InitDone;
			END_FOR

			IF NOT RestartNotOk AND NOT AxisBasicPSU.PowerOn THEN
				StMacroBoot	:= 5;
			END_IF
		
		5: //Wait for file manager
			IF PackML.Status.FileManager.FirstLoad THEN
				StMacroBoot := 7;
			END_IF
		
		7: //Enable the PSU axis
			AxisBasicPSU.MpLink		:= ADR(gPSULink);
			AxisBasicPSU.Parameters	:= ADR(AxisBasicParPSU);
			AxisBasicPSU.Axis		:= ADR(gAxPS);
			AxisBasicPSU.Enable		:= TRUE;
			
			StMacroBoot := 10;

		10:	//Wait for safety
			IF gSafetyRunning THEN
				StMacroBoot := 20;
			END_IF
		
		20: //Load carousel module
			IF gModules[CAROUSEL].Enable AND gModules[CAROUSEL].Status.BootModuleOk THEN
				gModules[CAROUSEL].Control.Enable := NOT gModules[CAROUSEL].Status.InitDone;
				IF gModules[CAROUSEL].Status.InitDone THEN
					StMacroBoot	:= 25;
				END_IF
			ELSE
				StMacroBoot	:= 25;
			END_IF
			
		25:	//Load other modules
			BootModuleOk := TRUE;
			BlockingMod	:= 999;
			FOR i := ModuleBase TO ModuleBase + (ModulesNumMax - 1) DO
				IF gModules[i].Enable AND gModules[i].Status.BootModuleOk THEN
					gModules[i].Control.Enable := NOT gModules[i].Status.InitDone;
					BootModuleOk := BootModuleOk AND gModules[i].Status.InitDone;
					IF NOT gModules[i].Status.InitDone THEN
						BlockingMod := i;
					END_IF
				END_IF
			END_FOR

			IF BootModuleOk THEN
				StMacroBoot := 30;
			END_IF		

		30:	//Enable PSU
			IF AxisBasicPSU.Info.ReadyToPowerOn THEN
				AxisBasicPSU.Power	:= TRUE;
			END_IF
		
			IF AxisBasicPSU.PowerOn THEN
				StMacroBoot := 40;
			END_IF
		
		40:	//Boot done
			PackML.Status.InitDone := TRUE;
		
			//Check if PSU needs reinitialization
			IF NOT AxisBasicPSU.Info.AxisInitialized THEN
				AxisBasicPSU.Power	:= FALSE;
				StMacroBoot	:= 5;
			END_IF
		
	END_CASE
	
	AxisBasicPSU.ErrorReset	:= AxisBasicPSU.Error AND (RemoteReset OR LocalReset);
	AxisBasicPSU();

	//######################################## Handling operations ########################################
	IF PackML.Status.InitDone THEN
		
		//Check if modules need restart
		ModuleNeedRestart	:= gModules[VSTEP].Status.InitDone		AND VStepVal.NeedRestart OR
								gModules[CAROUSEL].Status.InitDone	AND CarouselVal.NeedRestart OR
								gModules[STAR1IN].Status.InitDone	AND Star1InVal.NeedRestart OR
								gModules[STAR2IN].Status.InitDone	AND Star2InVal.NeedRestart OR
								gModules[STAR1OUT].Status.InitDone	AND Star1OutVal.NeedRestart OR
								gModules[STAR2OUT].Status.InitDone	AND Star2OutVal.NeedRestart OR
								gModules[WORM].Status.InitDone		AND WormVal.NeedRestart OR
								gModules[WORM2].Status.InitDone		AND Worm2Val.NeedRestart OR
								gModules[PLATES].Status.InitDone	AND PlatesVal.NeedRestart OR
								gModules[BELT].Status.InitDone		AND BeltVal.NeedRestart OR
								gModules[VDOUBLE].Status.InitDone	AND VDoubleVal.NeedRestart OR
								gModules[IBB].Status.InitDone		AND IBBVal.NeedRestart;

		//Stop outfeed conveyor if a fault occurs
		IF PackML.Status.UnitModeCurrent = MODE_AUTO AND (PackML.Status.StateCurrent = ABORTED OR PackML.Status.StateCurrent = STOPPED) AND
			(gMM[MC].Admin.Alarm[161].Active OR				//Stop for consecutive rejects
			gMM[MC].Admin.Alarm[169].Active OR				//Machine outfeed jammed
			gMM[MC].Admin.Alarm[172].Active OR				//Bottle stuck in reject area
			gMM[MC].Admin.Alarm[175].Active OR				//Downstream conveyors not ready
			gMM[MC].Admin.Alarm[348].Active OR				//Label check fault
			gMM[MC].Admin.Alarm[351].Active) THEN			//Consecutive rejects from label check
			
			gModules[CONVOUT].Control.Start := FALSE;
		END_IF

		//Initialize conditions
		Trx.AutoAborting	:= FALSE;
		Trx.AutoStopping	:= FALSE;
		Trx.AutoSuspending	:= FALSE;
		Trx.AutoHolding		:= FALSE;
		
		//Suspend condition
		Trx.TotalSuspending 	:= PackML.Admin.TotalAlarm.Suspend OR Trx.AutoSuspending;
		Trx.TotalUnsuspending	:= NOT Trx.TotalSuspending;

		//Hold condition
		Trx.TotalHolding	:= PackML.Admin.TotalAlarm.Hold OR Trx.AutoHolding;

		//Completing condition
		Trx.TotalCompleting	:= PackML.Admin.TotalAlarm.Complete OR
								(PackML.Status.UnitModeCurrent = MODE_AUTO OR PackML.Status.UnitModeCurrent = MODE_JOG) AND
								gHandlingInterface.Command.Complete;
		
		CASE PackML.Status.StateCurrent OF 
			
			ABORTED:			//PackML State 9
				//Operations
				
				//Restart macromodule on request
				IF EDGEPOS(PackML.Command.RemoteInterface.RestartMacro) THEN
					StMacroBoot	:= 0;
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
				gEnableMotion	:= TRUE;
						
				//CLEARING to STOPPED condition
				IF gMotionIsEnabled THEN
					//Operations on exit
					PackML.Command.CmdChangeRequest	:= FALSE;
					
					Trx.ClearStopped := TRUE;
				ELSE
					Trx.ClearStopped := FALSE;
				END_IF				
			
			STOPPED:			//PackML State 2
				//Operations
				CASE PackML.Status.UnitModeCurrent OF
					MODE_AUTO:
						IF NOT gModules[CONVIN].Status.ModuleInMovement AND gModules[CONVIN].Status.Fault THEN
							gModules[CONVIN].Control.PowerOn	:= FALSE;
							gModules[CONVIN].Control.AutoReq	:= FALSE;
						END_IF
						
						IF NOT gModules[CONVOUT].Status.ModuleInMovement AND gModules[CONVOUT].Status.Fault THEN
							gModules[CONVOUT].Control.PowerOn	:= FALSE;
							gModules[CONVOUT].Control.AutoReq	:= FALSE;
						END_IF
					
					MODE_JOG:
						//Power off conveyors
						gModules[CONVIN].Control.PowerOn	:= FALSE;
						gModules[CONVIN].Control.AutoReq	:= FALSE;
						gModules[CONVIN].Control.Start		:= FALSE;
				
						gModules[CONVOUT].Control.PowerOn	:= FALSE;
						gModules[CONVOUT].Control.AutoReq	:= FALSE;
						gModules[CONVOUT].Control.Start		:= FALSE;
					
					MODE_MANUAL:
						//Stop conveyors
						gModules[CONVIN].Control.AutoReq	:= FALSE;
						gModules[CONVIN].Control.Start		:= FALSE;
				
						gModules[CONVOUT].Control.AutoReq	:= FALSE;
						gModules[CONVOUT].Control.Start		:= FALSE;
				
				END_CASE
				
							
				//STOPPED to RESETTING conditions
				IF PackML.Command.CmdChangeRequest AND PackML.Command.CntrlCmd = RESET THEN
					//Operations on exit
					
					Trx.Resetting := TRUE;
				ELSE
					Trx.Resetting := FALSE;
				END_IF			
			
			RESETTING:			//PackML State 15		
				//Operations			
				SyncAct := FALSE;
				
				CASE PackML.Status.UnitModeCurrent OF
					MODE_AUTO, MODE_JOG:
						CASE StResetting OF
							0:
								//Stop automatic cycle in carousel
								gModules[CAROUSEL].Control.AutoReq := FALSE;
								IF gModules[CAROUSEL].Status.Idle OR NOT gModules[CAROUSEL].Status.Powered THEN
									StResetting	:= 10;
								END_IF
						
							10:
								//Power off virtual master
								gModules[VMASTER].Control.PowerOn := FALSE;
								IF NOT gModules[VMASTER].Status.Powered THEN
									StResetting := 20;
								END_IF
							20:
								//Move virtual master in sync with carousel
								VMasterPar.Pos	:= brmfmod(CarouselVal.Pos * (360.0 / (360.0 * HandlingConfig.NumberOfPlates)) * CarouselPar.MasterGearIn / CarouselPar.MasterGearOut, 360);		//Rizzi. 360 = VMasterPeriod, 360 * HandlingConfig.NumberOfPlates = CarouselPeriod
								gModules[VMASTER].Control.FirstHomeReq := TRUE;
								IF gModules[VMASTER].Status.FirstHomeDone THEN
									gModules[VMASTER].Control.FirstHomeReq := FALSE;
									StResetting := 30;
								END_IF
						
							30:
								//Power on all the modules, excluding changeover
								PowerOn		:= TRUE;
								BlockingMod	:= 999;
								FOR i := ModuleBase TO ModuleBase + (ModulesNumMax - 1) DO
									IF gModules[i].Status.InitDone AND NOT gModules[i].Status.Powered AND gModules[i].Type <> MODULE_TYPE_CHANGEOVER THEN
										gModules[i].Control.PowerOn	:= TRUE;
										PowerOn						:= FALSE;
										BlockingMod					:= i;
									END_IF
								END_FOR
					
								IF PowerOn THEN
									StResetting := 35;
								END_IF			
							
							35:
								//Power on changeover modules
								IF PackML.Status.UnitModeCurrent = MODE_AUTO THEN
									PowerOn		:= TRUE;
									BlockingMod	:= 999;
									FOR i := ModuleBase TO ModuleBase + (ModulesNumMax - 1) DO
										IF gModules[i].Status.InitDone AND NOT gModules[i].Status.Powered AND gModules[i].Type = MODULE_TYPE_CHANGEOVER THEN
											gModules[i].Control.PowerOn	:= TRUE;
											PowerOn						:= FALSE;
											BlockingMod					:= i;
										END_IF
									END_FOR
						
									IF PowerOn THEN
										StResetting := 40;
									END_IF
								ELSE
									StResetting := 40;
								END_IF
							
							40:
								IF gModules[IBB].Status.InitDone THEN
									//Execute home with touch probe on IBB
									gModules[IBB].Control.HomeReq	:= NOT gModules[IBB].Status.HomeDone;
									IF gModules[IBB].Status.HomeDone THEN
										StResetting := 41;
									END_IF	
								ELSE
									StResetting := 41;
								END_IF

							41:
								IF gModules[PLATES].Status.InitDone THEN
									//Execute home with touch probe on plates
									gModules[PLATES].Control.HomeReq	:= NOT gModules[PLATES].Status.HomeDone;
									IF gModules[PLATES].Status.HomeDone THEN
										StResetting := 42;
									END_IF	
								ELSE
									StResetting := 44;
								END_IF

							42: IF PlatesVal.CamLoadDone THEN
									//Wait until cam loaded
									StResetting := 44;	
								END_IF
							
							44:
								//Start axis
								gModules[VMASTER].Control.Start		:= TRUE; //Rizzi temporaneo
								gModules[CAROUSEL].Control.Start	:= TRUE;
								gModules[VSTEP].Control.Start		:= TRUE;
								gModules[VDOUBLE].Control.Start		:= TRUE;
								gModules[STAR1IN].Control.Start		:= TRUE;
								gModules[STAR2IN].Control.Start		:= TRUE;
								gModules[STAR1OUT].Control.Start	:= TRUE;
								gModules[STAR2OUT].Control.Start	:= TRUE;
								gModules[PLATES].Control.Start		:= TRUE;
								gModules[BELT].Control.Start		:= TRUE;
								gModules[WORMOUT].Control.Start		:= TRUE;
							
								StResetting	:= 45;
						
							45:
								//Enable automatic cycle on virtual step, if enabled
								IF gModules[VSTEP].Status.InitDone THEN
									gModules[VSTEP].Control.AutoReq := TRUE;
									IF gModules[VSTEP].Status.SyncActive THEN
										StResetting := 50;
									END_IF
								ELSE
									StResetting := 50;
								END_IF
						
							50:
								IF gModules[VDOUBLE].Status.InitDone THEN
									StResetting	:= 55;
								ELSE
									StResetting	:= 70;
								END_IF
							
							55:
								
								//Calculate virtual double possible position
								DoubleS1	:= brmfmod(720+(CarouselVal.Pos -   0) / VDoublePar.MasterGearIn, 360);		//360 = Virtual double axis period
								DoubleS2	:= brmfmod(720+(CarouselVal.Pos - 360) / VDoublePar.MasterGearIn, 360);		//360 = Virtual double axis period
								DoubleS3	:= brmfmod(720+(CarouselVal.Pos - 720) / VDoublePar.MasterGearIn, 360);		//360 = Virtual double axis period
								
								DeltaTmp	:= ABS(DoubleS1 - VDoubleVal.Pos);
								DeltaS1		:= MIN(DeltaTmp, ABS(DeltaTmp - 360));			//360 = Virtual double axis period
								
								DeltaTmp	:= ABS(DoubleS2 - VDoubleVal.Pos);
								DeltaS2		:= MIN(DeltaTmp, ABS(DeltaTmp - 360));			//360 = Virtual double axis period
								
								DeltaTmp	:= ABS(DoubleS3 - VDoubleVal.Pos);
								DeltaS3		:= MIN(DeltaTmp, ABS(DeltaTmp - 360));			//360 = Virtual double axis period
								
								//Select virtual double position
								IF (gNumberOfPlates MOD VDoublePar.MasterGearIn) = 0 THEN
									VDoublePar.Pos	:= DoubleS1;
	
								ELSIF VDoublePar.MasterGearIn = 2 THEN
									//Dual aggregate
									IF DeltaS1 <= DeltaS2 THEN
										VDoublePar.Pos	:= DoubleS1;
									ELSE
										VDoublePar.Pos	:= DoubleS2;
									END_IF
	
								ELSIF VDoublePar.MasterGearIn = 3 THEN
									//Triple aggregate
									IF DeltaS1 <= DeltaS2 THEN
										IF DeltaS1 <= DeltaS3 THEN
											VDoublePar.Pos	:= DoubleS1;
										ELSE
											VDoublePar.Pos	:= DoubleS3;
										END_IF
									ELSIF DeltaS2 <= DeltaS3 THEN
										VDoublePar.Pos	:= DoubleS2;
									ELSE
										VDoublePar.Pos	:= DoubleS3;
									END_IF
								ELSE
									//Error
									VDoublePar.Pos	:= DoubleS1;
								END_IF
								
								//Stop automatic cycle in virtual double
								gModules[VDOUBLE].Control.AutoReq := FALSE;
								IF gModules[VDOUBLE].Status.Idle THEN
									StResetting	:= 60;
								END_IF
								
							60:
								//Move virtual double to correct position
								gModules[VDOUBLE].Control.PosReq := TRUE;
								IF gModules[VDOUBLE].Status.PosDone THEN
									gModules[VDOUBLE].Control.PosReq := FALSE;
									StResetting	:= 65;
								END_IF
								
							65:
								//Enable automatic cycle on virtual double, if enabled
								gModules[VDOUBLE].Control.AutoReq := TRUE;
								IF gModules[VDOUBLE].Status.SyncActive THEN
									StResetting := 70;
								END_IF
						
							70:
								//Enable automatic cycle on the other modules
								FOR i := ModuleBase TO ModuleBase + (ModulesNumMax - 1) DO
									IF gModules[i].Status.Idle AND (i <> VMASTER) AND gModules[i].Type <> MODULE_TYPE_CHANGEOVER THEN
										gModules[i].Control.AutoReq := TRUE;
									END_IF
								END_FOR
						
								StResetting := 75;
						
							75:
								//Wait for all the other modules to be in sync
								SyncAct := TRUE;
								BlockingMod	:= 999;
								FOR i := ModuleBase TO ModuleBase + (ModulesNumMax - 1) DO
									IF gModules[i].Status.AutoActive THEN
										SyncAct := SyncAct AND gModules[i].Status.SyncActive;
										IF NOT gModules[i].Status.SyncActive THEN
											BlockingMod	:= i;
										END_IF
									END_IF
								END_FOR
						
						END_CASE
					
					//End AUTO
					//JOG:
					
					MODE_MANUAL:
						CASE StResetting OF
							0:
								//Stop automatic cycle on all modules
								AutoOff		:= TRUE;
								BlockingMod	:= 999;
								FOR i := ModuleBase TO ModuleBase + (ModulesNumMax - 1) DO
									//Filter out not powered on modules
									IF gModules[i].Status.Powered THEN
										gModules[i].Control.AutoReq	:= FALSE;
						
										//Check if the the module is in idle
										IF NOT gModules[i].Status.Idle THEN
											AutoOff		:= FALSE;
											BlockingMod	:= i;
										END_IF											
									END_IF
								END_FOR
						
								IF AutoOff THEN
									StResetting	:= 10;
								END_IF
						
							10:
								//Power on all the modules
								PowerOn		:= TRUE;
								BlockingMod	:= 999;
								FOR i := ModuleBase TO ModuleBase + (ModulesNumMax - 1) DO
									IF gModules[i].Status.InitDone AND NOT gModules[i].Status.Powered THEN
										gModules[i].Control.PowerOn	:= TRUE;
										PowerOn						:= FALSE;
										BlockingMod					:= i;
									END_IF
								END_FOR
					
								IF PowerOn THEN
									StResetting := 20;
								END_IF	
							
							20:
								IF gModules[IBB].Status.InitDone THEN
									//Execute home with touch probe on IBB
									gModules[IBB].Control.HomeReq	:= NOT gModules[IBB].Status.HomeDone;
									IF gModules[IBB].Status.HomeDone THEN
										StResetting := 21;
									END_IF	
								ELSE
									StResetting := 21;
								END_IF

							21:
								IF gModules[PLATES].Status.InitDone THEN
									//Execute home with touch probe on motorized plates
									gModules[PLATES].Control.HomeReq	:= NOT gModules[PLATES].Status.HomeDone;
									IF gModules[PLATES].Status.HomeDone THEN
										StResetting := 30;
									END_IF	
								ELSE
									StResetting := 30;
								END_IF
							
							30:
								SyncAct := TRUE;
						END_CASE
					
				END_CASE
				
			
				//RESETTING to IDLE condition
				IF SyncAct THEN
					//Operations on exit
					
					
					Trx.Idle := TRUE;
				ELSE
					Trx.Idle := FALSE;
				END_IF
						
			IDLE:			//PackML State 4
				//Operations
			
				//IDLE to STARTING condition
				IF PackML.Command.CmdChangeRequest AND PackML.Command.CntrlCmd = START THEN
					//Operations on exit
					
					
					Trx.Starting := TRUE;
				ELSE
					Trx.Starting := FALSE;
				END_IF
						
			STARTING:			//PackML State 3	
				//Operations

				//Start conveyors if they are still stopped
				IF gModules[CONVIN].Status.SyncActive THEN
					gModules[CONVIN].Control.Start := TRUE;
				END_IF

				IF gModules[CONVOUT].Status.SyncActive THEN
					gModules[CONVOUT].Control.Start := TRUE;
				END_IF
				
				//STARTING to EXECUTE condition
				IF (NOT gModules[CONVIN].Status.InitDone OR gModules[CONVIN].Status.SyncActive AND ConvInVal.AtReference) AND
					(NOT gModules[CONVOUT].Status.InitDone OR gModules[CONVOUT].Status.SyncActive AND ConvOutVal.AtReference) THEN
					//Operations on exit
					
					Trx.Execute := TRUE;
				ELSE
					Trx.Execute := FALSE;
				END_IF
						
			EXECUTE:			//PackML State 6	
				//Operations			
				CASE PackML.Status.UnitModeCurrent OF
					
					MODE_AUTO:
						gModules[VMASTER].Control.JogReq := TRUE;
					
					MODE_JOG:
						gModules[VMASTER].Control.JogReq := gJogCmd;
					
					MODE_MANUAL:
				
				END_CASE
				
				//EXECUTE to HOLDING condition
				IF (PackML.Command.CmdChangeRequest AND PackML.Command.CntrlCmd = HOLD) OR Trx.TotalHolding THEN
					Trx.Holding := TRUE;
				ELSE
					Trx.Holding := FALSE;
				END_IF
				
				//EXECUTE to SUSPENDING condition		
				IF (PackML.Command.CmdChangeRequest AND PackML.Command.CntrlCmd = SUSPEND) OR Trx.TotalSuspending THEN
					Trx.Suspending := TRUE;
				ELSE
					Trx.Suspending := FALSE;
				END_IF
			
				//EXECUTE to COMPLETE condition
				IF Trx.TotalCompleting THEN
					Trx.Completing := TRUE;
				ELSE
					Trx.Completing := FALSE;
				END_IF
			
			HOLDING:			//PackML State 10 
				//Operations

				//HOLDING to HELD condition
				IF gMachineEmpty OR gMachineStopped OR NOT Trx.TotalHolding OR Trx.TotalCompleting THEN
					//Operations on exit
					
					PackML.Command.CmdChangeRequest	:= FALSE;
					Trx.Held 						:= TRUE;
				ELSE
					Trx.Held 						:= FALSE;
				END_IF
				
			HELD:			//PackML State 11
				//Operations
				//HELD to UNHOLDING condition			
				IF (PackML.Command.CntrlCmd = UNHOLD AND PackML.Command.CmdChangeRequest) OR 
					NOT Trx.TotalHolding OR Trx.TotalCompleting THEN
					
					//Operations on exit
					
					Trx.Unholding := TRUE;
				ELSE
					Trx.Unholding := FALSE;
				END_IF
			
			UNHOLDING:			//PackML State 12
				//Operations
				
				//Start conveyors
				IF gModules[CONVIN].Status.SyncActive THEN
					gModules[CONVIN].Control.Start := TRUE;
				END_IF
				
				IF gModules[CONVOUT].Status.SyncActive THEN
					gModules[CONVOUT].Control.Start := TRUE;
				END_IF

				//UNHOLDING to EXECUTE condition
				IF gShiftBottle[1] OR Trx.TotalHolding OR Trx.TotalSuspending OR Trx.TotalCompleting THEN
					//Operations on exit
					
					PackML.Command.CmdChangeRequest	:= FALSE;
					Trx.UnholdExe := TRUE;
				ELSE
					Trx.UnholdExe := FALSE;
				END_IF
			
			SUSPENDING:			//PackML State 13
				//Operations
				IF gMachineEmpty OR gMachineStopped OR NOT Trx.TotalSuspending OR Trx.TotalCompleting THEN
					//Operations on exit
					
					PackML.Command.CmdChangeRequest	:= FALSE;
					Trx.Suspended := TRUE;
				ELSE
					Trx.Suspended := FALSE;
				END_IF
			
			SUSPENDED:			//PackML State 5
				//Operations

				//SUSPENDED to UNSUSPENDING condition
				IF (PackML.Command.CmdChangeRequest AND PackML.Command.CntrlCmd = UNSUSPEND) 
					OR Trx.TotalUnsuspending OR Trx.TotalCompleting THEN
					//Operations on exit
					
					Trx.Unsuspending := TRUE;
				ELSE
					Trx.Unsuspending := FALSE;
				END_IF
			
			UNSUSPENDING:			//PackML State 14
				//Operations

				//UNSUSPENDING to EXECUTE condition
				IF gShiftBottle[1] OR Trx.TotalHolding OR (Trx.TotalSuspending AND NOT Trx.TotalUnsuspending) OR Trx.TotalCompleting THEN
					//Operations on exit
					
					Trx.UnsuspendExe := TRUE;
				ELSE
					Trx.UnsuspendExe := FALSE;
				END_IF
			
			COMPLETING:			//PackML State 16
				//Operations		
				CASE PackML.Status.UnitModeCurrent OF
					MODE_AUTO, MODE_JOG:
						CASE StCompleting OF
							0:
								IF NOT gModules[VMASTER].Status.ModuleInMovement THEN
									StCompleting	:= 100;
								ELSE
									StCompleting	:= 10;
								END_IF
							
							10:
								//Move until empty
								IF gMachineEmpty THEN
									StCompleting	:= 100;
								END_IF
				
							100:
								//Stop virtual master
								gModules[VMASTER].Control.JogReq		:= FALSE;
								VMasterPar.InPhaseStop					:= FALSE; //rIZZI
							
						END_CASE
						
						//COMPLETING to COMPLETE condition
						IF NOT gModules[VMASTER].Status.JogActive AND NOT gModules[VMASTER].Status.ModuleInMovement THEN
							//Operations on exit
							
							Trx.Complete := TRUE;
						ELSE
							Trx.Complete := FALSE;
						END_IF
						
					//END MODE_AUTO
					
					MODE_MANUAL:
					
						//COMPLETING to COMPLETE condition
						IF TRUE THEN
							//Operations on exit
							
							Trx.Complete := TRUE;
						ELSE
							Trx.Complete := FALSE;
						END_IF
					//End MODE_MANUAL
				END_CASE
			
			COMPLETE:			//PackML State 17
				//Operations
						
				//COMPLETE to RESETTING condition
				IF PackML.Command.CmdChangeRequest AND PackML.Command.CntrlCmd = RESET THEN
					//Operations on exit
					
					Trx.CompReset := TRUE;
				ELSE
					Trx.CompReset := FALSE;
				END_IF
			
			ABORTING:			//PackML State 8
				//Operations
				AutoOff			:= FALSE;
				TON_Aborting.IN	:= TRUE;

				CASE StAborting OF
					0:
						//Stop virtual master
						gModules[VMASTER].Control.JogReq			:= FALSE;
						StAborting	:= 100;
						
					100:
						//Wait for the virtual master to be stand still
						IF (NOT gModules[VMASTER].Status.JogActive AND NOT gModules[VMASTER].Status.AutoActive) OR TON_Aborting.Q THEN
							StAborting	:= 110;
						END_IF
						
					110:
						//Bring all modules to poweroff
						PowerOff := TRUE;
						BlockingMod	:= 999;
						FOR i := ModuleBase TO ModuleBase + (ModulesNumMax - 1) DO
							//Filter out disabled modules
							IF gModules[i].Status.InitDone THEN
								//Reset all commands
								gModules[i].Control.AutoReq			:= FALSE;
								gModules[i].Control.JogReq			:= FALSE;
								gModules[i].Control.HomeReq			:= FALSE;
								gModules[i].Control.PosReq			:= FALSE;
								gModules[i].Control.FirstHomeReq	:= FALSE;
			
								//Remove power on command
								IF gModules[i].Status.Idle OR gModules[i].Status.Fault OR NOT gModules[i].Status.Powered THEN
									gModules[i].Control.PowerOn		:= FALSE;
								END_IF
								
								//Check if the power is off
								IF gModules[i].Status.Powered THEN
									PowerOff	:= FALSE;
									BlockingMod	:= i;
								END_IF											
							END_IF
						END_FOR
					
						IF PowerOff THEN
							//Disable motion
							gEnableMotion	:= FALSE;
							StAborting 		:= 120;
						END_IF
					
					120:
						//Wait for motion to be in safe condition
						IF gMotionIsSafe THEN
							AutoOff	:= TRUE;
						END_IF
					
				END_CASE
				
				//ABORTING to ABORTED condition
				IF AutoOff THEN
					//Operations on exit					
					TON_Aborting.IN	:= FALSE;
					
					Trx.Aborted := TRUE;
				ELSE
					Trx.Aborted := FALSE;
				END_IF

				TON_Aborting(PT := T#4s);										//Timeout for aborting
			
			STOPPING:			//PackML State 7
				//Operations

				CASE PackML.Status.UnitModeCurrent OF
					MODE_AUTO, MODE_JOG:
						//Stop virtual master
						gModules[VMASTER].Control.JogReq			:= FALSE;

						//STOPPING to STOPPED condition
						AutoOff		:= TRUE;
						BlockingMod	:= 999;

						IF NOT gModules[VMASTER].Status.JogActive AND NOT gModules[VMASTER].Status.AutoActive THEN
							//Operations on exit
							gModules[VMASTER].Control.FirstHomeReq	:= FALSE;
							gModules[IBB].Control.HomeReq			:= FALSE;
							gModules[PLATES].Control.HomeReq		:= FALSE;
							gModules[VDOUBLE].Control.PosReq		:= FALSE;
							AutoOff := TRUE;
						ELSE
							AutoOff := FALSE;
						END_IF
						
						//Bring changeover modules to poweroff
						FOR i := ModuleBase TO ModuleBase + (ModulesNumMax - 1) DO
							IF gModules[i].Status.InitDone AND gModules[i].Type = MODULE_TYPE_CHANGEOVER THEN
								//Remove power on command
								gModules[i].Control.AutoReq			:= FALSE;
								gModules[i].Control.JogReq			:= FALSE;
								gModules[i].Control.PosReq			:= FALSE;
								IF gModules[i].Status.Idle OR gModules[i].Status.Fault OR NOT gModules[i].Status.Powered THEN
									gModules[i].Control.PowerOn		:= FALSE;
								END_IF
									
								//Check if the power is off
								IF gModules[i].Status.Powered THEN
									AutoOff		:= FALSE;
									BlockingMod	:= i;
								END_IF
							END_IF
						END_FOR
					
						//STOPPING to STOPPED condition
						IF AutoOff THEN
							//Operations on exit
							
							Trx.Stopped := TRUE;
						ELSE
							Trx.Stopped := FALSE;
						END_IF
					//END MODE_AUTO
					
					MODE_MANUAL:
						//Reset commands on every module
						AutoOff		:= TRUE;
						BlockingMod	:= 999;
						FOR i := ModuleBase TO ModuleBase + (ModulesNumMax - 1) DO
							//Filter out disabled modules
							IF gModules[i].Status.InitDone THEN
								//Reset commands
								gModules[i].Control.AutoReq	:= FALSE;
								gModules[i].Control.JogReq	:= FALSE;
								gModules[i].Control.HomeReq	:= FALSE;
								gModules[i].Control.PosReq	:= FALSE;
		
								//Check if the module is idle
								IF NOT gModules[i].Status.Idle AND NOT gModules[i].Status.Fault AND gModules[i].Status.Powered THEN
									AutoOff		:= FALSE;
									BlockingMod	:= i;
								END_IF											
							END_IF
							
							//Bring changeover modules to poweroff
							IF gModules[i].Status.InitDone AND gModules[i].Type = MODULE_TYPE_CHANGEOVER THEN
								//Remove power on command
								IF gModules[i].Status.Idle OR gModules[i].Status.Fault OR NOT gModules[i].Status.Powered THEN
									gModules[i].Control.PowerOn		:= FALSE;
								END_IF
								
								//Check if the power is off
								IF gModules[i].Status.Powered THEN
									AutoOff		:= FALSE;
									BlockingMod	:= i;
								END_IF
							
							END_IF
						END_FOR
					
						//STOPPING to STOPPED condition
						IF AutoOff THEN
							//Operations on exit
							
							Trx.Stopped := TRUE;
						ELSE
							Trx.Stopped := FALSE;
						END_IF
					//End MODE_MANUAL
				END_CASE
	
		END_CASE

	END_IF
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Bypass mode
	//
	
	CASE StBypass OF
		0:
			IF PackML.Status.StateCurrent = ABORTED THEN
				IF BypassReq AND NOT BypassMode THEN
					//Enable bypass
					BypassMode	:= TRUE;
					StBypass	:= 100;
				ELSIF NOT BypassReq AND BypassMode THEN
					//Disable bypass
					BypassMode	:= FALSE;
					StBypass	:= 200;
				END_IF
			END_IF
		
		100:
			IF BypassReady THEN
				StBypass := 110;
			END_IF
		
		110:
			//Enable bypass mode
			
			//Turn off disabled modules
			BypassTemp			:= FALSE;
			BypassBlockingMod	:= 999;
			FOR i := ModuleBase TO ModuleBase + (ModulesNumMax - 1) DO
				IF NOT gModules[i].Enable THEN
					gModules[i].Control.InitClear := gModules[i].Status.InitDone;
					BypassTemp := BypassTemp OR gModules[i].Status.InitDone;
					IF gModules[i].Status.InitDone THEN
						BypassBlockingMod := i;
					END_IF
				END_IF
			END_FOR

			IF NOT BypassTemp THEN
				StBypass	:= 120;
			END_IF
		
		120:
			StBypass	:= 0;
			
		200:
			IF NOT BypassReady THEN
				StBypass := 210;
			END_IF
			
		210:
			//Disable bypass mode

			//Enable carousel, if needed
			gModules[CAROUSEL].Control.Enable := NOT gModules[CAROUSEL].Status.InitDone;
			IF gModules[CAROUSEL].Status.InitDone THEN
				StBypass	:= 220;
			END_IF
		
		220:
			//Disable bypass mode
			
			//Enable modules
			BypassTemp			:= TRUE;
			BypassBlockingMod	:= 999;
			FOR i := ModuleBase TO ModuleBase + (ModulesNumMax - 1) DO
				IF gModules[i].Enable AND gModules[i].Status.BootModuleOk THEN
					gModules[i].Control.Enable := NOT gModules[i].Status.InitDone;
					BypassTemp := BypassTemp AND gModules[i].Status.InitDone;
					IF NOT gModules[i].Status.InitDone THEN
						BypassBlockingMod := i;
					END_IF
				END_IF
			END_FOR

			IF BypassTemp THEN
				StBypass := 230;
			END_IF
		
		230:
			StBypass	:= 0;
		
	END_CASE
	
END_ACTION
