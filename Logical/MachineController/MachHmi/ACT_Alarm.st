
ACTION ACT_Alarm: 

	//////////////////////////////////////////////////////////////////////////////
	//
	// Pnenumatic
	// 
	IF MCConfig.Optional.WithPneumatic THEN
		//Machine with pneumatic circuit
		MCHmi.ActPressure := TRUNC(Normalizer(aiAirPressure, ANALOG_LOW_LIMIT, ANALOG_HIGH_LIMIT, 0, 10000, TRUE, TRUE));
		
		TON_PneumaticCmd.IN := gSafeAir;
		TON_PneumaticCmd(PT := T#5S);
		gMM[MC].Command.RemoteInterface.PneumaticOk := TON_PneumaticCmd.Q;
		
		MCConfig.MinPressure	:= PNEUMATIC_LOW;
		TON_PneumaticLow.IN := (MCHmi.ActPressure < PNEUMATIC_LOW) AND TON_PneumaticCmd.Q;
		TON_PneumaticLow(PT := T#1S);
		PneumaticLow := TON_PneumaticLow.Q;
		
		TON_PneumaticAlmostLow.IN := (MCHmi.ActPressure < PNEUMATIC_ALMOST_LOW) AND TON_PneumaticCmd.Q;
		TON_PneumaticAlmostLow(PT := T#1S);
		PneumaticAlmostLow := TON_PneumaticAlmostLow.Q AND NOT PneumaticLow;
		
		TON_PneumaticFaulty.IN := (MCHmi.ActPressure >= 500) AND NOT gSafeAir;
		TON_PneumaticFaulty(PT := T#1S);
		PneumaticFaulty := TON_PneumaticFaulty.Q;
		
	ELSE
		//Machine without pneumatic circuit
		PneumaticLow		:= TRUE;
		PneumaticAlmostLow	:= FALSE;
		PneumaticFaulty		:= FALSE;
		MCHmi.ActPressure	:= 0;
		gMM[MC].Command.RemoteInterface.PneumaticOk	:= FALSE;
		
	END_IF
	

	//////////////////////////////////////////////////////////////////////////////
	//
	// Reset lost bottle in carousel and faulty photocell CarouselIn and CarouselOut
	//
	IF MCHmi.Shift.CarouselIn.ResetCount THEN
		MCHmi.Shift.CarouselIn.AbsError		:= 0;
		MCHmi.Shift.CarouselIn.AlwaysTrue	:= 0;
	END_IF	
	
	IF MCHmi.Shift.CarouselOut.ResetCount THEN
		MCHmi.Shift.CarouselOut.AbsError	:= 0;
		MCHmi.Shift.CarouselOut.AlwaysTrue	:= 0;
	END_IF	
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// General
	//						
	ErrOverspeed := gMM[MC].Status.CurMachSpeed * 60 > (MCConfig.MachineMaxSpeed + MCConfig.MachineMaxSpeed * 8.0 / 100.0); 	//Error if current speed > max speed + 8%
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Reset consecutive reject counter
	//
	IF MCHmi.Reject.Consec.ResetCount THEN
		MCHmi.Reject.Consec.Count := 0;
	END_IF
	
END_ACTION
