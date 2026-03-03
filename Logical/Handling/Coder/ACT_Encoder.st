
ACTION ACT_Encoder: 

	//////////////////////////////////////////////////////////////////////////////
	//
	// Emulated encoder
	//
	IF HandlingConfig.Coder.PulsesPerRev = 0 THEN
		HandlingConfig.Coder.PulsesPerRev := 8192;
	END_IF
	
	//Configure sender data
	pSenderAxis		:= ADR(gAxCar);									//Address of sender axis
	CyclicSend		:= ACP10PAR_PCTRL_S_ACT;						//Position sent on network

	//Configure encoder data
	pEncoderAxis	:= ADR(gAxCoder);								//Address of encoder axis

	EncScaling		:= HandlingConfig.Coder.PulsesPerRev * 1024;	//Pulses per encoder revolution * 1024
	LoadScaling		:= 36000;										//Master axis units per encoder revolution
	gAxCoder.encoder_if.parameter.scaling.load.units	:= LoadScaling;				
	CyclicPos[0]	:= 202 + 0*256;									//Powerlink node address of sender axis
	CyclicPos[1]	:= ACP10PAR_MA3_CYCLIC_SEND;					//ParID of sender axis
	CyclicPosStatus	:= ACP10PAR_MA1_CYCLIC_ERROR_STATUS;			//ParID of cyclic pos status
	EncOutParID		:= ACP10PAR_MA1_CYCLIC_POS;						//Position source ParID
	EncOffset		:= 0;											//Encoder zero offset
	
	//Configure function block
	McReset.Axis				:= pEncoderAxis;

	McMasterDriveStatus.Axis	:= pSenderAxis;
	McMasterDriveStatus.AdrDriveStatus	:= ADR(MasterDriveStatus);
	
	McSlaveDriveStatus.Axis		:= pEncoderAxis;
	McSlaveDriveStatus.AdrDriveStatus	:= ADR(SlaveDriveStatus);
	
	//State machine
	IF gMM[HANDLING].Status.InitDone AND gModules[CAROUSEL].Status.InitDone THEN
		CASE StEncoder OF
			0:
				//Wait for master to be ready
				McMasterDriveStatus.Enable	:= TRUE;
			
				IF McMasterDriveStatus.Valid THEN
					McMasterDriveStatus.Enable	:= FALSE;
					StEncoder	:= 10;
				END_IF
			
			10:
				//Wait for slave to be ready
				McSlaveDriveStatus.Enable	:= TRUE;
			
				IF McSlaveDriveStatus.Valid THEN
					McSlaveDriveStatus.Enable	:= FALSE;
					StEncoder	:= 30;
				END_IF
			
			30:
				//Configure encoder scaling, increments per encoder revolution
				WriteParID.Axis			:= pEncoderAxis;
				WriteParID.ParID		:= ACP10PAR_SCALE_ENCOD_INCR;
				WriteParID.DataAddress	:= ADR(EncScaling);
				WriteParID.DataType		:= ncPAR_TYP_UDINT;
				WriteParID.Execute		:= TRUE;
			
				StEncoder				:= 40;
			
			40:
				IF WriteParID.Done THEN
					WriteParID.Execute	:= FALSE;
					StEncoder			:= 50;
				ELSIF WriteParID.Error	THEN
					WriteParID.Execute	:= FALSE;
					StEncoder			:= 9040;
				END_IF


			50:
				//Configure load scaling, units per encoder revolution [Units]
				WriteParID.Axis			:= pEncoderAxis;
				WriteParID.ParID		:= ACP10PAR_SCALE_LOAD_UNITS;
				WriteParID.DataAddress	:= ADR(LoadScaling);
				WriteParID.DataType		:= ncPAR_TYP_UDINT;
				WriteParID.Execute		:= TRUE;
			
				StEncoder				:= 60;
			
			60:
				IF WriteParID.Done THEN
					WriteParID.Execute	:= FALSE;
					StEncoder			:= 70;
				ELSIF WriteParID.Error	THEN
					WriteParID.Execute	:= FALSE;
					StEncoder			:= 9060;
				END_IF
			
			70:
				//Configure encoder_if for the axis structure
				InitAxis.Axis			:= pEncoderAxis;
				InitAxis.Subject		:= ncENCODER_IF;
				InitAxis.Execute		:= TRUE;
			
				InitAxis();
				
				StEncoder				:= 80;
			
			80:
				IF InitAxis.Done THEN
					InitAxis.Execute	:= FALSE;
					StEncoder			:= 90;
				ELSIF InitAxis.Error THEN
					InitAxis.Execute	:= FALSE;
					StEncoder			:= 9080;
				END_IF;

			90:
				//Configure network coupling
				WriteParID.Axis			:= pEncoderAxis;
				WriteParID.ParID		:= ACP10PAR_CONFIG_MA1_CYCLIC_POS;
				WriteParID.DataAddress	:= ADR(CyclicPos);
				WriteParID.DataType		:= ncPAR_TYP_VOID;
				WriteParID.Execute		:= TRUE;
			
				StEncoder				:= 100;
			
			100:
				IF WriteParID.Done THEN
					WriteParID.Execute	:= FALSE;
					StEncoder			:= 110;
				ELSIF WriteParID.Error	THEN
					WriteParID.Execute	:= FALSE;
					StEncoder			:= 9100;
				END_IF


			110:
				//Configure MA3 cyclic send on master axis
				WriteParID.Axis			:= pSenderAxis;
				WriteParID.ParID		:= ACP10PAR_MA3_CYCLIC_SEND;
				WriteParID.DataAddress	:= ADR(CyclicSend);
				WriteParID.DataType		:= ncPAR_TYP_UINT;
				WriteParID.Execute		:= TRUE;
			
				StEncoder				:= 120;
			
			120:
				IF WriteParID.Done THEN
					WriteParID.Execute	:= FALSE;
					StEncoder			:= 130;
				ELSIF WriteParID.Error	THEN
					WriteParID.Execute	:= FALSE;
					StEncoder			:= 9120;
				END_IF
			
			
			130:
				//Write source of actual position
				WriteParID.Axis			:= pEncoderAxis;
				WriteParID.ParID		:= ACP10PAR_ENCOD_OUT_PARID;
				WriteParID.DataAddress	:= ADR(EncOutParID);
				WriteParID.DataType		:= ncPAR_TYP_UINT;
				WriteParID.Execute		:= TRUE;
			
				StEncoder				:= 140;
			
			140:
				IF WriteParID.Done THEN
					WriteParID.Execute	:= FALSE;
					StEncoder			:= 150;
				ELSIF WriteParID.Error	THEN
					WriteParID.Execute	:= FALSE;
					StEncoder			:= 9140;
				END_IF
			
			150:
				//Write encoder emulation offset
				WriteParID.Axis			:= pEncoderAxis;
				WriteParID.ParID		:= ACP10PAR_ENCOD_OUT_OFFSET;
				WriteParID.DataAddress	:= ADR(EncOffset);
				WriteParID.DataType		:= ncPAR_TYP_DINT;
				WriteParID.Execute		:= TRUE;
			
				StEncoder				:= 160;
			
			160:
				IF WriteParID.Done THEN
					WriteParID.Execute	:= FALSE;
					StEncoder			:= 190;
				ELSIF WriteParID.Error	THEN
					WriteParID.Execute	:= FALSE;
					StEncoder			:= 9160;
				END_IF
			

			190:
				//End of initialization
				StEncoder	:= 500;
				
				
			500:
				TON_Status.IN := TRUE;
				McSlaveDriveStatus.Enable	:= TRUE;

				IF TON_Status.Q THEN
					CASE StatusQuery OF
						0:
							//Read encoder status
							TON_Status.IN			:= FALSE;
		
							ReadParID.Axis			:= pEncoderAxis;
							ReadParID.ParID			:= ACP10PAR_ENCOD_STATUS;
							ReadParID.DataAddress	:= ADR(EncStatus);
							ReadParID.DataType		:= ncPAR_TYP_UDINT;
							ReadParID.Execute		:= TRUE;
					
							StEncoder				:= 510;
 
						1:
							//Read status of communication with master
							TON_Status.IN			:= FALSE;
		
							ReadParID.Axis			:= pEncoderAxis;
							ReadParID.ParID			:= CyclicPosStatus;
							ReadParID.DataAddress	:= ADR(CommStatus);
							ReadParID.DataType		:= ncPAR_TYP_USINT;
							ReadParID.Execute		:= TRUE;
					
							StEncoder				:= 520;
 
					END_CASE
					
					StatusQuery	:= (StatusQuery + 1) MOD 2;
					
				ELSIF EncOffset <> OldEncOffset THEN
					//Write new encoder emulation offset
					WriteParID.Axis			:= pEncoderAxis;
					WriteParID.ParID		:= ACP10PAR_ENCOD_OUT_OFFSET;
					WriteParID.DataAddress	:= ADR(EncOffset);
					WriteParID.DataType		:= ncPAR_TYP_DINT;
					WriteParID.Execute		:= TRUE;
				
					StEncoder				:= 550;

				ELSIF NOT McSlaveDriveStatus.Valid THEN
					StEncoder				:= 600;

				END_IF

			510:
				//Encoder status not ok
				IF ReadParID.Done THEN
					ReadParID.Execute	:= FALSE;
					IF EncStatus = 0 THEN
						StEncoder		:= 500;				//Status ok
					ELSE
						StEncoder		:= 600;				//Encoder error
					END_IF;
					
				ELSIF ReadParID.Error	THEN
					ReadParID.Execute	:= FALSE;
					StEncoder			:= 9510;
				END_IF

			520:
				//Communication error with master
				IF ReadParID.Done THEN
					ReadParID.Execute	:= FALSE;
					CASE CommStatus OF
						0:
							//Receiving is active, no error.
							StEncoder	:= 500;				//Go back to cyclic
						3:
							//Receiving not activated or deactivated.
							StEncoder	:= 600;				//Initialize communication
						5:
							//Receive error, breakdown of sending station or failure of cyclic frame.
							StEncoder	:= 600;				//Initialize communication
							
						ELSE
							StEncoder	:= 600;				//Initialize communication
						
					END_CASE
					
				ELSIF ReadParID.Error	THEN
					ReadParID.Execute	:= FALSE;
					StEncoder			:= 9520;
				END_IF

			550:
				//Write encoder offset
				IF WriteParID.Done THEN
					OldEncOffset		:= EncOffset;
					WriteParID.Execute	:= FALSE;
					StEncoder			:= 500;				//Go back to cyclic
				ELSIF WriteParID.Error	THEN
					WriteParID.Execute	:= FALSE;
					StEncoder			:= 9550;
				END_IF

			600:
				//Encoder error: switch off the encoder emulation
				WriteParID.Axis			:= pEncoderAxis;
				WriteParID.ParID		:= ACP10PAR_ENCOD_OUT_PARID;
				WriteParID.DataAddress	:= ADR(ZeroParID);
				WriteParID.DataType		:= ncPAR_TYP_UINT;
				WriteParID.Execute		:= TRUE;
			
				StEncoder				:= 610;
			
			610:
				IF WriteParID.Done THEN
					WriteParID.Execute	:= FALSE;
					StEncoder			:= 620;
				ELSIF WriteParID.Error	THEN
					WriteParID.Execute	:= FALSE;
					StEncoder			:= 9610;
				END_IF

			620:
				//Wait for reset
				IF HandlingAlarmReset THEN
					StEncoder			:= 0;
				END_IF;
				
			9040, 9060, 9080, 9100, 9120, 9140, 9160,
			9510, 9520, 9550, 
			9610:
				//Error
				ReadParID.Execute	:= FALSE;
				WriteParID.Execute	:= FALSE;
				InitAxis.Execute	:= FALSE;
				
				IF HandlingAlarmReset THEN
					StEncoder	:= 0;
				END_IF
			
		END_CASE

		//Reset error
		IF HandlingAlarmReset THEN
			McReset.Execute	:= TRUE;
		END_IF
		
		IF McReset.Done OR McReset.Error THEN
			McReset.Execute	:= FALSE;
		END_IF
			
		
		WriteParID();
		ReadParID();
		TON_Status(PT := T#10s);
		
		InitAxis();

		McReset();
		McMasterDriveStatus();
		McSlaveDriveStatus();
		
	END_IF
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Configure bottle presence
	//
	CoderBottle.Switches.Period							:= 360;		//Assume that axis period is 360
	CoderBottle.Switches.StartPosition					:= 0;
	CoderBottle.Switches.FirstOnPosition[0]				:= HandlingConfig.Coder.TriggerPos;
	CoderBottle.Switches.LastOnPosition[0]				:= CoderBottle.Switches.FirstOnPosition[0] + 180;

	CoderBottle.TrackOptions.NetworkCompensation		:= (3 * 800) / 1000000.0; 	//3 * X2X cycle time
	CoderBottle.TrackOptions.OnCompensation				:= 0; 		//[s]
	CoderBottle.TrackOptions.OffCompensation			:= 0; 		//[s]
	CoderBottle.TrackOptions.Hysteresis					:= 1; 		//units
	CoderBottle.TrackOptions.DisableNegativeDirection	:= TRUE;

	CoderBottle.Mode									:= ASMCDCS_MODE_DIRECT;

	CoderBottle.PositionConfig.DataType					:= asMCDCS_DATATYPE_DINTREAL;
	CoderBottle.PositionConfig.Period					:= CoderBottle.Switches.Period;
	CoderBottle.PositionConfig.PositionCompensation		:= 0.0004 + 0.0008 - 0.0132;		//400us (acopos) + 800us (powerlink) - 13.2ms (t_total)

	//Check differences
	IF (OldCoderBottleBegin <> CoderBottle.Switches.FirstOnPosition[0] OR
		OldCoderBottleEnd <> CoderBottle.Switches.LastOnPosition[0])
		AND	CoderBottle.Busy THEN

		//Save old parameters
		OldCoderBottleBegin	:= REAL_TO_UINT(CoderBottle.Switches.FirstOnPosition[0]);		//Save old parameter
		OldCoderBottleEnd	:= REAL_TO_UINT(CoderBottle.Switches.LastOnPosition[0]);
	
		CoderBottle.InitSwitches := TRUE;
	END_IF
	
	IF CoderBottle.SwitchesInitialized OR NOT CoderBottle.Busy THEN
		CoderBottle.InitSwitches := FALSE;
	END_IF
	
END_ACTION
