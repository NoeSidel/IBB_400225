
ACTION ACT_Stats: 

	//Bottles produced with recipe in run
	RecInUse	:= gMM[MC].Status.FileManager.RecInUse;
	IF RecInUse > REC_NUM_MAX THEN
		RecInUse	:= 0;
	END_IF
		
	RecInEdit	:= gMM[MC].Status.FileManager.RecInEdit;
	IF RecInEdit > REC_NUM_MAX THEN
		RecInEdit	:= 0;
	END_IF

	MCStats.RecipeCount[0].Tot	:= MCStats.RecipeCount[RecInEdit].Tot;			//Copy value to position 0 of array for the HMI

	BottleShiftPos	:= 1;
	
	//Populate counters
	IF BeginOfStep AND BottleShiftPos <= SHIFT_LEN_MAX THEN
		//Sample shift register
		BottleSample	:= gShiftBottle[BottleShiftPos];
		
		//Bottles entered
		IF MCStats.Infeed.Enable AND BottleSample THEN
			MCStats.Infeed.Tot		:= MCStats.Infeed.Tot + 1;
			MCStats.Infeed.Partial	:= MCStats.Infeed.Partial + 1;
		END_IF
	END_IF
	
	
	BottleShiftPos	:= MCConfig.Shift.StepCarouselEmpty;
	
	//Populate counters
	IF BeginOfStep AND BottleShiftPos <= SHIFT_LEN_MAX THEN
		//Sample shift register
		BottleSample	:= gShiftBottle[BottleShiftPos];
		RejectSample	:= gShiftReject[BottleShiftPos];
		Rejected		:= RejectSample.REJ_REJEXT;
	
		//Bottles produced
		IF MCStats.Bottle.Enable AND BottleSample THEN
			MCStats.Bottle.Tot		:= MCStats.Bottle.Tot + 1;
			MCStats.Bottle.Partial	:= MCStats.Bottle.Partial + 1;
		END_IF
		
		//Bottles produced with recipe in run
		IF MCStats.RecipeCount[RecInUse].Enable AND BottleSample THEN
			MCStats.RecipeCount[RecInUse].Tot	:= MCStats.RecipeCount[RecInUse].Tot + 1;
		END_IF
		
		//Rejects
		IF RejectSample.REJ_PRESENCE AND Rejected THEN
			//Total reject
			IF MCStats.Reject.Enable THEN
			
				MCStats.Reject.Tot				:= MCStats.Reject.Tot + 1;
				MCStats.Reject.Partial			:= MCStats.Reject.Partial + 1;
			END_IF

			//Rejected by external
			IF MCStats.RejectExt.Enable AND RejectSample.REJ_REJEXT THEN
				
				MCStats.RejectExt.Tot			:= MCStats.RejectExt.Tot + 1;
				MCStats.RejectExt.Partial		:= MCStats.RejectExt.Partial + 1;
			END_IF
			
			//Manual reject
			IF MCStats.RejectManual.Enable AND RejectSample.REJ_MANUAL THEN
				
				MCStats.RejectManual.Tot		:= MCStats.RejectManual.Tot + 1;
				MCStats.RejectManual.Partial	:= MCStats.RejectManual.Partial + 1;
			END_IF
		
			//Reject due to group fault
			IF MCStats.RejectGroup.Enable AND RejectSample.REJ_GROUP THEN
				
				MCStats.RejectGroup.Tot			:= MCStats.RejectGroup.Tot + 1;
				MCStats.RejectGroup.Partial		:= MCStats.RejectGroup.Partial + 1;
			END_IF
			
			//Label inspector reject
			IF MCStats.RejectLabelCheck.Enable AND RejectSample.REJ_LABEL_CHECK THEN
				
				MCStats.RejectLabelCheck.Tot		:= MCStats.RejectLabelCheck.Tot + 1;
				MCStats.RejectLabelCheck.Partial	:= MCStats.RejectLabelCheck.Partial + 1;
			END_IF
			
			//Hole in bottle reject
			IF MCStats.RejectHole.Enable AND RejectSample.REJ_PIERCED THEN
				
				MCStats.RejectHole.Tot			:= MCStats.RejectHole.Tot + 1;
				MCStats.RejectHole.Partial		:= MCStats.RejectHole.Partial + 1;
			END_IF
		
			//Bad inversion from IBB
			IF MCStats.RejectIbb.Enable AND RejectSample.REJ_IBB THEN
				
				MCStats.RejectIbb.Tot			:= MCStats.RejectIbb.Tot + 1;
				MCStats.RejectIbb.Partial		:= MCStats.RejectIbb.Partial + 1;
			END_IF
		
			//Bad code from pyrometer
			IF MCStats.RejectPyrometer.Enable AND RejectSample.REJ_PYROMETER THEN
				
				MCStats.RejectPyrometer.Tot		:= MCStats.RejectPyrometer.Tot + 1;
				MCStats.RejectPyrometer.Partial	:= MCStats.RejectPyrometer.Partial + 1;
			END_IF
		
			
			//////////////////////////////////////////////////////////////////////////////////////////////
			//
			// Counters dedicated to EIT with priority
			//
			// 1 . Manual
			// 2 . Hole
			// 3 . Filler
			// 4 . Group fault
			// 5 . Label check
			//
			
			IF MCStats.Eit.RejectManual.Enable AND RejectSample.REJ_MANUAL THEN
				//Manual reject
				MCStats.Eit.RejectManual.Tot			:= MCStats.Eit.RejectManual.Tot + 1;
				MCStats.Eit.RejectManual.Partial		:= MCStats.Eit.RejectManual.Partial + 1;

			ELSIF MCStats.Eit.RejectHole.Enable AND RejectSample.REJ_PIERCED THEN
				//Hole in bottle reject
				MCStats.Eit.RejectHole.Tot				:= MCStats.Eit.RejectHole.Tot + 1;
				MCStats.Eit.RejectHole.Partial			:= MCStats.Eit.RejectHole.Partial + 1;
		
			ELSIF MCStats.Eit.RejectGroup.Enable AND RejectSample.REJ_GROUP THEN
				//Reject due to group fault
				MCStats.Eit.RejectGroup.Tot				:= MCStats.Eit.RejectGroup.Tot + 1;
				MCStats.Eit.RejectGroup.Partial			:= MCStats.Eit.RejectGroup.Partial + 1;

			ELSIF MCStats.Eit.RejectLabelCheck.Enable AND RejectSample.REJ_LABEL_CHECK THEN
				//Label inspector reject
				MCStats.Eit.RejectLabelCheck.Tot		:= MCStats.Eit.RejectLabelCheck.Tot + 1;
				MCStats.Eit.RejectLabelCheck.Partial	:= MCStats.Eit.RejectLabelCheck.Partial + 1;
			END_IF
			
		END_IF
	END_IF
	
	//////////////////////////////////////////////////////////////////////////////////////////////
	//
	// Counters independent from shift register
	//
	//PowerMeter
	IF MCStats.PowerMeter.Enable THEN
		R_PowerMeter.CLK				:= aiPowerMeterOutput.0;
		R_PowerMeter();
		IF R_PowerMeter.Q THEN
			MCStats.PowerMeter.Tot		:= MCStats.PowerMeter.Tot + 1;
			MCStats.PowerMeter.Partial	:= MCStats.PowerMeter.Partial + 1;
		END_IF
	END_IF
	
	//FlowMeter
	IF MCStats.FlowMeter.Enable THEN
		R_FlowMeter.CLK					:= diFlowMeterOutput;
		R_FlowMeter();
		IF R_FlowMeter.Q THEN
			MCStats.FlowMeter.Tot		:= MCStats.FlowMeter.Tot + 1;
			MCStats.FlowMeter.Partial	:= MCStats.FlowMeter.Partial + 1;
		END_IF
	END_IF
	
	//Machine hours
	IF MCStats.MachineTime.Enable AND TON_StatMin.Q THEN
		MCStats.MachineTime.Tot		:= MCStats.MachineTime.Tot + 1;
		MCStats.MachineTime.Partial	:= MCStats.MachineTime.Partial + 1;
	END_IF
	
	MCStats.MachineTime.TotHours 		:= MCStats.MachineTime.Tot / 60;
	MCStats.MachineTime.PartialHours	:= MCStats.MachineTime.Partial / 60;
	
	TON_StatMin(PT := T#1m);
	TON_StatMin.IN := NOT gMachineStopped AND NOT TON_StatMin.Q;
	
	//Production time
	IF MCStats.ProductionTime.Enable AND TON_StatProduct.Q THEN
		MCStats.ProductionTime.Tot		:= MCStats.ProductionTime.Tot + 1;
		MCStats.ProductionTime.Partial	:= MCStats.ProductionTime.Partial + 1;
	END_IF
	
	MCStats.ProductionTime.TotHours 	:= MCStats.ProductionTime.Tot / 60;
	MCStats.ProductionTime.PartialHours	:= MCStats.ProductionTime.Partial / 60;
	
	IF TON_StatProduct.Q OR gMM[MC].Status.UnitModeCurrent <> MODE_AUTO OR NOT gMM[MC].Status.InitDone OR
		gMM[MC].Status.StateCurrent = SUSPENDED OR gMM[MC].Status.StateCurrent = HELD OR
		gMM[MC].Status.StateCurrent = COMPLETE OR gMM[MC].Status.StateCurrent = STOPPED OR gMM[MC].Status.StateCurrent = ABORTED THEN

		TON_StatProduct.IN	:= FALSE;
		
	ELSIF gMM[MC].Status.StateCurrent = EXECUTE THEN
		TON_StatProduct.IN	:= TRUE;

	END_IF
	
	TON_StatProduct(PT := T#1m);
	
END_ACTION

