
PROGRAM _CYCLIC
	
	//////////////////////////////////////////
	//
	//	EIT MANAGEMENT
	//

	
	//////////////////////////////////////////////////////////////////////////////
	//
	//	VAR_EIT (Compliant with EIT Plug and run specification V5)
	//

	IF NOT gMM[MC].Status.InitDone THEN
		VAR_EIT.Reason	:= 200200;								//Machine booting

	ELSIF gMM[MC].Status.UnitModeCurrent = MODE_AUTO THEN
		IF R_StopBit.Q THEN
			IF gMM[MC].Admin.StopReason.ID <> 0 THEN
				VAR_EIT.Reason	:= gMM[MC].Admin.StopReason.ID;	//Alarm reason code
			ELSE
				VAR_EIT.Reason	:= 9999;						//Catch all
			END_IF
		
		ELSIF NOT VAR_EIT.StopBit THEN
			VAR_EIT.Reason	:= 0;
		END_IF
		
	ELSIF gMM[MC].Status.UnitModeCurrent = MODE_JOG THEN
		IF NOT VAR_EIT.StopBit THEN
			VAR_EIT.Reason	:= 200070;							//Alarm jog mode active
		END_IF
		
	ELSIF gMM[MC].Status.UnitModeCurrent = MODE_MANUAL THEN
		IF NOT VAR_EIT.StopBit THEN
			VAR_EIT.Reason	:= 200071;							//Alarm manual mode active
		END_IF
	
	ELSE
		VAR_EIT.Reason	:= 9999;								//Catch all

	END_IF
	
	VAR_EIT.StopBit	:= gMM[MC].Status.UnitModeCurrent <> MODE_AUTO OR (GateCmdClose AND gMM[MC].Admin.StopReason.ID <> 0)  OR gMachineStopped OR NOT gMM[MC].Status.InitDone;
	
	R_StopBit.CLK	:= VAR_EIT.StopBit;
	R_StopBit();
	
	//need to wait from EIT
	VAR_EIT.UnitPerCount 		:= 0; // machine production
	VAR_EIT.Format 				:= 'format' ;// format of the label 
	VAR_EIT.SKU 				:= USINT_TO_INT(gMM[MC].Status.FileManager.RecInUse);

	OperatorPresence 			:= gMM[MC].Status.RemoteInterface.OperatorPresence;
	FOR i := 0 TO MAX_BAY - 1 DO
		FOR j := 0 TO 1 DO
			IF gMM[GROUP1_1+i+j*10].Enable THEN 
				OperatorPresence	:= OperatorPresence OR gMM[GROUP1_1+i+j*10].Status.RemoteInterface.OperatorPresence;
			END_IF
		END_FOR
	END_FOR
	
	VAR_EIT.OperatorPresence 	:= OperatorPresence;
	
	//Management speed
	IF VAR_EIT.StopBit THEN
		VAR_EIT.ProductionSpeed := 0;
	ELSE
		VAR_EIT.ProductionSpeed := gMM[MC].Status.CurMachSpeed;
	END_IF
	VAR_EIT.SetSpeed 			:= gMM[MC].Admin.MachDesignSpeed;
	
	IF (gMM[MC].Status.FileManager.RecInUse >= 1) AND (gMM[MC].Status.FileManager.RecInUse <= REC_NUM_MAX)  THEN
		VAR_EIT.RecipeName := (gMM[MC].Status.FileManager.RecName[gMM[MC].Status.FileManager.RecInUse]);
	END_IF;
	
	//Labeller Total Count - Prioritized mode
	VAR_EIT.Count.BottleOut						:= MCStats.Bottle.Tot;						//Total number of bottle labeled
	VAR_EIT.Count.BottleEjectManually 			:= MCStats.Eit.RejectManual.Tot;			//Total bottle ejected manually
	VAR_EIT.Count.InfeedCount					:= MCStats.Infeed.Tot;						//Total infeed of the machine
	VAR_EIT.Count.LabelMiss						:= MCStats.Eit.RejectLabelCheck.Tot;		//Total label missing
	VAR_EIT.Count.BottleEjectForProcess 		:= 0;										//Total bottle ejected by filler request
	VAR_EIT.Count.BottleEjectForQuality			:= MCStats.Eit.RejectHole.Tot;				//Total hole in the bottle
	VAR_EIT.Count.BottleEjectedReject1			:= 0;										//Total bottle ejected by ejector 1 
	VAR_EIT.Count.BottleEjectedReject2			:= 0;										//Total bottle ejected by ejector 2 (in rare case)
	VAR_EIT.Count.LSEjectedForFault				:= MCStats.RejectGroup.Tot;					//Toal bottle ejected to due fault on station
	VAR_EIT.Count.PowerMeter					:= MCStats.PowerMeter.Tot;					//Total cumulative active power (kWh)
	VAR_EIT.Count.FlowMeter						:= MCStats.FlowMeter.Tot;					//Total cumulative compressed air flow (Nm3)
	
	//Labeller Partial Count - Prioritized mode
	VAR_EIT.CountPartial.BottleOut				:= MCStats.Bottle.Partial;					//Partial number of bottle labeled
	VAR_EIT.CountPartial.BottleEjectManually 	:= MCStats.Eit.RejectManual.Tot;			//Partial bottle ejected manually
	VAR_EIT.CountPartial.InfeedCount			:= MCStats.Infeed.Partial;					//Partial infeed of the machine
	VAR_EIT.CountPartial.LabelMiss				:= MCStats.Eit.RejectLabelCheck.Partial;	//Partial label missing
	VAR_EIT.CountPartial.BottleEjectForProcess 	:= 0;										//Partial bottle ejected by filler request
	VAR_EIT.CountPartial.BottleEjectForQuality	:= MCStats.Eit.RejectHole.Partial;			//Partial hole in the bottle
	VAR_EIT.CountPartial.BottleEjectedReject1	:= 0;										//Partial bottle ejected by ejector 1 
	VAR_EIT.CountPartial.BottleEjectedReject2	:= 0;										//Partial bottle ejected by ejector 2 (in rare case)
	VAR_EIT.CountPartial.LSEjectedForFault		:= MCStats.Eit.RejectGroup.Partial;			//Partial bottle ejected to due fault on station
	VAR_EIT.CountPartial.PowerMeter				:= MCStats.PowerMeter.Partial;				//Partial cumulative active power (kWh)
	VAR_EIT.CountPartial.FlowMeter				:= MCStats.FlowMeter.Partial;				//Partial cumulative compressed air flow (Nm3)
	
	//Labeller Total Count - Not prioritized mode
	VAR_EIT.CountV2.BottleOut					:= MCStats.Bottle.Tot;						//Total number of bottle labeled
	VAR_EIT.CountV2.BottleEjectManually 		:= MCStats.RejectManual.Tot;				//Total bottle ejected manually
	VAR_EIT.CountV2.InfeedCount					:= MCStats.Infeed.Tot;						//Total infeed of the machine
	VAR_EIT.CountV2.LabelMiss					:= MCStats.RejectLabelCheck.Tot;			//Total label missing
	VAR_EIT.CountV2.BottleEjectForProcess 		:= 0;										//Total bottle ejected by filler request
	VAR_EIT.CountV2.BottleEjectForQuality		:= MCStats.RejectHole.Tot;					//Total hole in the bottle
	VAR_EIT.CountV2.BottleEjectedReject1		:= 0;										//Total bottle ejected by ejector 1 
	VAR_EIT.CountV2.BottleEjectedReject2		:= 0;										//Total bottle ejected by ejector 2 (in rare case)
	VAR_EIT.CountV2.LSEjectedForFault			:= MCStats.RejectGroup.Tot;					//Total bottle ejected to due fault on station
	VAR_EIT.CountV2.PowerMeter					:= MCStats.PowerMeter.Tot;					//Total cumulative total active power (kWh)
	VAR_EIT.CountV2.FlowMeter					:= MCStats.FlowMeter.Tot;					//Total cumulative compressed air flow (Nm3)
	
	//Labeller Partial Count - Not prioritized mode
	VAR_EIT.CountPartialV2.BottleOut				:= MCStats.Bottle.Partial;				//Partial number of bottle labeled
	VAR_EIT.CountPartialV2.BottleEjectManually 		:= MCStats.RejectManual.Partial;		//Partial bottle ejected manually
	VAR_EIT.CountPartialV2.InfeedCount				:= MCStats.Infeed.Partial;				//Partial infeed of the machine
	VAR_EIT.CountPartialV2.LabelMiss				:= MCStats.RejectLabelCheck.Partial;	//Partial label missing
	VAR_EIT.CountPartialV2.BottleEjectForProcess 	:= 0;									//Partial bottle ejected by filler request
	VAR_EIT.CountPartialV2.BottleEjectForQuality	:= MCStats.RejectHole.Partial;			//Partial hole in the bottle
	VAR_EIT.CountPartialV2.BottleEjectedReject1		:= 0;									//Partial bottle ejected by ejector 1 
	VAR_EIT.CountPartialV2.BottleEjectedReject2		:= 0;									//Partial bottle ejected by ejector 2 (in rare case)
	VAR_EIT.CountPartialV2.LSEjectedForFault		:= MCStats.RejectGroup.Partial;			//Partial bottle ejected to due fault on station
	VAR_EIT.CountPartialV2.PowerMeter				:= MCStats.PowerMeter.Partial;			//Partial cumulative total active power (kWh)
	VAR_EIT.CountPartialV2.FlowMeter				:= MCStats.FlowMeter.Partial;			//Partial cumulative compressed air flow (Nm3)
	
	//Measure
	VAR_EIT.Measure.PressureInfeed				:= MCHmi.ActPressure;						//Pressure infeed of the machine (mBar)
	VAR_EIT.Measure.PowerMeter					:= UDINT_TO_UINT(MCHmi.ActPower / 1000);	//Instantaneous total active power (kW)
	VAR_EIT.Measure.FlowMeter					:= UDINT_TO_UINT(MCHmi.ActAirFlow);			//Instantaneous compressed air flow (Nm3/h)
	
	//OMAC
	VAR_PackMLv30.Admin.Alarm.Value	 			:= gMM[MC].Admin.StopReason.Value;
	VAR_PackMLv30.Status.StateCurrent			:= gMM[MC].Status.StateCurrent;
	VAR_PackMLv30.Status.UnitModeCurrent 		:= gMM[MC].Status.UnitModeCurrent;

	//Call routines
	ACT_Changeover;
	ACT_WS;
	ACT_DAP;
	
END_PROGRAM
