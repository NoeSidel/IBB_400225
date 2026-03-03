PROGRAM _CYCLIC

	IF gMM[MacroNum].Status.InitDone THEN

		//////////////////////////////////////////////////////////////////////////////
		//
		// Power supply
		//
		PowerMeter.Enable					:= TRUE;
		PowerMeter.Axis						:= ADR(gAxPS);
		PowerMeter.Mode						:= mcONLY_PSM;
		PowerMeter.IntervalTime				:= 1000;
		PowerMeter();
		
		//////////////////////////////////////////////////////////////////////////////
		//
		// Prepare data for MES
		//
		MotorDataHandling.PowerSupplyEnergy				:= PowerMeter.PowerData;
		MotorDataHandling.Motor[CAROUSEL]				:= CarouselMotorData;
		MotorDataHandling.Motor[CAROUSEL].ModName		:= 'CAROUSEL';
		MotorDataHandling.Motor[STAR1IN]				:= Star1InMotorData;
		MotorDataHandling.Motor[STAR1IN].ModName		:= 'STAR 1 IN';
		MotorDataHandling.Motor[STAR1OUT]				:= Star1OutMotorData;
		MotorDataHandling.Motor[STAR1OUT].ModName		:= 'STAR 1 OUT';
		MotorDataHandling.Motor[WORM]					:= WormMotorData;
		MotorDataHandling.Motor[WORM].ModName			:= 'WORM';
		IF HandlingConfig.Optional.Star2In THEN
			MotorDataHandling.Motor[STAR2IN]			:= Star2InMotorData;
			MotorDataHandling.Motor[STAR2IN].ModName	:= 'STAR 2 IN';
		END_IF
		IF HandlingConfig.Optional.Star2Out THEN
			MotorDataHandling.Motor[STAR2OUT]			:= Star2OutMotorData;
			MotorDataHandling.Motor[STAR2OUT].ModName	:= 'STAR 2 OUT';
		END_IF
		IF HandlingConfig.Optional.Worm2 THEN
			MotorDataHandling.Motor[WORM2]				:= Worm2MotorData;
			MotorDataHandling.Motor[WORM2].ModName		:= 'WORM 2';
		END_IF
		IF HandlingConfig.Optional.Plates = PLATES_BELT THEN
			MotorDataHandling.Motor[BELT]				:= BeltMotorData;
			MotorDataHandling.Motor[BELT].ModName		:= 'BELT';
		END_IF
		IF HandlingConfig.Optional.WormOut THEN
			MotorDataHandling.Motor[WORMOUT]			:= WormOutMotorData;
			MotorDataHandling.Motor[WORMOUT].ModName	:= 'WORMOUT';
		END_IF

	END_IF

	gHandlingInterface.Status.pMotorData	:= ADR(MotorDataHandling);
END_PROGRAM