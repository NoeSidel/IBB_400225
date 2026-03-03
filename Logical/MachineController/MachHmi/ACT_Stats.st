
ACTION ACT_Stats:
	//////////////////////////////////////////////////////////////////////////////
	//
	// Prepare variables for recipe counters
	//
	RecInEdit	:= gMM[MC].Status.FileManager.RecInEdit;
	IF RecInEdit > REC_NUM_MAX THEN
		RecInEdit	:= 0;
	END_IF

	//////////////////////////////////////////////////////////////////////////////
	//
	// Enable counter
	//
	MCStats.Infeed.Enable				:= TRUE;
	MCStats.Bottle.Enable				:= TRUE;
	MCStats.BottlesLost.Enable			:= MCConfig.Optional.BottleCarouselOut;
	MCStats.Reject.Enable				:= TRUE;
	MCStats.RejectLabelCheck.Enable		:= TRUE;
	MCStats.RejectManual.Enable			:= TRUE;
	MCStats.RejectGroup.Enable			:= TRUE;
	MCStats.RejectHole.Enable			:= TRUE;
	MCStats.RejectIbb.Enable			:= TRUE;
	MCStats.RejectPyrometer.Enable		:= TRUE;
	MCStats.RejectExt.Enable			:= MCConfig.Optional.Reject AND (MCConfig.Reject.Type = CFG_REJ_EXTERN OR MCConfig.Reject.Type = CFG_REJ_EXTERN_SIDEL);
	
	MCStats.Eit.RejectLabelCheck.Enable	:= TRUE;
	MCStats.Eit.RejectManual.Enable		:= TRUE;
	MCStats.Eit.RejectGroup.Enable		:= TRUE;
	MCStats.Eit.RejectHole.Enable		:= TRUE;
	
	MCStats.MachineTime.Enable			:= TRUE;
	MCStats.ProductionTime.Enable		:= TRUE;

	MCStats.PowerMeter.Enable			:= MCConfig.Optional.PowerMeter;
	MCStats.FlowMeter.Enable			:= MCConfig.Optional.FlowMeter;

	FOR i := 1 TO REC_NUM_MAX DO
		MCStats.RecipeCount[i].Enable	:= TRUE;
	END_FOR
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Total and partial reset command
	//
	MCStats.Infeed.ResetTot					:= MCHmi.Stats.Infeed.ResetTot;
	MCStats.Bottle.ResetTot					:= MCHmi.Stats.Bottle.ResetTot;
	MCStats.BottlesLost.ResetTot			:= MCHmi.Stats.BottlesLost.ResetTot;
	MCStats.RecipeCount[RecInEdit].ResetTot	:= MCHmi.Stats.RecipeCount.ResetTot;
	MCStats.Reject.ResetTot					:= MCHmi.Stats.Reject.ResetTot;
	MCStats.RejectLabelCheck.ResetTot		:= MCHmi.Stats.RejectReason.ResetTot;
	MCStats.RejectManual.ResetTot			:= MCHmi.Stats.RejectReason.ResetTot;
	MCStats.RejectGroup.ResetTot			:= MCHmi.Stats.RejectReason.ResetTot;
	MCStats.RejectHole.ResetTot				:= MCHmi.Stats.RejectReason.ResetTot;
	MCStats.RejectIbb.ResetTot				:= MCHmi.Stats.RejectReason.ResetTot;
	MCStats.RejectPyrometer.ResetTot		:= MCHmi.Stats.RejectReason.ResetTot;
	MCStats.RejectExt.ResetTot				:= MCHmi.Stats.RejectExt.ResetTot;
	
	MCStats.Infeed.ResetPartial				:= MCHmi.Stats.Infeed.ResetPartial;
	MCStats.Bottle.ResetPartial				:= MCHmi.Stats.Bottle.ResetPartial;
	MCStats.BottlesLost.ResetPartial		:= MCHmi.Stats.BottlesLost.ResetPartial;
	MCStats.Reject.ResetPartial				:= MCHmi.Stats.Reject.ResetPartial;
	MCStats.RejectLabelCheck.ResetPartial	:= MCHmi.Stats.RejectReason.ResetPartial;
	MCStats.RejectManual.ResetPartial		:= MCHmi.Stats.RejectReason.ResetPartial;
	MCStats.RejectGroup.ResetPartial		:= MCHmi.Stats.RejectReason.ResetPartial;
	MCStats.RejectHole.ResetPartial			:= MCHmi.Stats.RejectReason.ResetPartial;
	MCStats.RejectIbb.ResetPartial			:= MCHmi.Stats.RejectReason.ResetPartial;
	MCStats.RejectPyrometer.ResetPartial	:= MCHmi.Stats.RejectReason.ResetPartial;
	MCStats.RejectExt.ResetPartial			:= MCHmi.Stats.RejectExt.ResetPartial;
	
	MCStats.Eit.RejectLabelCheck.ResetTot	:= FALSE;
	MCStats.Eit.RejectManual.ResetTot		:= FALSE;
	MCStats.Eit.RejectGroup.ResetTot		:= FALSE;
	MCStats.Eit.RejectHole.ResetTot			:= FALSE;
	
	MCStats.Eit.RejectLabelCheck.ResetPartial	:= MCStats.RejectLabelCheck.ResetPartial;
	MCStats.Eit.RejectManual.ResetPartial		:= MCStats.RejectManual.ResetPartial;
	MCStats.Eit.RejectGroup.ResetPartial		:= MCStats.RejectGroup.ResetPartial;
	MCStats.Eit.RejectHole.ResetPartial			:= MCStats.RejectHole.ResetPartial;
	
	MCStats.MachineTime.ResetTot			:= MCHmi.Stats.MachineTime.ResetTot;
	MCStats.MachineTime.ResetPartial		:= MCHmi.Stats.MachineTime.ResetPartial;
	MCStats.ProductionTime.ResetTot			:= MCHmi.Stats.ProductionTime.ResetTot;
	MCStats.ProductionTime.ResetPartial		:= MCHmi.Stats.ProductionTime.ResetPartial;

	MCStats.PowerMeter.ResetTot				:= MCHmi.Stats.PowerMeter.ResetTot;
	MCStats.PowerMeter.ResetPartial			:= MCHmi.Stats.PowerMeter.ResetPartial;
	MCStats.FlowMeter.ResetTot				:= MCHmi.Stats.FlowMeter.ResetTot;
	MCStats.FlowMeter.ResetPartial			:= MCHmi.Stats.FlowMeter.ResetPartial;
		
	//////////////////////////////////////////////////////////////////////////////
	//
	// Reset counters
	//

	//Infeed
	IF MCStats.Infeed.ResetTot THEN
		MCStats.Infeed.Tot				:= 0;
	END_IF
	
	IF MCStats.Infeed.ResetPartial THEN
		MCStats.Infeed.Partial			:= 0;
	END_IF
	
	//Bottle
	IF MCStats.Bottle.ResetTot THEN
		MCStats.Bottle.Tot				:= 0;
	END_IF
	
	IF MCStats.Bottle.ResetPartial THEN
		MCStats.Bottle.Partial			:= 0;
	END_IF
	
	//Bottles lost in carousel
	IF MCStats.BottlesLost.ResetTot THEN
		MCStats.BottlesLost.Tot			:= 0;
	END_IF
	
	IF MCStats.BottlesLost.ResetPartial THEN
		MCStats.BottlesLost.Partial		:= 0;
	END_IF
	
	//Recipe counters
	IF MCStats.RecipeCount[RecInEdit].ResetTot THEN
		MCStats.RecipeCount[RecInEdit].Tot	:= 0;
	END_IF
	
	//Reject
	IF MCStats.Reject.ResetTot THEN
		MCStats.Reject.Tot				:= 0;
	END_IF
	
	IF MCStats.Reject.ResetPartial THEN
		MCStats.Reject.Partial			:= 0;
	END_IF
	
	//RejectLabelCheck
	IF MCStats.RejectLabelCheck.ResetTot THEN
		MCStats.RejectLabelCheck.Tot	:= 0;
	END_IF
	
	IF MCStats.RejectLabelCheck.ResetPartial THEN
		MCStats.RejectLabelCheck.Partial	:= 0;
	END_IF
	
	//RejectManual
	IF MCStats.RejectManual.ResetTot THEN
		MCStats.RejectManual.Tot		:= 0;
	END_IF
	
	IF MCStats.RejectManual.ResetPartial THEN
		MCStats.RejectManual.Partial	:= 0;
	END_IF
	
	//RejectGroup
	IF MCStats.RejectGroup.ResetTot THEN
		MCStats.RejectGroup.Tot			:= 0;
	END_IF
	
	IF MCStats.RejectGroup.ResetPartial THEN
		MCStats.RejectGroup.Partial		:= 0;
	END_IF
	
	//RejectHole
	IF MCStats.RejectHole.ResetTot THEN
		MCStats.RejectHole.Tot			:= 0;
	END_IF
	
	IF MCStats.RejectHole.ResetPartial THEN
		MCStats.RejectHole.Partial		:= 0;
	END_IF
	
	//RejectIbb
	IF MCStats.RejectIbb.ResetTot THEN
		MCStats.RejectIbb.Tot			:= 0;
	END_IF
	
	IF MCStats.RejectIbb.ResetPartial THEN
		MCStats.RejectIbb.Partial		:= 0;
	END_IF
	
	//RejectPyrometer
	IF MCStats.RejectPyrometer.ResetTot THEN
		MCStats.RejectPyrometer.Tot		:= 0;
	END_IF
	
	IF MCStats.RejectPyrometer.ResetPartial THEN
		MCStats.RejectPyrometer.Partial	:= 0;
	END_IF
	
	//RejectExt
	IF MCStats.RejectExt.ResetTot THEN
		MCStats.RejectExt.Tot			:= 0;
	END_IF
	
	IF MCStats.RejectExt.ResetPartial THEN
		MCStats.RejectExt.Partial		:= 0;
	END_IF
	
	//Eit - RejectLabelCheck
	IF MCStats.Eit.RejectLabelCheck.ResetTot THEN
		MCStats.Eit.RejectLabelCheck.Tot		:= 0;
	END_IF
	
	IF MCStats.Eit.RejectLabelCheck.ResetPartial THEN
		MCStats.Eit.RejectLabelCheck.Partial	:= 0;
	END_IF
	
	//Eit - RejectManual
	IF MCStats.Eit.RejectManual.ResetTot THEN
		MCStats.Eit.RejectManual.Tot		:= 0;
	END_IF
	
	IF MCStats.Eit.RejectManual.ResetPartial THEN
		MCStats.Eit.RejectManual.Partial	:= 0;
	END_IF
	
	//Eit - RejectGroup
	IF MCStats.Eit.RejectGroup.ResetTot THEN
		MCStats.Eit.RejectGroup.Tot		:= 0;
	END_IF
	
	IF MCStats.Eit.RejectGroup.ResetPartial THEN
		MCStats.Eit.RejectGroup.Partial	:= 0;
	END_IF
	
	//Eit - RejectHole
	IF MCStats.Eit.RejectHole.ResetTot THEN
		MCStats.Eit.RejectHole.Tot		:= 0;
	END_IF
	
	IF MCStats.Eit.RejectHole.ResetPartial THEN
		MCStats.Eit.RejectHole.Partial	:= 0;
	END_IF
	
	//PowerMeter
	IF MCStats.PowerMeter.ResetTot THEN
		MCStats.PowerMeter.Tot		:= 0;
	END_IF
	
	IF MCStats.PowerMeter.ResetPartial THEN
		MCStats.PowerMeter.Partial	:= 0;
	END_IF
	
	//FlowMeter
	IF MCStats.FlowMeter.ResetTot THEN
		MCStats.FlowMeter.Tot		:= 0;
	END_IF
	
	IF MCStats.FlowMeter.ResetPartial THEN
		MCStats.FlowMeter.Partial	:= 0;
	END_IF
	
	//Machine working time
	IF MCStats.MachineTime.ResetTot THEN
		MCStats.MachineTime.Tot		:= 0;
	END_IF
	
	IF MCStats.MachineTime.ResetPartial THEN
		MCStats.MachineTime.Partial	:= 0;
	END_IF
	
	//Machine production time
	IF MCStats.ProductionTime.ResetTot THEN
		MCStats.ProductionTime.Tot		:= 0;
	END_IF
	
	IF MCStats.ProductionTime.ResetPartial THEN
		MCStats.ProductionTime.Partial	:= 0;
	END_IF
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// PackML counters
	//
	gMM[MC].Admin.ProdConsumedCount[0].AccCount		:= MCStats.Infeed.Tot AND 16#7FFFFFFF;
	gMM[MC].Admin.ProdConsumedCount[0].Count		:= MCStats.Infeed.Partial AND 16#7FFFFFFF;
	
	gMM[MC].Admin.ProdProcessedCount[0].AccCount	:= MCStats.Bottle.Tot AND 16#7FFFFFFF;
	gMM[MC].Admin.ProdProcessedCount[0].Count		:= MCStats.Bottle.Partial AND 16#7FFFFFFF;
	
	gMM[MC].Admin.ProdDefectiveCount[0].AccCount	:= MCStats.Reject.Tot AND 16#7FFFFFFF;
	gMM[MC].Admin.ProdDefectiveCount[0].Count		:= MCStats.Reject.Partial AND 16#7FFFFFFF;
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Preventive maintenance
	//
	MCHmi.PrevMaint.RotTime		:= MCStats.MachineTime.Tot * 60;
	MCHmi.PrevMaint.ProductTime	:= MCStats.ProductionTime.Tot * 60;
	MCHmi.PrevMaint.CycleEnded	:= FALSE;
	
END_ACTION
