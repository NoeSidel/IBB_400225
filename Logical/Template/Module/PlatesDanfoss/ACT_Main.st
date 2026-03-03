(********************************************************************
 * COPYRIGHT --	Sidel
 ********************************************************************
 * Program: PlatesDanfoss
 * File: ACT_Main.st
 ********************************************************************
 * Main	logic of motorized plates
 ********************************************************************) 

ACTION ACT_Main: 
	//////////////////////////////////////////////////////////////////////////////
	//
	// Direct parameters
	//
	
	MPlates.Par.JogSpeed 					:= Parameters.JogSpeed;
	MPlates.Par.PosSpeed					:= Parameters.PosSpeed;
	MPlates.Par.JogPosAcc 					:= Parameters.JogPosAcc;
	MPlates.Par.HomeSpeed 					:= Parameters.HomeSpeed;	
	//Parameters not used for Danfoss (check with Rizzi if remaining for align with MPC or not)
//	MPlates.Par.OffsetMasterPos1 			:= REAL_TO_UDINT(Parameters.Cam.MasterOffset1 * MPlates.Par.ScaleFactor);
//	MPlates.Par.OffsetSpeed1 				:= Parameters.Cam.OffSetSpeed1;
//	MPlates.Par.OffsetAcc1 					:= Parameters.Cam.OffSetSpeedAcc1;
//	MPlates.Par.OffsetMasterPos2 			:= REAL_TO_UDINT(Parameters.Cam.MasterOffset2 * MPlates.Par.ScaleFactor);
//	MPlates.Par.OffsetSpeed2 				:= Parameters.Cam.OffSetSpeed2;
//	MPlates.Par.OffsetAcc2 					:= Parameters.Cam.OffSetSpeedAcc2;
//	MPlates.Par.OffsetMasterPos3 			:= REAL_TO_UDINT(Parameters.Cam.MasterOffset3 * MPlates.Par.ScaleFactor);
//	MPlates.Par.OffsetSpeed3 				:= Parameters.Cam.OffSetSpeed3;
//	MPlates.Par.OffsetAcc3 					:= Parameters.Cam.OffSetSpeedAcc3;
//	MPlates.Par.OffsetBackMasterPosition 	:= REAL_TO_UDINT(Parameters.Cam.OffsetBackPosition * MPlates.Par.ScaleFactor);
//	MPlates.Par.OffsetBackSpeed 			:= Parameters.Cam.OffsetBackSpeed; 
//	MPlates.Par.OffsetBackAcc 				:= Parameters.Cam.OffsetBackAcc;
//	MPlates.Par.CECompTime 					:= HandlingConfig.Plates.CECompensationTime;
			
	(*CAMERA PARAMETERS*)
	//Parameters for vision system (check if all infos are needed)
	MPlates.Par.OrientationPos				:= REAL_TO_UDINT(Parameters.Vision.Pos * MPlates.Par.ScaleFactor);	
	MPlates.Par.OrientationPosSpeed			:= REAL_TO_UDINT(Parameters.Vision.PosSpeed);	
	MPlates.Par.OrientationPosAcc			:= REAL_TO_UDINT(Parameters.Vision.PosAcc);		
	MPlates.Par.OrientationTriggerPos 		:= REAL_TO_UDINT(Parameters.Vision.TriggerPos);
	MPlates.Par.OrientationValue			:= Parameters.Vision.OffsetCamera; //offset after receiving angle
	MPlates.Par.OrientationCameraPosSpeed 	:= 0; // for option 3 : not used
	MPlates.Par.OrientationCameraPosAcc		:= 0; // for option 3 : not used
	MPlates.Par.OrientationIPAddr.Addr0		:= Parameters.Vision.IpAddress0;
	MPlates.Par.OrientationIPAddr.Addr1 	:= Parameters.Vision.IpAddress1;
	MPlates.Par.OrientationIPAddr.Addr2 	:= Parameters.Vision.IpAddress2;
	MPlates.Par.OrientationIPAddr.Addr3 	:= Parameters.Vision.IpAddress3;
	MPlates.Par.OrientationCameraOffsetOrder:= 0; //need to check with Gugole
	MPlates.Par.OrientationPlatesModule		:= 0; //need to check with Gugole
	MPlates.Par.AntaresAutoPolTime	 		:= 200; //Parameters.Vision.AutoPolTime;
	MPlates.Par.AntaresConfigPolTime		:= 10; //Parameters.Vision.ConfigPolTime;
	MPlates.Par.OrientationElaborationTime	:= Parameters.Vision.ElaborationTime; // how to set up this paramters
	MPlates.Par.AntaresMaxUPDComErr			:= 5; 
	MPlates.Par.OrientationMutingTime 		:= Parameters.Vision.MutingTime; 
	MPlates.Par.OrientationDelayRetryUDP	:= 10; //100;
	
	MPlates.Par.OrientationCameraAngPos		:= REAL_TO_DINT(Parameters.Vision.CameraAngPos * 100);
	MPlates.Par.OrientationTriggerWindow	:= Parameters.Vision.TriggerWindow;
	MPlates.Par.OrientationTriggerNum		:= Parameters.Vision.TriggerNum;
	IF Parameters.Vision.MultiTrigger THEN
		MPlates.Par.OrientationMultiTrigger		:= 1;
	ELSE
		MPlates.Par.OrientationMultiTrigger		:= 0;
	END_IF

	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Command
	//

	CASE StControl OF
		//Initialize variables
		0:
			
			//Clean	control	word
			brsmemset(ADR(MPlates.Out),	0, SIZEOF(MPlates.Out));
			
			StControl		:= 10;
		
		10:	
			//Send a reset to the gateway
			ErrorReset		:= TRUE;
		
			IF NOT SysSW.Fault THEN
				ErrorReset	:= FALSE;
				StControl	:= 60;
			END_IF
		
		//Send parameters to gateway
		60:	
			//Send parameters
			CmdSendPar		:= TRUE;
			
			IF CommDone	THEN
				CmdSendPar	:= FALSE;
				StControl	:= 90;
			END_IF

			IF gModules[ModNum].Status.Fault THEN
				StControl 	:= 9100;							//Error	sending	parameters to gateway
			END_IF
			
		90:	
			//Wait for communication task to be	ready
			IF CommIdle	THEN
				StControl	:= 120;
			END_IF
			
			IF gModules[ModNum].Status.Fault THEN
				StControl	:= 9100;							//Error	sending	parameters to gateway
			END_IF

		120: 
			StControl	:= 200;
		
			IF gModules[ModNum].Status.Fault THEN
				StControl := 9110;								//Error	initializing gateway
			END_IF
			
	
		//Home axis
		200:
			StHome			:= 0;
			StControl		:= 210;
		
		210:
		
			StControl := 220;		
			//Home done
			IF gModules[ModNum].Status.Fault THEN
				StControl := 9200;										//Error	during home	procedure
			END_IF
		
		220:
			//Init Done
			gModules[ModNum].Status.InitDone :=	TRUE;
			StControl := 300;
		
		
		//Power	off
		300:
			MPlates.Out.DcBusStatus	:= 0;
						
			//Wait for init	clear or power on
			IF gModules[ModNum].Control.InitClear THEN
				RestartMode	:= RESTART_COMPLETE;					//Clear	init done bit
				StControl	:= 600;									//Reinitialize module
			
			ELSIF Values.NeedRestart THEN
				RestartMode	:= RESTART_POWER_LOSS;
				StControl	:= 600;									//Reinitialize axis
				
			ELSIF gModules[ModNum].Control.PowerOn THEN
				StControl	:= 390;									//Go to	idle

			ELSIF gModules[ModNum].Control.FirstHomeReq	THEN
				StHome		:= 0;
				StControl	:= 500;									//First home
			END_IF
		
			IF gModules[ModNum].Status.Fault THEN
				StControl := 9300;									//Error
			END_IF

		//Wait for axis	to be powered	
		390:
			
			MPlates.Out.DcBusStatus	:= 1;
			
			IF NOT gModules[ModNum].Control.PowerOn THEN
				StControl := 300;									//Go back to poweroff
			ELSIF gModules[ModNum].Status.Powered THEN 				//if power on	is ok
				StControl := 400;									//Go to	idle
			ELSIF gModules[ModNum].Status.Fault	THEN
				StControl := 9300;									//Error
			END_IF
		
		//Idle
		400:

			//Power	on the axis
			IF NOT gModules[ModNum].Control.PowerOn	THEN
				StControl		:= 300;
			ELSE
				IF gModules[ModNum].Control.PosReq THEN
					StPos		:= 0;
					StControl	:= 1100;
				ELSIF gModules[ModNum].Control.AutoReq THEN
					StAuto		:= 0;
					StControl	:= 1200;
				ELSIF gModules[ModNum].Control.HomeReq THEN
					StHome		:= 0;
					StControl	:= 1300;
				ELSIF gModules[ModNum].Control.JogReq THEN
					StControl	:= 1400;
				ELSIF Parameters.CamLoadReq THEN
					StSendData 	:= 0;
					StControl	:= 1700;
				END_IF
			END_IF			

			IF gModules[ModNum].Status.Fault THEN
				StControl := 9400;										//Error
			END_IF

		//First	home
		500:
			
			IF gModules[ModNum].Control.FirstHomeReq THEN
				CASE StHome	OF
					0:	
						SysCW.FirstHomeModeReq	:= TRUE;
					
						//Wait for gateway to be ready
						IF SysSW.FirstHomeAct AND NOT SelPlateSW.FirstHomeDone THEN
							StHome := 10;
						END_IF
				
					10:
						SelPlateCW.FirstHomeSet	:= Parameters.FirstHomeSet;
						MPlates.Out.SelPlateNum	:= Parameters.SelPlateNum;

						//Wait for command to end
						IF SelPlateSW.FirstHomeDone	THEN
							StHome	:= 20;
						END_IF
				
					20:
						SelPlateCW.FirstHomeSet	:= FALSE;
						SysCW.FirstHomeModeReq	:= FALSE;

						//Wait for gateway to go back to idle
						IF MPlates.In.SysStateIdx =	117	THEN
							StHome	:= 30;
						END_IF
					
					30:
						gModules[ModNum].Status.FirstHomeDone := TRUE;
				END_CASE;
			ELSE
				SysCW.FirstHomeModeReq	:= FALSE;
				SelPlateCW.FirstHomeSet	:= FALSE;
				
				//Wait for gateway to go back to idle
				IF NOT gModules[ModNum].Control.FirstHomeReq AND MPlates.In.SysStateIdx =	117	THEN
					StControl := 300;									//Go to	power off
				END_IF
			END_IF;

			IF gModules[ModNum].Status.Fault THEN
				StControl := 9500;										//Error	during first home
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

			gModules[ModNum].Status.InitDone :=	FALSE;
			RestartMode	:= RESTART_NONE;
		
		
		//Absolute positioning
		1100:
			IF gModules[ModNum].Control.PosReq THEN
				CASE StPos OF
					0:
						SysCW.PosAbsReq		:= TRUE;
					
						//Wait for gateway to be ready
						IF SysSW.PosAbsAct THEN
							StPos := 10;
						END_IF
				
					10:
						SelPlateCW.PosStart	:= TRUE;
						MPlates.Out.SelPlatePosSP	:= REAL_TO_DINT(Parameters.Pos * MPlates.Par.ScaleFactor);
						MPlates.Out.SelPlateNum		:= Parameters.SelPlateNum;
					
						//Wait for command to end
						IF SelPlateSW.AbsPosDone THEN
							StPos := 20;
						END_IF
				
					20:
						SelPlateCW.PosStart	:= FALSE;
						SysCW.PosAbsReq		:= FALSE;
				
						//Wait for gateway to go back to idle
						IF NOT SysSW.PosAbsAct AND MPlates.In.SysStateIdx =	400	THEN
							StPos	:= 30;
						END_IF

					30:
						//Nop
				END_CASE
				
			ELSE
				//Reset	command
				SelPlateCW.PosStart	:= FALSE;
				SysCW.PosAbsReq		:= FALSE;
				
				//Wait for gateway to go back to idle
				IF NOT SysSW.PosAbsAct AND MPlates.In.SysStateIdx =	400	THEN
					StControl := 400;										//Go to	idle
				END_IF
			END_IF;
			
			IF gModules[ModNum].Status.Fault THEN
				StControl := 9610;											//Error	during absolute	positioning
			END_IF

		//Automatic	cycle
		1200:
			//Check	if the home	and/or the master and cam is required
			IF NOT gModules[ModNum].Status.HomeDone THEN
				HomeRequired		:= TRUE;
			ELSIF Parameters.CamLoadReq THEN
				StSendData			:= 0;
				StControl			:= 1700;
				SysCW.AutoReq		:= FALSE;
			ELSIF NOT Values.CamLoadDone THEN
				CamRequired			:= TRUE;
				
			ELSIF gModules[ModNum].Control.AutoReq THEN
				CASE StAuto	OF
					0:
						SysCW.AutoReq			:= TRUE;
						
						//Wait for gateway to be ready
						IF SysSW.AutoAct THEN
							StAuto		:= 10;
						END_IF
			
					10:
						//Send parameters
						CmdSendPar	:= TRUE;
			
						IF CommDone	THEN
							CmdSendPar	:= FALSE;
							StAuto	:= 20;
						END_IF

					20:
						//Wait for communication task to be	ready
						IF CommIdle	THEN
							StAuto	:= 30;
						END_IF

					30:
						//Send parameters load command
						SysCW.ParLoadReq :=	TRUE;
			
						IF SysSW.ParLoadOk THEN
							SysCW.ParLoadReq	:= FALSE;
							StAuto	:= 40;
						END_IF
		
					40:
						//Wait for gateway to go back to automatic
						IF MPlates.In.SysStateIdx =	1200 THEN
							StAuto	:= 50;
						END_IF

					50:
						SysCW.OffsetEnCamera	:= Parameters.Vision.OrientationEnable;
						//Check	if the parameters are changed
						IF brsmemcmp(ADR(MPlates.Par), ADR(MPlates.OldPar),	SIZEOF(MPlates.Par)) <>	0 THEN
							StAuto	:= 10;
						END_IF
							
				END_CASE
				
			ELSE
				//Reset	commands
				SysCW.AutoReq				:= FALSE;
				SysCW.ParLoadReq			:= FALSE;

				IF NOT SysSW.AutoAct THEN
					StControl := 400;									//Go to	idle
				END_IF
			END_IF
			
			IF gModules[ModNum].Status.Fault THEN
				StControl := 9620;										//Error	during automatic cycle
			END_IF
	
		//Home with	touch probe
		1300:
			IF gModules[ModNum].Control.HomeReq THEN
				CASE StHome	OF
					0:	
						SysCW.HomePlatesReq	:= TRUE;
						//Wait for command to end
						IF SysSW.HomePlatesOk THEN 
							StHome	:= 10;
						END_IF
				
					10:
						SysCW.HomePlatesReq	:= FALSE;

						IF SysSW.HomePlatesOk THEN
							StHome := 30;
						END_IF
					
					30:
					//Nop
				END_CASE;
			ELSE
				SysCW.HomePlatesReq					:= FALSE;
				
				IF MPlates.In.SysStateIdx = 400 THEN
					StControl := 400;								//Go to	idle
				ELSE
					StControl := 300;												
				END_IF
			END_IF

			IF gModules[ModNum].Status.Fault THEN
				StControl := 9630;									//Error	during home	with tp
			END_IF
		
		//Jog
		1400:
			MPlates.Out.SelPlateNum	:= Parameters.SelPlateNum;
			SysCW.JogReq			:= TRUE;
			IF gModules[ModNum].Control.JogReq AND Parameters.JogDirection THEN	
				SelPlateCW.JogFwReq	:= TRUE;
				SelPlateCW.JogBwReq := FALSE;
			ELSIF gModules[ModNum].Control.JogReq AND NOT Parameters.JogDirection THEN
				SelPlateCW.JogBwReq := TRUE;
				SelPlateCW.JogFwReq	:= FALSE;
			END_IF;
			
			IF NOT gModules[ModNum].Control.JogReq  THEN
				SysCW.JogReq		:= FALSE;
				SelPlateCW.JogFwReq	:= FALSE;
				SelPlateCW.JogBwReq := FALSE;
				StControl := 400;										//Go to	idle
			END_IF;
								
			IF gModules[ModNum].Status.Fault THEN
				StControl := 9640;										//Error	during jog
			END_IF
		
		//Send new cam 
		1700:		
			CASE StSendData OF	
				//Send parameters and new cam to gateway
				0:	
					StSendData	:= 10;			

				10:	
					//Send parameters
					CmdSendPar	:= TRUE;
		
					IF CommDone	THEN
						CmdSendPar	:= FALSE;
						StSendData	:= 20;
					END_IF

				20:	
					//Wait for communication task to be	ready
					IF CommIdle	THEN
						StSendData	:= 30;
					END_IF
	
				30:	
					//Send cam to gateway
					CmdSendCam	:= TRUE;
		
					IF CommDone	THEN
						CmdSendCam	:= FALSE;
						StSendData	:= 40;
					END_IF
				
				40:	
					//Wait for communication task to be	ready
					IF CommIdle	THEN
						StSendData	:= 50;
					END_IF
						
				50: 
					SysCW.CamLoadReq 	:= TRUE;
					StSendData			:= 60;
				
				60:
					IF NOT SysSW.CamLoadOk THEN
						StSendData		:= 70;
					END_IF
				
				70:
					IF SysSW.CamLoadOk THEN
						SysCW.CamLoadReq 	:= FALSE;
						StSendData := 100;		
					END_IF;
				
				100:
					IF NOT Parameters.CamLoadReq THEN
						IF gModules[ModNum].Status.Powered THEN
							StControl := 400;					//Go to idle
							IF gModules[ModNum].Control.AutoReq THEN
								StAuto		:= 0;
								StControl	:= 1200;			//Go to auto
							END_IF
						ELSE
							StControl := 300;					//Go to power off	
						END_IF
					END_IF;

			END_CASE;
			
			IF gModules[ModNum].Status.Fault THEN
				StControl := 9700;								//Error	sending	parameters and cam to gateway
			END_IF

			
		//Error	during cam calculation
		9050:
			CalcCamCmd	:= FALSE;
			
			IF NOT gModules[ModNum].Status.Fault THEN
				StControl := 56;
			END_IF;


		//Error	sending	parameters and cam to gateway
		9100:
			//Reset	commands
			CmdSendPar	:= FALSE;
			CmdSendCam	:= FALSE;
			
			
			IF NOT gModules[ModNum].Status.Fault THEN
				StControl := 60;
			END_IF;
		
		
		//Error	initializing gateway
		9110:
			//Reset	commands
			SysCW.InitReq := FALSE;
		
			IF NOT gModules[ModNum].Status.Fault THEN
				CASE MPlates.In.SysStateIdx	OF
					5:
						StControl := 110;								//Restart init procedure
				
					60:
						StControl := 210;								//Complete init	procedure
				
					ELSE
						StControl := 210;
							
				END_CASE
			END_IF
						
		//Error during home procedure (start up machine)
		9200 :	
			
			IF NOT gModules[ModNum].Status.Fault THEN
				StControl := 200;
			END_IF;
			
		//Error	in power off
		9300,
		//Error	in idle	state
		9400, 
		//Error	during first home
		9500,
		//Error	during absolute	positioning
		9610,
		//Error	during automatic cycle
		9620,
		//Error	during home	with tp
		9630,
		//Error	during jog
		9640,
		//Error	during send new cam
		9700:
			//Reset	commands
			SysCW.FirstHomeModeReq	:= FALSE;
			SysCW.AutoReq 			:= FALSE;
			SysCW.CamLoadReq 		:= FALSE;
			SysCW.JogReq 			:= FALSE;
			SysCW.HomePlatesReq 	:= FALSE;
			SysCW.PosAbsReq			:= FALSE;
			SysCW.ParLoadReq		:= FALSE;
			SelPlateCW.JogBwReq		:= FALSE;
			SelPlateCW.JogFwReq		:= FALSE;
			SelPlateCW.PosStart		:= FALSE;
			SelPlateCW.FirstHomeSet	:= FALSE;
			CmdSendPar				:= FALSE;
			CmdSendCam				:= FALSE;
			CalcCamCmd 				:= FALSE;
			
			//Power off the axis if requested
			IF NOT gModules[ModNum].Control.PowerOn THEN
				MPlates.Out.DcBusStatus	:= 0;
			END_IF
			
			IF NOT gModules[ModNum].Status.Fault THEN
				IF gModules[ModNum].Status.Powered THEN
					StControl := 400;										//Go to	idle
				ELSE
					StControl := 300;										//Go to	power off	
				END_IF	
			END_IF
		
	END_CASE;
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Error handling
	//

	SysCW.Reset	:= gModules[ModNum].Control.Reset OR ErrorReset;
	
	IF gModules[ModNum].Control.Reset THEN
		HomeRequired	:= FALSE;
		CamRequired		:= FALSE;
	END_IF

	//////////////////////////////////////////////////////////////////////////////
	//
	// Error code
	//
	
	
	gModules[ModNum].Status.Fault	:= SysSW.Fault OR NOT TcpCommOk OR HomeRequired OR CamRequired;
	
	
	IF HomeRequired	THEN
		gModules[ModNum].Status.Error	:= ERR_MODULE_HOME_REQUIRED;
	ELSIF CamRequired THEN
		gModules[ModNum].Status.Error	:= ERR_MODULE_CAM_REQUIRED;
	ELSIF NOT TcpCommOk THEN
		gModules[ModNum].Status.Error	:= ERR_MODULE_LIFE_BIT;
	ELSIF gModules[ModNum].Status.Fault	THEN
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
	// Save	output values
	//

	gModules[ModNum].Status.Powered				:= gModules[ModNum].Control.PowerOn AND (MPlates.Out.DcBusStatus = 1);
	gModules[ModNum].Status.ModuleInMovement	:= FALSE;		
	gModules[ModNum].Status.SyncActive			:= (MPlates.In.SysStateIdx = 1200)	AND	gModules[ModNum].Status.AutoActive AND Values.InSync;
	gModules[ModNum].Status.PosDone				:= SelPlateSW.AbsPosDone AND gModules[ModNum].Status.PosActive AND NOT EDGEPOS(gModules[ModNum].Status.PosActive);
	gModules[ModNum].Status.HomeDone			:= SysSW.HomePlatesOk;

	Values.InSync				:= SysSW.SynAct;
	
	Values.CamCalcFault			:= SysSW.CamCalcFault;
	Values.CamLoadFault			:= 0;
	Values.CamLoadActive		:= Parameters.CamLoadReq;
	
	IF EDGEPOS(SysSW.CamLoadOk) THEN
		Values.CamLoadDone		:= TRUE;
	END_IF
	
	IF EDGEPOS(SysSW.InitDone) OR  EDGENEG(SysSW.CamLoadOk) THEN
		Values.CamLoadDone		:= FALSE;
	END_IF
	
	Values.CommOK				:= TcpCommOk;
	Values.Sel.Fault			:= MPlates.In.SelPlateDiagCode;
	IF MPlates.Par.ScaleFactor <> 0 THEN
		Values.Sel.Pos			:= 1.0 * MPlates.In.SelPlatePos / MPlates.Par.ScaleFactor;
		Values.Sel.MasterPos	:= 1.0 * MPlates.In.SelPlateMasterPos / MPlates.Par.ScaleFactor;
	END_IF;
	Values.Sel.HomeOK			:= SelPlateSW.PlateHomeOk;
	Values.Sel.FirstHomeDone	:= SelPlateSW.FirstHomeDone;
	Values.FirstHomeActive		:= StControl = 500;
	Values.SysStateIdx			:= MPlates.In.SysStateIdx;
	Values.SysAlarmNum			:= MPlates.In.AlarmNum;
	Values.PlateInError			:= MPlates.In.AlarmPlateNum;
	Values.Sel.DiagCode			:= MPlates.In.SelPlateDiagCode;
	Values.GatewayVer			:= MPlates.In.GatewayVer;
	Values.OrientationFault		:= SysCW.OffsetEnCamera AND NOT(SysSW.CameraLifeBitOk);
	Values.OrientationWarning	:= SysCW.OffsetEnCamera AND SysSW.Warning;
	
	FOR i := 0 TO 7 DO
		UnpackByte(MPlates.In.MskAlarm[i],ADR(Values.AlarmTable[1+ i*8]));
	END_FOR
	
	//Restart condition
	Values.NeedRestart		:= FALSE;
	
		
END_ACTION
