
ACTION ACT_ShiftManager: 
	//Begin of step - pulse
	BeginOfStep	:= EDGEPOS(gStepCam);

	//////////////////////////////////////////////////////////////////////////////
	//
	// Rotate the shift register
	//
	IF NOT MCHmi.Shift.Test AND BeginOfStep THEN
		brsmemmove(ADR(gShiftBottle[1]), ADR(gShiftBottle[0]), SIZEOF(gShiftBottle) - SIZEOF(gShiftBottle[0]));
		gShiftBottle[0]	:= FALSE;

		brsmemmove(ADR(gShiftBay1[1]), ADR(gShiftBay1[0]), SIZEOF(gShiftBay1) - SIZEOF(gShiftBay1[0]));
		gShiftBay1[0]	:= TRUE;
		
		brsmemmove(ADR(gShiftBay2[1]), ADR(gShiftBay2[0]), SIZEOF(gShiftBay2) - SIZEOF(gShiftBay2[0]));
		gShiftBay2[0]	:= TRUE;
		
		brsmemmove(ADR(gShiftBay3[1]), ADR(gShiftBay3[0]), SIZEOF(gShiftBay3) - SIZEOF(gShiftBay3[0]));
		gShiftBay3[0]	:= TRUE;
		
		brsmemmove(ADR(gShiftBay4[1]), ADR(gShiftBay4[0]), SIZEOF(gShiftBay4) - SIZEOF(gShiftBay4[0]));
		gShiftBay4[0]	:= TRUE;
		
		brsmemmove(ADR(gShiftBay5[1]), ADR(gShiftBay5[0]), SIZEOF(gShiftBay5) - SIZEOF(gShiftBay5[0]));
		gShiftBay5[0]	:= TRUE;
		
		brsmemmove(ADR(gShiftReject[1]), ADR(gShiftReject[0]), SIZEOF(gShiftReject) - SIZEOF(gShiftReject[0]));
		gShiftReject[0]	:= FALSE;
	END_IF

	//////////////////////////////////////////////////////////////////////////////
	//
	// Bottle presence
	//
	
	//Bottle presence at carousel infeed
	IF R_BottleCarouselInCam.Q THEN
		BottleCarouselIn	:= FALSE;

	ELSIF F_BottleCarouselInCam.Q THEN
		BottleShiftPos := 0;
		
		//Index sanity check
		IF BottleShiftPos > SHIFT_LEN_MAX THEN
			//Error
		ELSE
			gShiftBottle[BottleShiftPos]	:= BottleCarouselIn;

			gShiftReject[BottleShiftPos].REJ_POWERON	:= FALSE;
			gShiftReject[BottleShiftPos].REJ_PRESENCE	:= (gShiftReject[BottleShiftPos] AND NOT SHL(1, REJ_PRESENCE)) <> 0;
		END_IF
		
	ELSIF BottleCarouselInCam.Value AND diBottleCarouselIn AND NOT gMachineStopped THEN
		BottleCarouselIn	:= TRUE;
	END_IF

	//Bottle presence at carousel outfeed
	IF MCConfig.Optional.BottleCarouselOut THEN
		IF R_BottleCarouselOutCam.Q THEN
			BottleCarouselOut	:= FALSE;

		ELSIF F_BottleCarouselOutCam.Q THEN
			BottleShiftPos := MCConfig.Shift.StepBottleCarouselOut;
		
			//Index sanity check
			IF BottleShiftPos > SHIFT_LEN_MAX THEN
				//Error
			ELSE
				IF gShiftBottle[BottleShiftPos] AND NOT BottleCarouselOut AND NOT gShiftReject[BottleShiftPos].REJ_POWERON 
					AND gMM[MC].Status.UnitModeCurrent <> MODE_JOG THEN
					
					//Bottle lost in carousel				
					MCHmi.Shift.CarouselOut.AbsError	:= MCHmi.Shift.CarouselOut.AbsError +1;
					IF MCStats.BottlesLost.Enable THEN
						MCStats.BottlesLost.Tot			:= MCStats.BottlesLost.Tot + 1;
						MCStats.BottlesLost.Partial		:= MCStats.BottlesLost.Partial + 1;
					END_IF

					gShiftBottle[BottleShiftPos]		:= FALSE;
				END_IF	
				gShiftBottle[BottleShiftPos]	:= BottleCarouselOut;

				gShiftReject[BottleShiftPos].REJ_POWERON	:= FALSE;
				gShiftReject[BottleShiftPos].REJ_PRESENCE	:= (gShiftReject[BottleShiftPos] AND NOT SHL(1, REJ_PRESENCE)) <> 0;
			END_IF
		
		ELSIF BottleCarouselOutCam.Value AND diBottleCarouselOut AND NOT gMachineStopped THEN
			BottleCarouselOut	:= TRUE;
		END_IF
	END_IF
	
	//Bottle presence photocell faulty check
	IF BeginOfStep THEN
		IF BottleCarouselInMem THEN
			MCHmi.Shift.CarouselIn.AlwaysTrue	:= MCHmi.Shift.CarouselIn.AlwaysTrue + 1;
		ELSE
			MCHmi.Shift.CarouselIn.AlwaysTrue	:= 0;
		END_IF
		BottleCarouselInMem		:= TRUE;
		
		IF BottleCarouselOutMem AND MCConfig.Optional.BottleCarouselOut THEN
			MCHmi.Shift.CarouselOut.AlwaysTrue	:= MCHmi.Shift.CarouselOut.AlwaysTrue + 1;
		ELSE
			MCHmi.Shift.CarouselOut.AlwaysTrue	:= 0;
		END_IF
		BottleCarouselOutMem	:= TRUE;
		
	END_IF
	
	BottleCarouselInMem		:= BottleCarouselInMem AND diBottleCarouselIn;	
	BottleCarouselOutMem	:= BottleCarouselOutMem AND diBottleCarouselOut;
	
	MCHmi.Shift.CarouselIn.Faulty	:= MCHmi.Shift.CarouselIn.AlwaysTrue >= 5;
	MCHmi.Shift.CarouselOut.Faulty	:= MCHmi.Shift.CarouselOut.AlwaysTrue >= 5;

	//////////////////////////////////////////////////////////////////////////////
	//
	// Shift register
	//
	
	//Mask for empty shift register check
	EmptyLen := LIMIT(0, MCConfig.Shift.StepCarouselEmpty, SHIFT_LEN_MAX);
	IF EmptyLen <> EmptyLenOld THEN
		EmptyLenOld := EmptyLen;
		BitSetRange(ADR(MaskEmpty), 0, EmptyLen, SHIFT_LEN_MAX / 8);
	END_IF

	//Mask for empty carousel check
	EmptyCarLen := gNumberOfPlates;
	IF EmptyCarLen <> EmptyCarLenOld THEN
		EmptyCarLenOld	:= EmptyCarLen;
		EmptyCarBegin	:= 1;
		EmptyCarEnd		:= MIN(EmptyCarBegin + EmptyCarLen, SHIFT_LEN_MAX);
		BitSetRange(ADR(MaskEmptyCar), EmptyCarBegin, EmptyCarEnd, SHIFT_LEN_MAX / 8);
	END_IF

	//Reset the shift register
	IF EDGENEG(MCHmi.Shift.Test) THEN
		brsmemset(ADR(gShiftBottle), 0, SIZEOF(gShiftBottle));
	END_IF

	//Test the shift register
	IF MCHmi.Shift.Test THEN
		brsmemset(ADR(gShiftBottle), 1, SIZEOF(gShiftBottle));
		brsmemset(ADR(gShiftBay1), 1, SIZEOF(gShiftBay1));
		brsmemset(ADR(gShiftBay2), 1, SIZEOF(gShiftBay2));
		brsmemset(ADR(gShiftBay3), 1, SIZEOF(gShiftBay3));
		brsmemset(ADR(gShiftBay4), 1, SIZEOF(gShiftBay4));
		brsmemset(ADR(gShiftBay5), 1, SIZEOF(gShiftBay5));
	END_IF

	TON_UpdateShift.IN	:= NOT TON_UpdateShift.Q AND NOT BeginOfStep;
	TON_UpdateShift(PT := T#1s);

	IF TON_UpdateShift.Q OR BeginOfStep THEN

		//Pack shift register
		FOR i := 0 TO 15 DO
			ShiftRegister[i]	:= PackByte(ADR(gShiftBottle[i*8]));
			ShiftBay1[i]		:= PackByte(ADR(gShiftBay1[i*8]));
			ShiftBay2[i]		:= PackByte(ADR(gShiftBay2[i*8]));
			ShiftBay3[i]		:= PackByte(ADR(gShiftBay3[i*8]));
			ShiftBay4[i]		:= PackByte(ADR(gShiftBay4[i*8]));
			ShiftBay5[i]		:= PackByte(ADR(gShiftBay5[i*8]));
		END_FOR
		
		//Check if the shift register is empty
		gMachineEmpty		:= BitCheckZero(ADR(ShiftRegister), ADR(MaskEmpty), SHIFT_LEN_MAX / 8);
	
		//Check if the carousel shift register is empty
		gCarouselEmpty		:= BitCheckZero(ADR(ShiftRegister), ADR(MaskEmptyCar), SHIFT_LEN_MAX / 8);

		//Count number of bottles in the machine
		gItemsInMachine	:= 0;
		FOR i := 0 TO 15 DO
			gItemsInMachine	:= gItemsInMachine + Popcnt(BYTE_TO_UDINT(ShiftRegister[i] AND MaskEmpty[i]));
		END_FOR

	END_IF
	
	
	//Calculate head at zero
	gHeadAtZero	:= DINT_TO_USINT(TRUNC(CarouselDelay.Out) / 360 + 1);

	gHeadOffset	:= MCConfig.Shift.CarouselHeadOffset;
	
	//Calculate group at zero
	IF BeginOfStep THEN
		CASE GroupModeRoll OF
			11:	//Single group
				gGroupAtZero	:= 1;
		
			22:	//Dual aggregate
				IF DoubleStepDelay.Out > 315 OR DoubleStepDelay.Out < 45 THEN
					gGroupAtZero	:= 1;
				ELSE
					gGroupAtZero	:= gGroupAtZero + 1;
				END_IF	

				IF gGroupAtZero > 2 THEN
					gGroupAtZero	:= 1;
				END_IF
		
			33:	//Triple aggregate
				IF DoubleStepDelay.Out > 315 OR DoubleStepDelay.Out < 45 THEN
					gGroupAtZero	:= 1;
				ELSE
					gGroupAtZero	:= gGroupAtZero + 1;
				END_IF	

				IF gGroupAtZero > 3 THEN
					gGroupAtZero	:= 1;
				END_IF

		END_CASE
				
	END_IF
	
END_ACTION
