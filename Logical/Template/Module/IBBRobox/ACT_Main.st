(********************************************************************
 * COPYRIGHT -- Sidel
 ********************************************************************
 * Program: IBBRobox
 * File: ACT_Main.st
 ********************************************************************
 * Main logic OF IBB linear motor with Robox
 ********************************************************************) 

ACTION ACT_Main: 
	//Appunti
	
	//Se supera la master safe degree, lui abortisce. Se abortisco, i tre bit di ok, full, empty sono a zero

	//Load Parameters in all the motors
	//RoboxOut.MskReqLoadPar := MaskAllMotors;		//solo per il first commissioning
	//Sul fronte di salita, alzo il pending di tutti.
	//Poi internalente serializza le operazioni e le mette in run una per volta
	//Quando termina: done c'è sempre. Nel caso anche error
	//

	//RoboxOut.MskConsPow := 0;	//Consenso ad andare in potenza. Metto a zero per togliere potenza
	//RoboxOut.MskReqPow  := 0;	//Dai potenza. Guarda il fronte di salita
	//RoboxOut.MskInStop  := 0;	//Con InStop pari a zero torno in Idle. Quindi per uscire da Idle devo avere InStop pari ad uno
	//MaskInAlarm -> non è in coppia ed è in allarme. 
	//MisPower - asse fuori coppia
	//Idle	- fermo a velocità zero
	//Homing - sto facendo l'homing
	//Manuale - pronto per il jog
	//Positioning - sto facendo il posizionamento a inizio ciclo
	//Automatico - sono in automatico
	//HomingOk - ho l'homing sull'asse
	//MskEnaCyc per disabilitare in automatico alcune teste. 1 abilitato. Viene valutato all'inizio di ogni ciclo
	//MskForceCyc: Quando robox è in auto, gli posso forzare un ciclo di lavoro, senza che lui abbia bisogno del master in rotazione
	//MskInPos : sono in automatico e lei ha finito la fase di positioning. Significa che sono fermo sul punto di inizio ciclo
	//MaskReqMan -> lo mando in manuale
	//MaskInMan -> è in manuale
	//MaskJogM o P -> jog positivo o negativo. Level sensitive. Si ferma quando abbassi il comando e torna in manuale
	//MaskStartManPos -> move absolute a PosManLin. Ti fermo solo con InStop
	//MskPresAx: non esiste piu
	//MskBotInv ... Alla fine mi dice se è andato bene, se la bottiglia è vuota, se la bottiglia è piena
	//Quei valori rimangono validi fino all'inizio del nuovo ciclo: quindi basta che uso il MaskInPos per valutarlo
	//MskInvBadConsec: quell'asse ha fatto almeno 2 inversioni consecutive sbagliate. Per abbassare il flag, devo mandare il reset allarmi. 

	//Quando sto facendo l'inversione, campiono la massima forza che sto usando
	//Durante la fine del secondo controllo, vado a vedere se questa forza è
	//Superiore a CheckForceLimitHi allora bottiglia piena
	//Inferiore a CheckForceLimitLo allora bottiglia vuota
	
	//PosCheckLin è maggiore di > hig > low
	//Durante il check, se sono < high e > low allora c'è la bottiglia ed è good
	//Se < lo, inversione bad
	//Se > high, bad.
	//		Se > high ma < PosCheclLin - CheckPosNoBottleThreshold, allora incremento il bottle fault
	//		Altrimenti, non c'è la bottiglia.			

	//Lanciamo l'home a due per volta
	//Non devo aspettare che ci sia l'home ok prima di passare ai successivi. Basta che aspetto due secondi
	//TBD
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Direct parameters
	//
	//Apply new parameters
	RoboxOut.SystemCW.RBX_BACK_MOVE := Parameters.BackMoveCond;		//Back move condition
	
	//Inversion
	RoboxOut.MstDegree1			:= Parameters.MstDegree1;
	RoboxOut.PosInvLin			:= Parameters.PosInvLin;
	RoboxOut.SpeInvLin			:= Parameters.SpeInvLin;
	RoboxOut.AccDecInvLin		:= Parameters.AccDecInvLin;
	RoboxOut.TO_EndInvMove		:= Parameters.TO_EndInvMove;
	RoboxOut.ForceNominal		:= Parameters.ForceNominal;
	RoboxOut.PosBackLin			:= Parameters.PosBackLin;
	RoboxOut.MstDegree1Down		:= Parameters.MstDegree1Down;
	
	//Check
	RoboxOut.MstDegree2			:= Parameters.MstDegree2;
	RoboxOut.PosCheckLin		:= Parameters.PosCheckLin;
	RoboxOut.SpeCheckLin		:= Parameters.SpeCheckLin;
	RoboxOut.AccDecCheckLin		:= Parameters.AccDecCheckLin;
	RoboxOut.MstDegreeSafe		:= Parameters.MstDegreeSafe;
	RoboxOut.ForceLimit 		:= Parameters.ForceLimit;
	
	RoboxOut.CheckPosLimitLo	:= Parameters.CheckPosLimitLo;
	RoboxOut.CheckPosLimitHi	:= Parameters.CheckPosLimitHi;
	RoboxOut.CheckForceLimitLo	:= Parameters.CheckForceLimitLo;
	RoboxOut.CheckForceLimitHi	:= Parameters.CheckForceLimitHi;
	
	RoboxOut.SelHead			:= Parameters.SelHead;
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Command
	//

	CASE StControl OF
		0:
			//Ignore some paramters during startup
			RoboxOut.SystemCW.RBX_IGNORE_PAR := TRUE;
			
			//Wait for Robox system to be ready
			IF RoboxIn.SystemSW.RBX_ROBOX_READY THEN
				StControl := 10;
			END_IF
		
		10:
			//Send reset command at beginning
			TON_ResetInit.IN		:= TRUE;
			IF TON_ResetInit.Q THEN
				TON_ResetInit.IN	:= FALSE;
				StControl := 100;
			END_IF

		100:
			StControl		:= 200;

		//Home axis		
		200:
			StHome			:= 0;
			StControl		:= 210;

		210:
			CASE StHome OF
				0:	
					//Clear master position
					RoboxOut.SystemCW.RBX_CLEAR_HOME_OK := TRUE; 		
				
					//If master position is not defined
					IF NOT RoboxIn.SystemSW.RBX_MASTER_POSITION_OK THEN
						RoboxOut.SystemCW.RBX_CLEAR_HOME_OK	:= FALSE; 
						StHome := 10;
					END_IF

				10:
					//Set master position				
					RoboxOut.MstPos	:= REAL_TO_INT(Parameters.MasterPos);
					RoboxOut.SystemCW.RBX_SET_MASTER_POSITION := TRUE;
			
					//Wait for master position to be ok
					IF RoboxIn.SystemSW.RBX_MASTER_POSITION_OK THEN
						RoboxOut.SystemCW.RBX_SET_MASTER_POSITION 	:= FALSE;
						StHome	:= 20;
					END_IF
					
				20:
					//Nop
				ELSE
				//Big error
			END_CASE;
		
			IF TON_HomeMaster.Q AND gModules[ModNum].Status.Fault THEN
				//Error during home procedure
				RoboxOut.SystemCW.RBX_CLEAR_HOME_OK			:= FALSE; 
				RoboxOut.SystemCW.RBX_SET_MASTER_POSITION 	:= FALSE;
				StControl	:= 220;
				
			ELSIF RoboxIn.SystemSW.RBX_MASTER_POSITION_OK THEN
				//Home done
				StControl	:= 220;
			END_IF
		
		220:
			gModules[ModNum].Status.InitDone := TRUE;
			StControl	:= 300;

		//Power off
		300:
			//Power off the axis
			RoboxOut.MskConsPow	:= 0;
			RoboxOut.MskReqPow	:= 0;	
			
			//Power off PSU
			IF ((RoboxIn.MskMisPow AND MaskAllMotors) = MaskAllMotors) OR NOT (soPSUSafeCh1 AND soPSUSafeCh2) THEN
				doPSUEnable	:= FALSE;
			END_IF
			
			//Wait for init clear or power on
			IF gModules[ModNum].Control.InitClear THEN
				RestartMode	:= RESTART_COMPLETE;
				StControl	:= 600;											//Restart module
				
			ELSIF gModules[ModNum].Status.Fault THEN
				StControl 	:= 9300;										//Error
				
			ELSIF Values.NeedRestart THEN
				RestartMode	:= RESTART_POWER_LOSS;
				StControl	:= 600;											//Reinitialize module
				
			ELSIF gModules[ModNum].Control.PowerOn THEN
				StControl	:= 390;											//Power on the axis
				
			ELSIF gModules[ModNum].Control.FirstHomeReq THEN
				StHome		:= 0;
				StControl	:= 500;											//First home

			ELSIF Parameters.LoadParam <> 0 THEN
				StControl	:= 700;											//Load parameters
		
			END_IF
		
		//Wait for PSU to be on
		390:
			IF soPSUSafeCh1 AND soPSUSafeCh2 THEN
				doPSUEnable	:= TRUE;
			END_IF
		
			IF NOT gModules[ModNum].Control.PowerOn THEN
				StControl := 300;
			ELSIF diPSUReady THEN
				StControl	:= 395;
			ELSIF gModules[ModNum].Status.Fault THEN
				StControl := 9300;											//Error
			END_IF
			
		//Wait for axis to be powered	
		395:
			RoboxOut.MskConsPow	:= MaskAllMotors;
			RoboxOut.MskReqPow	:= MaskAllMotors;

			IF NOT gModules[ModNum].Control.PowerOn THEN
				StControl := 300;											//Go back to poweroff
			ELSIF gModules[ModNum].Status.Powered THEN
				RoboxOut.MskReqPow :=  0; 									//Request to false
				StControl := 400;											//Go to idle
			ELSIF gModules[ModNum].Status.Fault THEN
				StControl := 9300;											//Error
			END_IF
		
		//Idle
		400:		
			//Stop the axis
			RoboxOut.MskInStop		:= 0;

			IF NOT gModules[ModNum].Control.PowerOn THEN
				StControl := 300;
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
		
		//First home
		500:
			CASE StHome OF
				0:	
					//Clear master position
					RoboxOut.SystemCW.RBX_CLEAR_HOME_OK := TRUE; 		
				
					//If master position is not defined
					IF NOT RoboxIn.SystemSW.RBX_MASTER_POSITION_OK THEN
						RoboxOut.SystemCW.RBX_CLEAR_HOME_OK	:= FALSE; 
						StHome := 10;
					END_IF

				10:
					//Set master position				
					RoboxOut.MstPos	:= REAL_TO_INT(Parameters.MasterPos);
					RoboxOut.SystemCW.RBX_SET_MASTER_POSITION := TRUE;
			
					//Wait for master position to be ok
					IF RoboxIn.SystemSW.RBX_MASTER_POSITION_OK THEN
						RoboxOut.SystemCW.RBX_SET_MASTER_POSITION 	:= FALSE;
						StHome := 20;
					END_IF
					
				20:
					gModules[ModNum].Status.FirstHomeDone := TRUE;
				
				ELSE
				//Big error
			END_CASE;

			//First home done
			IF NOT gModules[ModNum].Control.FirstHomeReq THEN
				gModules[ModNum].Status.FirstHomeDone 		:= FALSE;
				RoboxOut.SystemCW.RBX_CLEAR_HOME_OK			:= FALSE;	//Reset command 
				RoboxOut.SystemCW.RBX_SET_MASTER_POSITION 	:= FALSE;	//Reset command
				StControl := 300;										//Go to power off
			END_IF

			IF gModules[ModNum].Status.Fault THEN
				StControl := 9500;										//Error during first home
			END_IF
		
		//Restart module
		600:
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

		//Download parameters to drive
		700:
			IF Parameters.LoadParam <> 0 THEN
				RoboxOut.MskReqLoadPar	:= Parameters.LoadParam AND MaskAllMotors;
			ELSE
				RoboxOut.MskReqLoadPar	:= 0;								//Disable parameters download
	
				IF RoboxIn.MskLoadDone <> 0 AND (RoboxIn.MskLoadPending OR RoboxIn.MskLoadRun) = 0 THEN 
					StControl			:= 300;								//Go to power off
				END_IF
			END_IF;
				
			IF gModules[ModNum].Status.Fault THEN
				StControl := 9700;											//Error during parameters download
			END_IF
		
		//Positioning
		1100:
			IF NOT gModules[ModNum].Control.PosReq THEN
				StControl := 400;											//Go to idle
			END_IF

			IF gModules[ModNum].Status.Fault THEN
				StControl := 9610;											//Error during move absolute
			END_IF

		//Automatic cycle
		1200:
			//Check if the home and/or the master is required
			IF NOT gModules[ModNum].Status.HomeDone THEN
				HomeRequired	:= TRUE;
			ELSIF NOT Values.IsReferenced THEN 
				MasterRequired	:= TRUE;	
			
			ELSIF gModules[ModNum].Control.AutoReq THEN
				CASE StAuto OF
					0:
						//Select mode
						RoboxOut.SystemCW.RBX_SEL_AUTO	:= Parameters.SelAuto;

						//Allow all parameters
						RoboxOut.SystemCW.RBX_IGNORE_PAR := FALSE;
						
						//Request automatic cycle
						RoboxOut.MskInStop				:= MaskAllMotors;
						RoboxOut.MskReqAuto 			:= MaskAllMotors;
						RoboxOut.MskEnaCyc				:= MaskAllMotors;
					
						//Wait for automatic cycle to be active
						IF RoboxIn.MskAuto = MaskAllMotors THEN
							RoboxOut.MskReqAuto 	:= 0;
							StAuto	:= 10;
						END_IF
					
					10:
						//Automatic cycle active

						//If mode change request
						IF RoboxOut.SystemCW.RBX_SEL_AUTO <> Parameters.SelAuto THEN
							RoboxOut.SystemCW.RBX_IGNORE_PAR	:= TRUE;	//Disable some parameters during transition
							RoboxOut.MskInStop					:= 0;		//Disable automatic cycle and go back to idle

							IF RoboxIn.MskIdle = MaskAllMotors THEN
								StAuto							:= 0;
							END_IF
						END_IF
					
				END_CASE;
			ELSE
				RoboxOut.MskReqAuto 	:= 0;							//Disable automatic cycle request
				RoboxOut.MskInStop		:= 0;							//Disable automatic cycle and go back to idle

				IF RoboxIn.MskIdle = MaskAllMotors THEN
					StControl			:= 400;							//Go to idle
				END_IF
				
			END_IF;
			
			IF gModules[ModNum].Status.Fault THEN
				StControl := 9620;										//Error during automatic cycle
			END_IF
		
			
		//Home with touch probe
		1300:
			IF gModules[ModNum].Control.HomeReq THEN
				CASE StHome OF
					0:
						//Remove power
						RoboxOut.MskConsPow		:= 0;
						RoboxOut.MskReqPow		:= 0;
						IF (RoboxIn.MskMisPow AND MaskAllMotors) = MaskAllMotors THEN
							RoboxOut.MskResetHome := MaskAllMotors; 			//Reset home
							StHome := 10;
						END_IF

					10:
						//Wait for home to be clear
						IF (RoboxIn.MskHomeOK AND MaskAllMotors) = 0 THEN
							RoboxOut.MskResetHome 	:= 0;
							
							//Turn on axis
							RoboxOut.MskConsPow := MaskAllMotors;
							RoboxOut.MskInStop 	:= MaskAllMotors;
							RoboxOut.MskReqPow 	:= MaskAllMotors;
							StHome := 20;
						END_IF
					
					20:
						//Wait for axis to be idle
						IF (RoboxIn.MskIdle AND MaskAllMotors) = MaskAllMotors THEN
							MaskHome	:= MaskHomeSeed AND MaskAllMotors;
							StHome := 30;
						END_IF
						
					30:
						//Send command request home
						RoboxOut.MskReqHome := MaskHome;
						
						//Wait for command to be executed
						IF (RoboxIn.MskHome AND MaskHome) = MaskHome THEN
							TON_Home.IN	:= TRUE;
							StHome := 35;
						END_IF
			
					35:
						//Wait for delay between consecutive commands
						IF TON_Home.Q THEN
							TON_Home.IN	:= FALSE;
							StHome := 40;
						END_IF
					
					40:
						// Modification of the mask and check if all home is done
						MaskHome	:= SHL(MaskHome, HomeNumber) AND MaskAllMotors;
						IF MaskHome = 0 THEN
							//No more axis left
							StHome := 100;
						ELSE
							//Repeat cycle for next axis
							StHome := 30;	
						END_IF
					
					100:
						//Nop
						
				END_CASE;
				
			ELSE
				//Reset all commands
				RoboxOut.MskReqPow		:= 0;
				RoboxOut.MskReqHome		:= 0;
				RoboxOut.MskResetHome	:= 0;
				
				RoboxOut.MskInStop		:= 0;								//Disable homing cycle and go back to idle

				IF NOT gModules[ModNum].Status.Powered THEN
					StControl			:= 300;								//Go to poweroff
				ELSIF RoboxIn.MskIdle = MaskAllMotors THEN
					StControl			:= 400;								//Go to idle
				END_IF	
			END_IF
				
			IF gModules[ModNum].Status.Fault THEN
				StControl 	:= 9630;										//Error during home with tp
			END_IF
		
		//Jog
		1400:
			//Si possono usare Jog_P e Jog_N
			IF NOT gModules[ModNum].Control.JogReq THEN
				StControl	:= 400;											//Go to idle
			END_IF

			IF gModules[ModNum].Status.Fault THEN
				StControl 	:= 9640;										//Error during jog
			END_IF
			
		//Error in power off state
		9300,
		//Error in idle state
		9400, 
		//Error during first home
		9500,
		//Error during parameters download
		9700,
		//Error during positioning
		9610,
		//Error during automatic cycle
		9620,
		//Error during home with tp
		9630,
		//Error during jog
		9640:
			IF gMachineStopped THEN
				//Reset commands
				RoboxOut.MskReqHome		:= 0;
				RoboxOut.MskResetHome	:= 0;
				RoboxOut.MskReqAuto		:= 0;
				RoboxOut.MskForceCyc	:= 0;
				RoboxOut.MskReqMan		:= 0;
				RoboxOut.MskJogM		:= 0;
				RoboxOut.MskJogP		:= 0;
				RoboxOut.MskStartManPos	:= 0;
				RoboxOut.MskReqLoadPar	:= 0;
	
				RoboxOut.MskInStop		:= 0;
			END_IF
			
			//Power off the axis if requested
			IF NOT gModules[ModNum].Control.PowerOn THEN
				//Power off the axis
				RoboxOut.MskConsPow	:= 0;
				RoboxOut.MskReqPow	:= 0;	
			END_IF
			
			//Power off PSU if needed
			IF NOT (soPSUSafeCh1 AND soPSUSafeCh2) THEN
				doPSUEnable := FALSE;
			END_IF
			
			IF NOT diPSUPreWarning THEN
				//Power off the axis
				RoboxOut.MskConsPow	:= 0;
				RoboxOut.MskReqPow	:= 0;
				
				//Power off PSU
				doPSUEnable	:= FALSE;
			END_IF

			//Restart module if requested
			IF gModules[ModNum].Control.InitClear AND NOT gModules[ModNum].Status.Powered THEN
				RestartMode	:= RESTART_COMPLETE;
				StControl	:= 600;											//Restart module
			
			ELSIF NOT gModules[ModNum].Status.Fault THEN
				IF gModules[ModNum].Status.Powered AND diPSUReady THEN
					StControl := 400;										//Go to idle
				ELSE
					StControl := 300;										//Go to power off	
				END_IF	
			END_IF

	END_CASE;

	TON_Home(PT:=T#2s);
	TON_ResetInit(PT:=T#2s);
	
	TON_HomeMaster.IN := RoboxOut.SystemCW.RBX_SET_MASTER_POSITION;
	TON_HomeMaster(PT := T#1s);
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Error handling
	//

	//Error reset
	ResetInit	:= TON_ResetInit.IN AND NOT TON_ResetInit.Q;
	RoboxOut.SystemCW.RBX_RESET_ALARM	:= gModules[ModNum].Control.Reset OR ResetInit;
	doPSUReset	:= gModules[ModNum].Control.Reset;

	//Alarm life bit
	TON_LifeBitAlarm.IN := NOT RoboxIn.SystemSW.RBX_SW_LIFE_BIT;
	TON_LifeBitAlarm(PT:= T#2S);
	IF TON_LifeBitAlarm.Q THEN
		TimeoutLifeBit := TRUE;
	ELSIF gModules[ModNum].Control.Reset THEN
		TimeoutLifeBit := FALSE;
	END_IF
	
	// Life bit 1 & 2
	TON1_LifeBit.IN := RoboxIn.SystemSW.RBX_SW_LIFE_BIT AND RoboxOut.SystemCW.RBX_CW_LIFE_BIT;
	TON1_LifeBit(PT:= T#500MS);
	
	TON2_LifeBit.IN := NOT(RoboxIn.SystemSW.RBX_SW_LIFE_BIT) AND NOT(RoboxOut.SystemCW.RBX_CW_LIFE_BIT);
	TON2_LifeBit(PT:= T#500ms);
	
	IF TON1_LifeBit.Q THEN
		RoboxOut.SystemCW.RBX_CW_LIFE_BIT := FALSE;
	END_IF
	IF TON2_LifeBit.Q THEN
		RoboxOut.SystemCW.RBX_CW_LIFE_BIT := TRUE;
	END_IF

	//Timeout during poweron
	TON_TimeoutPower.IN	:= RoboxOut.MskConsPow = MaskAllMotors AND 
							RoboxOut.MskReqPow = MaskAllMotors AND 
							NOT gModules[ModNum].Status.Powered;

	TON_TimeoutPower(PT:=T#5s);
	
	IF TON_TimeoutPower.Q THEN
		TimeoutPower := TRUE;
	ELSIF gModules[ModNum].Control.Reset THEN
		TimeoutPower := FALSE;
	END_IF
		
	//Power missing
	TON_MissPower.IN	:= RoboxOut.MskConsPow = MaskAllMotors AND  
							NOT gModules[ModNum].Status.Powered AND 
							(gModules[ModNum].Status.Idle OR gModules[ModNum].Status.PosActive OR
							gModules[ModNum].Status.AutoActive OR gModules[ModNum].Status.JogActive);

	TON_MissPower(PT:=T#1s);
	
	IF TON_MissPower.Q THEN
		MissPower := TRUE;
	ELSIF gModules[ModNum].Control.Reset THEN
		MissPower := FALSE;
	END_IF
	
	//PSU pre warning
	IF NOT diPSUPreWarning THEN
		PSUPreWarning := TRUE;
	ELSIF gModules[ModNum].Control.Reset THEN
		PSUPreWarning := FALSE;
	END_IF
	
	//Timeout PSU power on
	TON_TimeoutPSU.IN := doPSUEnable AND NOT diPSUReady;
	TON_TimeoutPSU(PT := T#2s);
		
	IF TON_TimeoutPSU.Q THEN
		TimeoutPSU := TRUE;
	ELSIF gModules[ModNum].Control.Reset THEN
		TimeoutPSU := FALSE;
	END_IF
	
	IF gModules[ModNum].Control.Reset THEN
		HomeRequired	:= FALSE;
		MasterRequired	:= FALSE;
	END_IF

	//////////////////////////////////////////////////////////////////////////////
	//
	// Error code
	//
	
	//Robox Alarm
	RoboxAlarm := RoboxIn.SystemSW.RBX_MAJOR_ALARM OR (RoboxIn.MskInAlarm <> 0 AND Parameters.LoadParam = 0);
	
	gModules[ModNum].Status.Fault := HomeRequired OR MasterRequired OR (RoboxIn.Aln_01 <> 0 AND Parameters.LoadParam = 0) OR RoboxAlarm OR //RoboxIn.Aln_01 <> 0 is for all alarm (like warning etc..)
										TimeoutLifeBit OR TimeoutPower OR TimeoutPSU OR MissPower OR PSUPreWarning;
	IF HomeRequired THEN
		gModules[ModNum].Status.Error	:= ERR_MODULE_HOME_REQUIRED;
	ELSIF MasterRequired THEN
		gModules[ModNum].Status.Error	:= ERR_MODULE_MASTER_REQUIRED;
	ELSIF TimeoutLifeBit THEN
		gModules[ModNum].Status.Error	:= ERR_MODULE_LIFE_BIT;
	ELSIF TimeoutPower OR TimeoutPSU OR MissPower THEN
		gModules[ModNum].Status.Error	:= ERR_MODULE_TIMEOUT_POWER;
	ELSIF PSUPreWarning THEN
		gModules[ModNum].Status.Error	:= ERR_MODULE_OVER_CURRENT;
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
	Values.IsReferenced	:= RoboxIn.SystemSW.RBX_MASTER_POSITION_OK;
	Values.ActHead		:= RoboxIn.ActHead;
		
	gModules[ModNum].Status.Powered				:= (RoboxIn.MskMisPow AND MaskAllMotors) = 0;
	gModules[ModNum].Status.SyncActive			:= RoboxIn.MskAuto = MaskAllMotors;
	gModules[ModNum].Status.ModuleInMovement	:= 0;							//Not used
	gModules[ModNum].Status.HomeDone			:= (RoboxIn.MskHomeOK AND MaskAllMotors) = MaskAllMotors;
	
	//Mask values
	Values.Mask.MissPower		:= RoboxIn.MskMisPow;
	Values.Mask.Idle			:= RoboxIn.MskIdle;
	Values.Mask.Auto			:= RoboxIn.MskAuto;
	Values.Mask.Alarm			:= RoboxIn.MskInAlarm;
	Values.Mask.HomeOk			:= RoboxIn.MskHomeOK;
	Values.Mask.InvBadConsec	:= RoboxIn.MskInvBadConsec;
	Values.Mask.BottleGood		:= RoboxIn.MskInvBotOk;
	Values.Mask.ForceOk			:= RoboxIn.MskInvBotEmpty;
	Values.Mask.LoadRun			:= RoboxIn.MskLoadRun;
	Values.Mask.LoadDone		:= RoboxIn.MskLoadDone;
	Values.Mask.LoadErr			:= RoboxIn.MskLoadErr;
	
	//Selected motor values
	Values.Sel.Alarm		:= RoboxIn.SelH_Alarm;
	Values.Sel.Pos			:= RoboxIn.SelH_Pos;
	Values.Sel.Force		:= RoboxIn.SelH_Force;
	Values.Sel.MaxPosAuto	:= RoboxIn.SelH_MaxPosAuto;
	Values.Sel.MaxForceAuto := RoboxIn.SelH_MaxForceAuto;
	Values.Sel.CheckPos		:= RoboxIn.SelH_CheckPos;
	Values.Sel.TMot			:= RoboxIn.SelH_TMot;
	Values.Sel.TDrivePWR	:= RoboxIn.SelH_TDrivePWR;
	Values.Sel.CntBotFault	:= RoboxIn.SelH_CntBotFault;
	
	//Alarms stack
	Values.AlarmHead[1]		:= DINT_TO_USINT(SHR(RoboxIn.Aln_01,16) AND 16#FFFF);
	Values.AlarmNum[1]		:= RoboxIn.Aln_01 AND 16#FFFF;
	
	Values.AlarmHead[2]		:= DINT_TO_USINT(SHR(RoboxIn.Aln_02,16) AND 16#FFFF);
	Values.AlarmNum[2]		:= RoboxIn.Aln_02 AND 16#FFFF;
	
	Values.AlarmHead[3]		:= DINT_TO_USINT(SHR(RoboxIn.Aln_03,16) AND 16#FFFF);
	Values.AlarmNum[3]		:= RoboxIn.Aln_03 AND 16#FFFF;
	
	Values.AlarmHead[4]		:= DINT_TO_USINT(SHR(RoboxIn.Aln_04,16) AND 16#FFFF);
	Values.AlarmNum[4]		:= RoboxIn.Aln_04 AND 16#FFFF;
	
	//Driver
	Values.NumberDrive		:= INT_TO_USINT(RoboxIn.ECATNumberDrives);

	//Restart condition
	Values.NeedRestart		:= gModules[ModNum].Status.InitDone AND NOT Values.IsReferenced AND Parameters.LoadParam = 0;
	
END_ACTION
