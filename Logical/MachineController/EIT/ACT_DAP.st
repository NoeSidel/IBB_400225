
ACTION ACT_DAP: 

	//////////////////////////////////////////////////////////////////////////////
	//
	//	VAR_PML (Data Accuracy Project)
	//
	
	//Refresh pointers
	MotorDataHandling	ACCESS gHandlingInterface.Status.pMotorData;

	VAR_PML.CloseGate	:= GateCloseMode;
	 
	DAPShiftBottleHole	:= NOT(gShiftBottle[1]);
	DAPShiftStopBit		:= NOT ShiftNotEmpty(ADR(gShiftBottle), 0, 10);
	
	TON_DAPStopBit.IN	:= DAPShiftBottleHole;
	TON_DAPStopBit(PT	:= T#1s);
	
	VAR_PML.StopBit		:= gMM[MC].Status.UnitModeCurrent <> MODE_AUTO OR gMachineStopped OR NOT gMM[MC].Status.InitDone;
	
	//Command
	VAR_PML.Command.UnitMode 								:= UDINT_TO_DINT(gMM[MC].Command.UnitMode);
	VAR_PML.Command.UnitModeChangeRequest 					:= gMM[MC].Command.UnitModeChangeRequest;
	VAR_PML.Command.MachSpeed 								:= gMM[MC].Command.MachSpeed;
	VAR_PML.Command.CntrlCmd 								:= gMM[MC].Command.CntrlCmd;
	VAR_PML.Command.CmdChangeRequest 						:= gMM[MC].Command.CmdChangeRequest;
	
	//Status - General
	VAR_PML.Status.UnitModeCurrent 							:= UDINT_TO_DINT(gMM[MC].Status.UnitModeCurrent);
	VAR_PML.Status.MachSpeed 								:= gMM[MC].Admin.MachDesignSpeed;
	VAR_PML.Status.CurMachSpeed 							:= gMM[MC].Status.CurMachSpeed;
	
	DAPMachineEmpty											:= gMachineEmpty;
	
	CASE gMM[MC].Status.StateCurrent OF
			
		SUSPENDING:	//PackML state 13
		
			IF NOT DAPShiftStopBit THEN
				VAR_PML.Status.StateCurrent				:= UDINT_TO_DINT(EXECUTE);
				VAR_PML.Admin.StopReason.ID 			:= 0;
			ELSIF DAPMachineEmpty THEN
				VAR_PML.Status.StateCurrent 			:= UDINT_TO_DINT(SUSPENDED);
			ELSE
				VAR_PML.Status.StateCurrent 			:= UDINT_TO_DINT(gMM[MC].Status.StateCurrent);
			END_IF
			
			VAR_PML.Admin.StopReason.ID					:= gMM[MC].Admin.StopReason.ID;
			
		SUSPENDED:	//PackML state 5
		
			VAR_PML.Status.StateCurrent					:= UDINT_TO_DINT(SUSPENDED);
			VAR_PML.Admin.StopReason.ID					:= gMM[MC].Admin.StopReason.ID;
			
			DAPSuspendedReason							:= VAR_PML.Admin.StopReason.ID;

		UNSUSPENDING:	//PackML state 14
		
			IF NOT gShiftBottle[1] THEN
				VAR_PML.Status.StateCurrent				:= UDINT_TO_DINT(UNSUSPENDING);
				VAR_PML.Admin.StopReason.ID				:= DAPSuspendedReason;
			ELSE
				VAR_PML.Status.StateCurrent				:= UDINT_TO_DINT(EXECUTE);
				VAR_PML.Admin.StopReason.ID				:= 0; 
			END_IF
			
		CLEARING:	//PackML state 1
		
			VAR_PML.Status.StateCurrent					:= UDINT_TO_DINT(CLEARING);
			VAR_PML.Admin.StopReason.ID					:= DAPAbortedReason;

		ABORTING:	//PackML state 8
		
			VAR_PML.Status.StateCurrent					:= UDINT_TO_DINT(ABORTING);
			VAR_PML.Admin.StopReason.ID					:= DAPAbortedReason;
			
		ABORTED:	//PackML state 9
		
			VAR_PML.Status.StateCurrent					:= UDINT_TO_DINT(ABORTED);
			
			IF gMM[GROUP1_1].Admin.TotalAlarm.Abort THEN
				VAR_PML.Admin.StopReason.ID 			:= UDINT_TO_DINT(gMM[GROUP1_1].Admin.StopReason.ID);
			ELSIF gMM[GROUP2_1].Admin.TotalAlarm.Abort THEN
				VAR_PML.Admin.StopReason.ID 			:= UDINT_TO_DINT(gMM[GROUP2_1].Admin.StopReason.ID);
			ELSIF gMM[GROUP3_1].Admin.TotalAlarm.Abort THEN
				VAR_PML.Admin.StopReason.ID 			:= UDINT_TO_DINT(gMM[GROUP3_1].Admin.StopReason.ID);
			ELSIF gMM[GROUP1_2].Admin.TotalAlarm.Abort THEN
				VAR_PML.Admin.StopReason.ID 			:= UDINT_TO_DINT(gMM[GROUP1_2].Admin.StopReason.ID);
			ELSIF gMM[GROUP2_2].Admin.TotalAlarm.Abort THEN
				VAR_PML.Admin.StopReason.ID 			:= UDINT_TO_DINT(gMM[GROUP2_2].Admin.StopReason.ID);
			ELSIF gMM[GROUP3_2].Admin.TotalAlarm.Abort THEN
				VAR_PML.Admin.StopReason.ID 			:= UDINT_TO_DINT(gMM[GROUP3_2].Admin.StopReason.ID);
			ELSIF gMM[MC].Admin.TotalAlarm.Abort THEN
				IF gMM[MC].Admin.NumberAlarm.Abort <= MAX_ALARM THEN
					VAR_PML.Admin.StopReason.ID 		:= UDINT_TO_DINT(gMM[MC].Admin.Alarm[gMM[MC].Admin.NumberAlarm.Abort].ID);
				END_IF
			ELSIF gMM[HANDLING].Admin.TotalAlarm.Abort THEN
				IF gMM[HANDLING].Admin.NumberAlarm.Abort <= MAX_ALARM THEN
					VAR_PML.Admin.StopReason.ID 		:= UDINT_TO_DINT(gMM[HANDLING].Admin.Alarm[gMM[HANDLING].Admin.NumberAlarm.Abort].ID);
				END_IF
			ELSE
				VAR_PML.Admin.StopReason.ID				:= DAPAbortedReason;
			END_IF
			
			DAPAbortedReason							:= VAR_PML.Admin.StopReason.ID;
			
		STOPPED:	//PackML state 2
		
			VAR_PML.Status.StateCurrent					:= UDINT_TO_DINT(gMM[MC].Status.StateCurrent);
			
			IF gMM[GROUP1_1].Admin.TotalAlarm.Stop THEN
				VAR_PML.Admin.StopReason.ID 			:= UDINT_TO_DINT(gMM[GROUP1_1].Admin.StopReason.ID);
			ELSIF gMM[GROUP2_1].Admin.TotalAlarm.Stop THEN
				VAR_PML.Admin.StopReason.ID 			:= UDINT_TO_DINT(gMM[GROUP2_1].Admin.StopReason.ID);
			ELSIF gMM[GROUP3_1].Admin.TotalAlarm.Stop THEN
				VAR_PML.Admin.StopReason.ID 			:= UDINT_TO_DINT(gMM[GROUP3_1].Admin.StopReason.ID);
			ELSIF gMM[GROUP1_2].Admin.TotalAlarm.Stop THEN
				VAR_PML.Admin.StopReason.ID 			:= UDINT_TO_DINT(gMM[GROUP1_2].Admin.StopReason.ID);
			ELSIF gMM[GROUP2_2].Admin.TotalAlarm.Stop THEN
				VAR_PML.Admin.StopReason.ID				:= UDINT_TO_DINT(gMM[GROUP2_2].Admin.StopReason.ID);
			ELSIF gMM[GROUP3_2].Admin.TotalAlarm.Stop THEN
				VAR_PML.Admin.StopReason.ID 			:= UDINT_TO_DINT(gMM[GROUP3_2].Admin.StopReason.ID);
			ELSIF gMM[MC].Admin.TotalAlarm.Stop THEN
				IF gMM[MC].Admin.NumberAlarm.Stop <= MAX_ALARM THEN
					VAR_PML.Admin.StopReason.ID 		:= UDINT_TO_DINT(gMM[MC].Admin.Alarm[gMM[MC].Admin.NumberAlarm.Stop].ID);
				END_IF
			ELSIF gMM[HANDLING].Admin.TotalAlarm.Stop THEN
				IF gMM[HANDLING].Admin.NumberAlarm.Stop <= MAX_ALARM THEN
					VAR_PML.Admin.StopReason.ID 		:= UDINT_TO_DINT(gMM[HANDLING].Admin.Alarm[gMM[HANDLING].Admin.NumberAlarm.Stop].ID);
				END_IF
			END_IF
			
		COMPLETING:	//PackML state 16
		
			VAR_PML.Admin.StopReason.ID 				:= UDINT_TO_DINT(gMM[MC].Admin.StopReason.ID);
			
			IF NOT VAR_PML.Status.EquipmentInterlock.Blocked AND NOT NOT VAR_PML.Status.EquipmentInterlock.Starved THEN
				VAR_PML.Status.StateCurrent				:= UDINT_TO_DINT(HOLDING);
			ELSE
				VAR_PML.Status.StateCurrent				:= UDINT_TO_DINT(COMPLETING);
			END_IF
		
		COMPLETE:	//PackML state 17
		
			VAR_PML.Admin.StopReason.ID 				:= UDINT_TO_DINT(gMM[MC].Admin.StopReason.ID);
						
			IF NOT VAR_PML.Status.EquipmentInterlock.Blocked AND NOT NOT VAR_PML.Status.EquipmentInterlock.Starved THEN
				VAR_PML.Status.StateCurrent				:= UDINT_TO_DINT(HELD);
			ELSE
				VAR_PML.Status.StateCurrent				:= UDINT_TO_DINT(COMPLETE);
			END_IF	
			
		ELSE
	
			VAR_PML.Status.StateCurrent 				:= UDINT_TO_DINT(gMM[MC].Status.StateCurrent);
			VAR_PML.Admin.StopReason.ID 				:= UDINT_TO_DINT(gMM[MC].Admin.StopReason.ID);
		
	END_CASE
	
	DAPStateCurrent										:= VAR_PML.Status.StateCurrent;
	
	VAR_PML.Status.EquipmentInterlock.Blocked			:= gMM[MC].Status.EquipmentInterlock.Blocked OR gMM[HANDLING].Status.EquipmentInterlock.Blocked;
	VAR_PML.Status.EquipmentInterlock.Starved 			:= gMM[MC].Status.EquipmentInterlock.Starved OR gMM[HANDLING].Status.EquipmentInterlock.Starved;
	
	//Status - Parameter
	VAR_PML.Status.Parameter[1].ID							:= 1;
	VAR_PML.Status.Parameter[1].Name						:= 'OperatorPresence';
	VAR_PML.Status.Parameter[1].Unit						:= '';
	VAR_PML.Status.Parameter[1].Value						:= OperatorPresence;
	
	VAR_PML.Status.Parameter[2].ID							:= 2;
	VAR_PML.Status.Parameter[2].Name						:= 'VAR_PML.Status.Product[1].ProcessVariables[1]';
	VAR_PML.Status.Parameter[2].Unit						:= '';
	VAR_PML.Status.Parameter[2].Value						:= TRUE;
	
	VAR_PML.Status.Parameter[3].ID							:= 3;
	VAR_PML.Status.Parameter[3].Name						:= 'VAR_PML.Status.Product[1].ProcessVariables[2]';
	VAR_PML.Status.Parameter[3].Unit						:= '';
	VAR_PML.Status.Parameter[3].Value						:= FALSE;
	
	VAR_PML.Status.Parameter[4].ID							:= 4;
	VAR_PML.Status.Parameter[4].Name						:= 'VAR_PML.Admin.ProdConsumedCount[1]';
	VAR_PML.Status.Parameter[4].Unit						:= '';
	VAR_PML.Status.Parameter[4].Value						:= MCConfig.Optional.PowerMeter;
	
	VAR_PML.Status.Parameter[5].ID							:= 5;
	VAR_PML.Status.Parameter[5].Name						:= 'VAR_PML.Admin.ProdConsumedCount[2]';
	VAR_PML.Status.Parameter[5].Unit						:= '';
	VAR_PML.Status.Parameter[5].Value						:= MCConfig.Optional.FlowMeter;
	
	VAR_PML.Status.Parameter[6].ID							:= 6;
	VAR_PML.Status.Parameter[6].Name						:= 'VAR_PML.Admin.ProdConsumedCount[3]';
	VAR_PML.Status.Parameter[6].Unit						:= '';
	VAR_PML.Status.Parameter[6].Value						:= FALSE;
	
	VAR_PML.Status.Parameter[7].ID							:= 7;
	VAR_PML.Status.Parameter[7].Name						:= 'VAR_PML.Admin.ProdConsumedCount[4]';
	VAR_PML.Status.Parameter[7].Unit						:= '';
	VAR_PML.Status.Parameter[7].Value						:= FALSE;
	
	VAR_PML.Status.Parameter[8].ID							:= 8;
	VAR_PML.Status.Parameter[8].Name						:= 'VAR_PML.Admin.ProdProcessedCount[1]';
	VAR_PML.Status.Parameter[8].Unit						:= '';
	VAR_PML.Status.Parameter[8].Value						:= TRUE;
	
	VAR_PML.Status.Parameter[9].ID							:= 9;
	VAR_PML.Status.Parameter[9].Name						:= 'VAR_PML.Admin.ProdProcessedCount[2]';
	VAR_PML.Status.Parameter[9].Unit						:= '';
	VAR_PML.Status.Parameter[9].Value						:= TRUE;
	
	VAR_PML.Status.Parameter[10].ID							:= 10;
	VAR_PML.Status.Parameter[10].Name						:= 'VAR_PML.Admin.ProdProcessedCount[3]';
	VAR_PML.Status.Parameter[10].Unit						:= '';
	VAR_PML.Status.Parameter[10].Value						:= TRUE;
	
	VAR_PML.Status.Parameter[11].ID							:= 11;
	VAR_PML.Status.Parameter[11].Name						:= 'VAR_PML.Admin.ProdProcessedCount[4]';
	VAR_PML.Status.Parameter[11].Unit						:= '';
	VAR_PML.Status.Parameter[11].Value						:= FALSE;
	
	VAR_PML.Status.Parameter[12].ID							:= 12;
	VAR_PML.Status.Parameter[12].Name						:= 'VAR_PML.Admin.ProdDefectiveCount[1]';
	VAR_PML.Status.Parameter[12].Unit						:= '';
	VAR_PML.Status.Parameter[12].Value						:= TRUE;
	
	VAR_PML.Status.Parameter[13].ID							:= 13;
	VAR_PML.Status.Parameter[13].Name						:= 'VAR_PML.Admin.ProdDefectiveCount[2]';
	VAR_PML.Status.Parameter[13].Unit						:= '';
	VAR_PML.Status.Parameter[13].Value						:= TRUE;
	
	VAR_PML.Status.Parameter[14].ID							:= 14;
	VAR_PML.Status.Parameter[14].Name						:= 'VAR_PML.Admin.ProdDefectiveCount[3]';
	VAR_PML.Status.Parameter[14].Unit						:= '';
	VAR_PML.Status.Parameter[14].Value						:= TRUE;
	
	VAR_PML.Status.Parameter[15].ID							:= 15;
	VAR_PML.Status.Parameter[15].Name						:= 'VAR_PML.Admin.ProdDefectiveCount[4]';
	VAR_PML.Status.Parameter[15].Unit						:= '';
	VAR_PML.Status.Parameter[15].Value						:= TRUE;
	
	VAR_PML.Status.Parameter[16].ID							:= 16;
	VAR_PML.Status.Parameter[16].Name						:= 'VAR_PML.Admin.ProdDefectiveCount[5]';
	VAR_PML.Status.Parameter[16].Unit						:= '';
	VAR_PML.Status.Parameter[16].Value						:= TRUE;
	
	VAR_PML.Status.Parameter[17].ID							:= 17;
	VAR_PML.Status.Parameter[17].Name						:= 'VAR_PML.Admin.ProdDefectiveCount[6]';
	VAR_PML.Status.Parameter[17].Unit						:= '';
	VAR_PML.Status.Parameter[17].Value						:= TRUE;
	
	VAR_PML.Status.Parameter[18].ID							:= 18;
	VAR_PML.Status.Parameter[18].Name						:= 'VAR_PML.Admin.ProdDefectiveCount[7]';
	VAR_PML.Status.Parameter[18].Unit						:= '';
	VAR_PML.Status.Parameter[18].Value						:= TRUE;
	
	//Status - Product
	VAR_PML.Status.Product[1].ProductID							:= 1;
	
	VAR_PML.Status.Product[1].ProcessVariables[1].ID 			:= 1;
	VAR_PML.Status.Product[1].ProcessVariables[1].Name			:= 'Actual recipe name';
	VAR_PML.Status.Product[1].ProcessVariables[1].Unit			:= '';
	VAR_PML.Status.Product[1].ProcessVariables[1].Value			:= USINT_TO_REAL(gMM[MC].Status.FileManager.RecInUse);
	IF (gMM[MC].Status.FileManager.RecInUse >= 1) AND (gMM[MC].Status.FileManager.RecInUse <= REC_NUM_MAX)  THEN
		VAR_PML.Status.Product[1].ProcessVariables[1].ValueString := (gMM[MC].Status.FileManager.RecName[gMM[MC].Status.FileManager.RecInUse]);
	END_IF
	
	VAR_PML.Status.Product[1].ProcessVariables[2].ID 			:= 2;
	VAR_PML.Status.Product[1].ProcessVariables[2].Name			:= 'SKU';
	VAR_PML.Status.Product[1].ProcessVariables[2].Unit			:= '';
	VAR_PML.Status.Product[1].ProcessVariables[2].Value			:= 0;
	VAR_PML.Status.Product[1].ProcessVariables[2].ValueString	:= '';
	
	VAR_PML.Status.Product[1].ProcessVariables[11].ID 			:= 11;
	VAR_PML.Status.Product[1].ProcessVariables[11].Name			:= 'Pressure infeed';
	VAR_PML.Status.Product[1].ProcessVariables[11].Unit			:= 'mBar';
	VAR_PML.Status.Product[1].ProcessVariables[11].Value		:= UINT_TO_REAL(MCHmi.ActPressure);
	VAR_PML.Status.Product[1].ProcessVariables[11].ValueString	:= '';
	
	VAR_PML.Status.Product[1].ProcessVariables[12].ID 			:= 12;
	VAR_PML.Status.Product[1].ProcessVariables[12].Name			:= 'Instantaneous compressed air flow';
	VAR_PML.Status.Product[1].ProcessVariables[12].Unit			:= 'Nm3/h';
	VAR_PML.Status.Product[1].ProcessVariables[12].Value		:= UDINT_TO_REAL(MCHmi.ActAirFlow);
	VAR_PML.Status.Product[1].ProcessVariables[12].ValueString	:= '';
	
	VAR_PML.Status.Product[1].ProcessVariables[13].ID 			:= 13;
	VAR_PML.Status.Product[1].ProcessVariables[13].Name			:= 'Instantaneous total active power';
	VAR_PML.Status.Product[1].ProcessVariables[13].Unit			:= 'kW';
	VAR_PML.Status.Product[1].ProcessVariables[13].Value		:= UDINT_TO_REAL(MCHmi.ActPower) / 1000.0;
	VAR_PML.Status.Product[1].ProcessVariables[13].ValueString	:= '';
	
	VAR_PML.Status.Product[1].ProcessVariables[14].ID 			:= 14;
	VAR_PML.Status.Product[1].ProcessVariables[14].Name			:= 'Average current';
	VAR_PML.Status.Product[1].ProcessVariables[14].Unit			:= 'A';
	VAR_PML.Status.Product[1].ProcessVariables[14].Value		:= MachPowerMeter.AverageCurrent;
	VAR_PML.Status.Product[1].ProcessVariables[14].ValueString	:= '';
	
	VAR_PML.Status.Product[1].ProcessVariables[15].ID 			:= 15;
	VAR_PML.Status.Product[1].ProcessVariables[15].Name			:= 'Current phase 1';
	VAR_PML.Status.Product[1].ProcessVariables[15].Unit			:= 'A';
	VAR_PML.Status.Product[1].ProcessVariables[15].Value		:= MachPowerMeter.CurrentPhase1;
	VAR_PML.Status.Product[1].ProcessVariables[15].ValueString	:= '';
	
	VAR_PML.Status.Product[1].ProcessVariables[16].ID 			:= 16;
	VAR_PML.Status.Product[1].ProcessVariables[16].Name			:= 'Current phase 2';
	VAR_PML.Status.Product[1].ProcessVariables[16].Unit			:= 'A';
	VAR_PML.Status.Product[1].ProcessVariables[16].Value		:= MachPowerMeter.CurrentPhase2;
	VAR_PML.Status.Product[1].ProcessVariables[16].ValueString	:= '';
	
	VAR_PML.Status.Product[1].ProcessVariables[17].ID 			:= 17;
	VAR_PML.Status.Product[1].ProcessVariables[17].Name			:= 'Current phase 3';
	VAR_PML.Status.Product[1].ProcessVariables[17].Unit			:= 'A';
	VAR_PML.Status.Product[1].ProcessVariables[17].Value		:= MachPowerMeter.CurrentPhase3;
	VAR_PML.Status.Product[1].ProcessVariables[17].ValueString	:= '';
	
	VAR_PML.Status.Product[1].ProcessVariables[18].ID 			:= 18;
	VAR_PML.Status.Product[1].ProcessVariables[18].Name			:= 'Voltage phase 1-2';
	VAR_PML.Status.Product[1].ProcessVariables[18].Unit			:= 'V';
	VAR_PML.Status.Product[1].ProcessVariables[18].Value		:= MachPowerMeter.Voltage12;
	VAR_PML.Status.Product[1].ProcessVariables[18].ValueString	:= '';
	
	VAR_PML.Status.Product[1].ProcessVariables[19].ID 			:= 19;
	VAR_PML.Status.Product[1].ProcessVariables[19].Name			:= 'Voltage phase 2-3';
	VAR_PML.Status.Product[1].ProcessVariables[19].Unit			:= 'V';
	VAR_PML.Status.Product[1].ProcessVariables[19].Value		:= MachPowerMeter.Voltage23;
	VAR_PML.Status.Product[1].ProcessVariables[19].ValueString	:= '';
	
	VAR_PML.Status.Product[1].ProcessVariables[20].ID 			:= 20;
	VAR_PML.Status.Product[1].ProcessVariables[20].Name			:= 'Voltage phase 3-1';
	VAR_PML.Status.Product[1].ProcessVariables[20].Unit			:= 'V';
	VAR_PML.Status.Product[1].ProcessVariables[20].Value		:= MachPowerMeter.Voltage31;
	VAR_PML.Status.Product[1].ProcessVariables[20].ValueString	:= '';
	
	VAR_PML.Status.Product[1].ProcessVariables[21].ID 			:= 21;
	VAR_PML.Status.Product[1].ProcessVariables[21].Name			:= 'Torque value carousel motor';
	VAR_PML.Status.Product[1].ProcessVariables[21].Unit			:= 'Nm';
	IF ADR(MotorDataHandling) <> 0 THEN
		VAR_PML.Status.Product[1].ProcessVariables[21].Value	:= MotorDataHandling.Motor[2].Torque;				//2 - carousel
	END_IF
	VAR_PML.Status.Product[1].ProcessVariables[21].ValueString	:= '';
	
	VAR_PML.Status.Product[1].ProcessVariables[22].ID 			:= 22;
	VAR_PML.Status.Product[1].ProcessVariables[22].Name			:= 'Temperature carousel motor';
	VAR_PML.Status.Product[1].ProcessVariables[22].Unit			:= '°C';
	IF ADR(MotorDataHandling) <> 0 THEN
		VAR_PML.Status.Product[1].ProcessVariables[22].Value	:= MotorDataHandling.Motor[2].MotorTemperature;		//2 - carousel
	END_IF
	VAR_PML.Status.Product[1].ProcessVariables[22].ValueString	:= '';
	
	VAR_PML.Status.Product[1].ProcessVariables[23].ID 			:= 23;
	VAR_PML.Status.Product[1].ProcessVariables[23].Name			:= 'Temperature vacuum pump 1';
	VAR_PML.Status.Product[1].ProcessVariables[23].Unit			:= '°C';
	VAR_PML.Status.Product[1].ProcessVariables[23].Value		:= gRollInterface[1].Status.VacuumData.VacPumpTemp;
	VAR_PML.Status.Product[1].ProcessVariables[23].ValueString	:= '';
	
	VAR_PML.Status.Product[1].ProcessVariables[24].ID 			:= 24;
	VAR_PML.Status.Product[1].ProcessVariables[24].Name			:= 'Temperature drum motor 1';
	VAR_PML.Status.Product[1].ProcessVariables[24].Unit			:= '°C';
	VAR_PML.Status.Product[1].ProcessVariables[24].Value		:= gRollInterface[1].Status.MotorData.Motor[5].MotorTemperature;		//5 - drum
	VAR_PML.Status.Product[1].ProcessVariables[24].ValueString	:= '';
	
	VAR_PML.Status.Product[1].ProcessVariables[25].ID 			:= 25;
	VAR_PML.Status.Product[1].ProcessVariables[25].Name			:= 'Temperature glue channel 1';
	VAR_PML.Status.Product[1].ProcessVariables[25].Unit			:= '°C';
	VAR_PML.Status.Product[1].ProcessVariables[25].Value		:= gRollInterface[1].Status.HeatingData.GlueChannel;
	VAR_PML.Status.Product[1].ProcessVariables[25].ValueString	:= '';
	
	VAR_PML.Status.Product[1].ProcessVariables[26].ID 			:= 26;
	VAR_PML.Status.Product[1].ProcessVariables[26].Name			:= 'Temperature vacuum pump 2';
	VAR_PML.Status.Product[1].ProcessVariables[26].Unit			:= '°C';
	VAR_PML.Status.Product[1].ProcessVariables[26].Value		:= gRollInterface[2].Status.VacuumData.VacPumpTemp;
	VAR_PML.Status.Product[1].ProcessVariables[26].ValueString	:= '';
	
	VAR_PML.Status.Product[1].ProcessVariables[27].ID 			:= 27;
	VAR_PML.Status.Product[1].ProcessVariables[27].Name			:= 'Temperature drum motor 2';
	VAR_PML.Status.Product[1].ProcessVariables[27].Unit			:= '°C';
	VAR_PML.Status.Product[1].ProcessVariables[27].Value		:= gRollInterface[2].Status.MotorData.Motor[5].MotorTemperature;		//5 - drum
	VAR_PML.Status.Product[1].ProcessVariables[27].ValueString	:= '';
	
	VAR_PML.Status.Product[1].ProcessVariables[28].ID 			:= 28;
	VAR_PML.Status.Product[1].ProcessVariables[28].Name			:= 'Temperature glue channel 2';
	VAR_PML.Status.Product[1].ProcessVariables[28].Unit			:= '°C';
	VAR_PML.Status.Product[1].ProcessVariables[28].Value		:= gRollInterface[2].Status.HeatingData.GlueChannel;
	VAR_PML.Status.Product[1].ProcessVariables[28].ValueString	:= '';
	
	VAR_PML.Status.Product[1].ProcessVariables[29].ID 			:= 29;
	VAR_PML.Status.Product[1].ProcessVariables[29].Name			:= 'Temperature vacuum pump 3';
	VAR_PML.Status.Product[1].ProcessVariables[29].Unit			:= '°C';
	VAR_PML.Status.Product[1].ProcessVariables[29].Value		:= gRollInterface[3].Status.VacuumData.VacPumpTemp;
	VAR_PML.Status.Product[1].ProcessVariables[29].ValueString	:= '';
	
	VAR_PML.Status.Product[1].ProcessVariables[30].ID 			:= 30;
	VAR_PML.Status.Product[1].ProcessVariables[30].Name			:= 'Temperature drum motor 3';
	VAR_PML.Status.Product[1].ProcessVariables[30].Unit			:= '°C';
	VAR_PML.Status.Product[1].ProcessVariables[30].Value		:= gRollInterface[3].Status.MotorData.Motor[5].MotorTemperature;		//5 - drum
	VAR_PML.Status.Product[1].ProcessVariables[30].ValueString	:= '';
	
	VAR_PML.Status.Product[1].ProcessVariables[31].ID 			:= 31;
	VAR_PML.Status.Product[1].ProcessVariables[31].Name			:= 'Temperature glue channel 3';
	VAR_PML.Status.Product[1].ProcessVariables[31].Unit			:= '°C';
	VAR_PML.Status.Product[1].ProcessVariables[31].Value		:= gRollInterface[3].Status.HeatingData.GlueChannel;
	VAR_PML.Status.Product[1].ProcessVariables[31].ValueString	:= '';
	
	//Admin - Parameter
	VAR_PML.Admin.Parameter[1].ID		:= 1;
	VAR_PML.Admin.Parameter[1].Name		:= 'VAR_PML version';
	VAR_PML.Admin.Parameter[1].Unit		:= 'PMLv';
	VAR_PML.Admin.Parameter[1].Value	:= 1.0;
	
	VAR_PML.Admin.Parameter[2].ID		:= 2;
	VAR_PML.Admin.Parameter[2].Name		:= 'PowerOnTime';
	VAR_PML.Admin.Parameter[2].Unit		:= 's';
	VAR_PML.Admin.Parameter[2].Value	:= UDINT_TO_REAL(MCStats.MachineTime.Tot * 60);
	
	VAR_PML.Admin.Parameter[3].ID		:= 3;
	VAR_PML.Admin.Parameter[3].Name		:= 'CumulRunningTime';
	VAR_PML.Admin.Parameter[3].Unit		:= 's';
	VAR_PML.Admin.Parameter[3].Value	:= UDINT_TO_REAL(MCStats.ProductionTime.Tot * 60);	
	
	//Admin - Stop
	VAR_PML.Admin.StopReason.Value 		:= UDINT_TO_DINT(gMM[MC].Admin.StopReason.Value);
	
	//Admin - Mode/State cumulative time
	VAR_PML.Admin.ModeCumulativeTime[MODE_AUTO]					:= UDINT_TO_DINT(gMM[0].Admin.ModeCumulativeTime[MODE_AUTO]);	
	VAR_PML.Admin.ModeCumulativeTime[MODE_JOG]					:= UDINT_TO_DINT(gMM[0].Admin.ModeCumulativeTime[MODE_JOG]);
	VAR_PML.Admin.ModeCumulativeTime[MODE_MANUAL]				:= UDINT_TO_DINT(gMM[0].Admin.ModeCumulativeTime[MODE_MANUAL]);
	
	VAR_PML.Admin.StateCumulativeTime[MODE_AUTO,CLEARING]		:= gMM[0].Admin.StateCumulativeTime[MODE_AUTO,CLEARING];
	VAR_PML.Admin.StateCumulativeTime[MODE_AUTO,STOPPED]		:= gMM[0].Admin.StateCumulativeTime[MODE_AUTO,STOPPED];
	VAR_PML.Admin.StateCumulativeTime[MODE_AUTO,STARTING]		:= gMM[0].Admin.StateCumulativeTime[MODE_AUTO,STARTING];
	VAR_PML.Admin.StateCumulativeTime[MODE_AUTO,IDLE]			:= gMM[0].Admin.StateCumulativeTime[MODE_AUTO,IDLE];
	VAR_PML.Admin.StateCumulativeTime[MODE_AUTO,SUSPENDED]		:= gMM[0].Admin.StateCumulativeTime[MODE_AUTO,SUSPENDED];
	VAR_PML.Admin.StateCumulativeTime[MODE_AUTO,EXECUTE]		:= gMM[0].Admin.StateCumulativeTime[MODE_AUTO,EXECUTE];
	VAR_PML.Admin.StateCumulativeTime[MODE_AUTO,STOPPING]		:= gMM[0].Admin.StateCumulativeTime[MODE_AUTO,STOPPING];
	VAR_PML.Admin.StateCumulativeTime[MODE_AUTO,ABORTING]		:= gMM[0].Admin.StateCumulativeTime[MODE_AUTO,ABORTING];
	VAR_PML.Admin.StateCumulativeTime[MODE_AUTO,ABORTED]		:= gMM[0].Admin.StateCumulativeTime[MODE_AUTO,ABORTED];
	VAR_PML.Admin.StateCumulativeTime[MODE_AUTO,HOLDING]		:= gMM[0].Admin.StateCumulativeTime[MODE_AUTO,HOLDING];
	VAR_PML.Admin.StateCumulativeTime[MODE_AUTO,HELD]			:= gMM[0].Admin.StateCumulativeTime[MODE_AUTO,HELD];
	VAR_PML.Admin.StateCumulativeTime[MODE_AUTO,UNHOLDING]		:= gMM[0].Admin.StateCumulativeTime[MODE_AUTO,UNHOLDING];
	VAR_PML.Admin.StateCumulativeTime[MODE_AUTO,SUSPENDING]		:= gMM[0].Admin.StateCumulativeTime[MODE_AUTO,SUSPENDING];
	VAR_PML.Admin.StateCumulativeTime[MODE_AUTO,UNSUSPENDING]	:= gMM[0].Admin.StateCumulativeTime[MODE_AUTO,UNSUSPENDING];
	VAR_PML.Admin.StateCumulativeTime[MODE_AUTO,RESETTING]		:= gMM[0].Admin.StateCumulativeTime[MODE_AUTO,RESETTING];
	VAR_PML.Admin.StateCumulativeTime[MODE_AUTO,COMPLETING]		:= gMM[0].Admin.StateCumulativeTime[MODE_AUTO,COMPLETING];
	VAR_PML.Admin.StateCumulativeTime[MODE_AUTO,COMPLETE]		:= gMM[0].Admin.StateCumulativeTime[MODE_AUTO,COMPLETE];
	
	VAR_PML.Admin.StateCumulativeTime[MODE_JOG,CLEARING]		:= gMM[0].Admin.StateCumulativeTime[MODE_JOG,CLEARING];
	VAR_PML.Admin.StateCumulativeTime[MODE_JOG,STOPPED]			:= gMM[0].Admin.StateCumulativeTime[MODE_JOG,STOPPED];
	VAR_PML.Admin.StateCumulativeTime[MODE_JOG,STARTING]		:= gMM[0].Admin.StateCumulativeTime[MODE_JOG,STARTING];
	VAR_PML.Admin.StateCumulativeTime[MODE_JOG,IDLE]			:= gMM[0].Admin.StateCumulativeTime[MODE_JOG,IDLE];
	VAR_PML.Admin.StateCumulativeTime[MODE_JOG,SUSPENDED]		:= gMM[0].Admin.StateCumulativeTime[MODE_JOG,SUSPENDED];
	VAR_PML.Admin.StateCumulativeTime[MODE_JOG,EXECUTE]			:= gMM[0].Admin.StateCumulativeTime[MODE_JOG,EXECUTE];
	VAR_PML.Admin.StateCumulativeTime[MODE_JOG,STOPPING]		:= gMM[0].Admin.StateCumulativeTime[MODE_JOG,STOPPING];
	VAR_PML.Admin.StateCumulativeTime[MODE_JOG,ABORTING]		:= gMM[0].Admin.StateCumulativeTime[MODE_JOG,ABORTING];
	VAR_PML.Admin.StateCumulativeTime[MODE_JOG,ABORTED]			:= gMM[0].Admin.StateCumulativeTime[MODE_JOG,ABORTED];
	VAR_PML.Admin.StateCumulativeTime[MODE_JOG,HOLDING]			:= gMM[0].Admin.StateCumulativeTime[MODE_JOG,HOLDING];
	VAR_PML.Admin.StateCumulativeTime[MODE_JOG,HELD]			:= gMM[0].Admin.StateCumulativeTime[MODE_JOG,HELD];
	VAR_PML.Admin.StateCumulativeTime[MODE_JOG,UNHOLDING]		:= gMM[0].Admin.StateCumulativeTime[MODE_JOG,UNHOLDING];
	VAR_PML.Admin.StateCumulativeTime[MODE_JOG,SUSPENDING]		:= gMM[0].Admin.StateCumulativeTime[MODE_JOG,SUSPENDING];
	VAR_PML.Admin.StateCumulativeTime[MODE_JOG,UNSUSPENDING]	:= gMM[0].Admin.StateCumulativeTime[MODE_JOG,UNSUSPENDING];
	VAR_PML.Admin.StateCumulativeTime[MODE_JOG,RESETTING]		:= gMM[0].Admin.StateCumulativeTime[MODE_JOG,RESETTING];
	VAR_PML.Admin.StateCumulativeTime[MODE_JOG,COMPLETING]		:= gMM[0].Admin.StateCumulativeTime[MODE_JOG,COMPLETING];
	VAR_PML.Admin.StateCumulativeTime[MODE_JOG,COMPLETE]		:= gMM[0].Admin.StateCumulativeTime[MODE_JOG,COMPLETE];
	
	VAR_PML.Admin.StateCumulativeTime[MODE_MANUAL,CLEARING]		:= gMM[0].Admin.StateCumulativeTime[MODE_MANUAL,CLEARING];
	VAR_PML.Admin.StateCumulativeTime[MODE_MANUAL,STOPPED]		:= gMM[0].Admin.StateCumulativeTime[MODE_MANUAL,STOPPED];
	VAR_PML.Admin.StateCumulativeTime[MODE_MANUAL,STARTING]		:= gMM[0].Admin.StateCumulativeTime[MODE_MANUAL,STARTING];
	VAR_PML.Admin.StateCumulativeTime[MODE_MANUAL,IDLE]			:= gMM[0].Admin.StateCumulativeTime[MODE_MANUAL,IDLE];
	VAR_PML.Admin.StateCumulativeTime[MODE_MANUAL,SUSPENDED]	:= gMM[0].Admin.StateCumulativeTime[MODE_MANUAL,SUSPENDED];
	VAR_PML.Admin.StateCumulativeTime[MODE_MANUAL,EXECUTE]		:= gMM[0].Admin.StateCumulativeTime[MODE_MANUAL,EXECUTE];
	VAR_PML.Admin.StateCumulativeTime[MODE_MANUAL,STOPPING]		:= gMM[0].Admin.StateCumulativeTime[MODE_MANUAL,STOPPING];
	VAR_PML.Admin.StateCumulativeTime[MODE_MANUAL,ABORTING]		:= gMM[0].Admin.StateCumulativeTime[MODE_MANUAL,ABORTING];
	VAR_PML.Admin.StateCumulativeTime[MODE_MANUAL,ABORTED]		:= gMM[0].Admin.StateCumulativeTime[MODE_MANUAL,ABORTED];
	VAR_PML.Admin.StateCumulativeTime[MODE_MANUAL,HOLDING]		:= gMM[0].Admin.StateCumulativeTime[MODE_MANUAL,HOLDING];
	VAR_PML.Admin.StateCumulativeTime[MODE_MANUAL,HELD]			:= gMM[0].Admin.StateCumulativeTime[MODE_MANUAL,HELD];
	VAR_PML.Admin.StateCumulativeTime[MODE_MANUAL,UNHOLDING]	:= gMM[0].Admin.StateCumulativeTime[MODE_MANUAL,UNHOLDING];
	VAR_PML.Admin.StateCumulativeTime[MODE_MANUAL,SUSPENDING]	:= gMM[0].Admin.StateCumulativeTime[MODE_MANUAL,SUSPENDING];
	VAR_PML.Admin.StateCumulativeTime[MODE_MANUAL,UNSUSPENDING]	:= gMM[0].Admin.StateCumulativeTime[MODE_MANUAL,UNSUSPENDING];
	VAR_PML.Admin.StateCumulativeTime[MODE_MANUAL,RESETTING]	:= gMM[0].Admin.StateCumulativeTime[MODE_MANUAL,RESETTING];
	VAR_PML.Admin.StateCumulativeTime[MODE_MANUAL,COMPLETING]	:= gMM[0].Admin.StateCumulativeTime[MODE_MANUAL,COMPLETING];
	VAR_PML.Admin.StateCumulativeTime[MODE_MANUAL,COMPLETE]		:= gMM[0].Admin.StateCumulativeTime[MODE_MANUAL,COMPLETE];
	
	//Admin - Production consumed counter
	VAR_PML.Admin.ProdConsumedCount[1].ID				:= 1;
	VAR_PML.Admin.ProdConsumedCount[1].Name				:= 'Electrical consumption';
	VAR_PML.Admin.ProdConsumedCount[1].Unit				:= 'kWh';
	VAR_PML.Admin.ProdConsumedCount[1].Count 			:= UDINT_TO_DINT(MCStats.PowerMeter.Partial);
	VAR_PML.Admin.ProdConsumedCount[1].AccCount			:= UDINT_TO_DINT(MCStats.PowerMeter.Tot);
	
	VAR_PML.Admin.ProdConsumedCount[2].ID				:= 2;
	VAR_PML.Admin.ProdConsumedCount[2].Name				:= 'Air consumption LPCA';
	VAR_PML.Admin.ProdConsumedCount[2].Unit				:= 'Nm3';
	VAR_PML.Admin.ProdConsumedCount[2].Count 			:= UDINT_TO_DINT(MCStats.FlowMeter.Partial);
	VAR_PML.Admin.ProdConsumedCount[2].AccCount			:= UDINT_TO_DINT(MCStats.FlowMeter.Tot);
	
	VAR_PML.Admin.ProdConsumedCount[3].ID				:= 3;
	VAR_PML.Admin.ProdConsumedCount[3].Name				:= 'Water consumption';
	VAR_PML.Admin.ProdConsumedCount[3].Unit				:= 'm3';
	VAR_PML.Admin.ProdConsumedCount[3].Count 			:= 0;
	VAR_PML.Admin.ProdConsumedCount[3].AccCount			:= 0;
	
	VAR_PML.Admin.ProdConsumedCount[4].ID				:= 4;
	VAR_PML.Admin.ProdConsumedCount[4].Name				:= 'Air consumption HPCA';
	VAR_PML.Admin.ProdConsumedCount[4].Unit				:= 'm3';
	VAR_PML.Admin.ProdConsumedCount[4].Count 			:= 0;
	VAR_PML.Admin.ProdConsumedCount[4].AccCount			:= 0;
	
	//Admin - Production processed counter
	VAR_PML.Admin.ProdProcessedCount[1].ID				:= 1;
	VAR_PML.Admin.ProdProcessedCount[1].Name			:= 'Bottles produced';
	VAR_PML.Admin.ProdProcessedCount[1].Unit			:= 'bottles';
	VAR_PML.Admin.ProdProcessedCount[1].Count 			:= UDINT_TO_DINT(MCStats.Bottle.Partial + MCStats.Reject.Partial);
	VAR_PML.Admin.ProdProcessedCount[1].AccCount 		:= UDINT_TO_DINT(MCStats.Bottle.Tot + MCStats.Reject.Tot);
	
	VAR_PML.Admin.ProdProcessedCount[2].ID				:= 2;
	VAR_PML.Admin.ProdProcessedCount[2].Name			:= 'Bottles lost in carousel';
	VAR_PML.Admin.ProdProcessedCount[2].Unit			:= 'bottles';
	VAR_PML.Admin.ProdProcessedCount[2].Count 			:= UDINT_TO_DINT(MCStats.BottlesLost.Partial);
	VAR_PML.Admin.ProdProcessedCount[2].AccCount 		:= UDINT_TO_DINT(MCStats.BottlesLost.Tot);
	
	VAR_PML.Admin.ProdProcessedCount[3].ID				:= 3;
	VAR_PML.Admin.ProdProcessedCount[3].Name			:= 'Bottles produced without rejects';
	VAR_PML.Admin.ProdProcessedCount[3].Unit			:= 'bottles';
	VAR_PML.Admin.ProdProcessedCount[3].Count 			:= UDINT_TO_DINT(MCStats.Bottle.Partial);
	VAR_PML.Admin.ProdProcessedCount[3].AccCount 		:= UDINT_TO_DINT(MCStats.Bottle.Tot);
	
	//Admin - Production defective counter
	VAR_PML.Admin.ProdDefectiveCount[1].ID				:= 1;
	VAR_PML.Admin.ProdDefectiveCount[1].Name			:= 'Total Rejects';
	VAR_PML.Admin.ProdDefectiveCount[1].Unit			:= 'bottles';
	VAR_PML.Admin.ProdDefectiveCount[1].Count 			:= UDINT_TO_DINT(MCStats.Reject.Partial);
	VAR_PML.Admin.ProdDefectiveCount[1].AccCount 		:= UDINT_TO_DINT(MCStats.Reject.Tot);
	
	VAR_PML.Admin.ProdDefectiveCount[2].ID				:= 2;
	VAR_PML.Admin.ProdDefectiveCount[2].Name			:= 'Bottles ejected due to bad inversion';
	VAR_PML.Admin.ProdDefectiveCount[2].Unit			:= 'bottles';
	VAR_PML.Admin.ProdDefectiveCount[2].Count 			:= UDINT_TO_DINT(MCStats.RejectIbb.Partial);
	VAR_PML.Admin.ProdDefectiveCount[2].AccCount 		:= UDINT_TO_DINT(MCStats.RejectIbb.Tot);
	
	VAR_PML.Admin.ProdDefectiveCount[3].ID				:= 3;
	VAR_PML.Admin.ProdDefectiveCount[3].Name			:= 'Hole in the bottles';
	VAR_PML.Admin.ProdDefectiveCount[3].Unit			:= 'bottles';
	VAR_PML.Admin.ProdDefectiveCount[3].Count 			:= UDINT_TO_DINT(MCStats.RejectHole.Partial);
	VAR_PML.Admin.ProdDefectiveCount[3].AccCount 		:= UDINT_TO_DINT(MCStats.RejectHole.Tot);
	
	VAR_PML.Admin.ProdDefectiveCount[4].ID				:= 4;
	VAR_PML.Admin.ProdDefectiveCount[4].Name			:= 'Bottles ejected by external reject';
	VAR_PML.Admin.ProdDefectiveCount[4].Unit			:= 'bottles';
	VAR_PML.Admin.ProdDefectiveCount[4].Count 			:= UDINT_TO_DINT(MCStats.RejectExt.Partial);
	VAR_PML.Admin.ProdDefectiveCount[4].AccCount 		:= UDINT_TO_DINT(MCStats.RejectExt.Tot);
	
	VAR_PML.Admin.ProdDefectiveCount[5].ID				:= 5;											//Reserved

	VAR_PML.Admin.ProdDefectiveCount[6].ID				:= 6;
	VAR_PML.Admin.ProdDefectiveCount[6].Name			:= 'Bottles ejected to due fault on station';
	VAR_PML.Admin.ProdDefectiveCount[6].Unit			:= 'bottles';
	VAR_PML.Admin.ProdDefectiveCount[6].Count 			:= UDINT_TO_DINT(MCStats.RejectGroup.Partial);
	VAR_PML.Admin.ProdDefectiveCount[6].AccCount 		:= UDINT_TO_DINT(MCStats.RejectGroup.Tot);
	
	VAR_PML.Admin.ProdDefectiveCount[7].ID				:= 7;
	VAR_PML.Admin.ProdDefectiveCount[7].Name			:= 'Bottles ejected manually';
	VAR_PML.Admin.ProdDefectiveCount[7].Unit			:= 'bottles';
	VAR_PML.Admin.ProdDefectiveCount[7].Count 			:= UDINT_TO_DINT(MCStats.RejectManual.Partial);
	VAR_PML.Admin.ProdDefectiveCount[7].AccCount 		:= UDINT_TO_DINT(MCStats.RejectManual.Tot);
	
	VAR_PML.Admin.ProdDefectiveCount[8].ID				:= 8;
	VAR_PML.Admin.ProdDefectiveCount[8].Name			:= 'Bottles ejected by Pyrometer request';
	VAR_PML.Admin.ProdDefectiveCount[8].Unit			:= 'bottles';
	VAR_PML.Admin.ProdDefectiveCount[8].Count 			:= UDINT_TO_DINT(MCStats.RejectPyrometer.Partial);
	VAR_PML.Admin.ProdDefectiveCount[8].AccCount 		:= UDINT_TO_DINT(MCStats.RejectPyrometer.Tot);
	
	VAR_PML.Admin.ProdDefectiveCount[9].ID				:= 9;											//Reserved

	VAR_PML.Admin.ProdDefectiveCount[10].ID				:= 10;
	VAR_PML.Admin.ProdDefectiveCount[10].Name			:= 'Bottles ejected for label check';
	VAR_PML.Admin.ProdDefectiveCount[10].Unit			:= 'bottles';
	VAR_PML.Admin.ProdDefectiveCount[10].Count 			:= UDINT_TO_DINT(MCStats.RejectLabelCheck.Partial);
	VAR_PML.Admin.ProdDefectiveCount[10].AccCount 		:= UDINT_TO_DINT(MCStats.RejectLabelCheck.Tot);	
	
END_ACTION
