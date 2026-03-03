
ACTION ACT_MotorData: 
	
	//Skip if virtual axis
	IF Virtual THEN
		RETURN;
	END_IF

	CASE StMotorData OF
		0:
			//Wait for module init done
			IF gModules[ModNum].Status.InitDone THEN
				StMotorData := 20;
			END_IF
		
		20:
			//Number of module
			MotorData.ModNumber		:= ModNum;
		
			//Nominal Data
			HardwareInfo.Axis		:= AxisBasic.Axis;
			HardwareInfo.Execute	:= TRUE;
			MotorData.HardwareInfo	:= HardwareInfo.HardwareInfo;
			
			IF HardwareInfo.Done THEN
				StMotorData	:= 21;
			END_IF
		
		21:
			//Wait for function to terminate
			HardwareInfo.Execute := FALSE;
				
			IF NOT HardwareInfo.Busy AND NOT HardwareInfo.Done THEN
				StMotorData	:= 30;
			END_IF
		
		30:
			//Torque
			MotorData.Torque				:= TorqueFilter.Out;
			MotorData.TorquePercent			:= Values.Torque;
			
			TorqueStat.Enable				:= TRUE;
			TorqueStat.MovingWindowLength	:= MovingWindowLen;
			TorqueStat.In					:= MotorData.Torque;
			MotorData.TorqueMeanRMS			:= TorqueStat.RMS;
			MotorData.TorquePeak			:= TorqueStat.MaxValue - TorqueStat.MinValue;
			IF MotorData.TorqueMeanRMS <> 0 THEN
				MotorData.CF				:= MotorData.TorquePeak / MotorData.TorqueMeanRMS;
			END_IF
			
			//Temperature
			MotorData.MotorTemperature		:= Values.Temp;
			MotorData.EncoderTemperature	:= EncTemp;
			MotorData.JunctionTemperature	:= JuncTemp;
			
			//Other data
			MotorData.OutputPower			:= OutputPower;
			MotorData.ActualSpeed			:= ActualSpeed;
			
			//Read parameter from drive
			ReadParID.Axis		:= AxisBasic.Axis;
			ReadParID.DataType	:= ncPAR_TYP_REAL;

			TON_ReadParID.PT :=	T#1s;
			TON_ReadParID.IN := NOT TON_ReadParID.Q;

			IF TON_ReadParID.Q THEN
				CASE StReadParID OF
					
					0:
						//Encoder1: Temperature [°C]
						ReadParID.ParID			:= ACP10PAR_ENCOD_TEMP;
						ReadParID.DataAddress	:= ADR(EncTemp);
						StReadParID				:= StReadParID + 1;
						
					1:
						//Inverter: Junction temperature model: Temperature [°C]
						ReadParID.ParID			:= ACP10PAR_TEMP_JUNCTION;
						ReadParID.DataAddress 	:= ADR(JuncTemp);
						StReadParID				:= StReadParID + 1;
						
					2:
						//Inverter: Output Power [W]
						ReadParID.ParID			:= ACP10PAR_MOTOR_TERMINAL_POWER;
						ReadParID.DataAddress	:= ADR(OutputPower);
						StReadParID				:= StReadParID + 1;
						
					3:
						//CTRL Speed Controller: Actual speed [1/s]
						ReadParID.ParID			:= ACP10PAR_SCTRL_SPEED_ACT;
						ReadParID.DataAddress	:= ADR(ActualSpeed);
						StReadParID				:= 0;
					
				END_CASE

				ReadParID.Execute		:= TRUE;
			ELSE
				IF ReadParID.Done OR ReadParID.Error THEN
					ReadParID.Execute 		:= FALSE;
				END_IF
			END_IF
	
			//Lag error
			MotorData.LagError					:= LREAL_TO_REAL(AxisBasic.Info.CyclicRead.LagError.Value);
			
			LagErrorStat.Enable					:= TRUE;
			LagErrorStat.MovingWindowLength		:= MovingWindowLen;
			LagErrorStat.In						:= MotorData.LagError;
			MotorData.LagErrorMeanRMS			:= LagErrorStat.RMS;
			MotorData.LagErrorPeak				:= LagErrorStat.MaxValue - LagErrorStat.MinValue;
		
			//Restart if module is not initialized
			IF NOT gModules[ModNum].Status.InitDone THEN
				StMotorData := 100;
			END_IF

		100:
			//Stop function
			ReadParID.Execute 		:= FALSE;
			
			//Restart
			StMotorData	:= 0;
	END_CASE
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Call functions
	//
	HardwareInfo();
	TorqueStat();
	LagErrorStat();
	TON_ReadParID();
	
END_ACTION
