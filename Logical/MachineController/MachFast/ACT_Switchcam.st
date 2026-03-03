
ACTION ACT_Switchcam: 
	//////////////////////////////////////////////////////////////////////////////
	//
	// Read axis position
	//
	
	//Step
	ReadPosStep.Axis		:= ADR(gVAxStep);
	ReadPosStep.ParID		:= 0;
	ReadPosStep.Enable		:= gVAxStep.network.phase = 90;
	
	ReadPosStep();
	
	gStepPos				:= ReadPosStep.CyclicPosition;
	gStepPosValid			:= ReadPosStep.Valid;
	
	//Carousel
	ReadPosCarousel.Axis	:= ADR(gAxCar);
	ReadPosCarousel.ParID	:= 0;
	ReadPosCarousel.Enable	:= gAxCar.network.phase = 90;
	
	ReadPosCarousel();
	
	//Double step
	ReadPosDouble.Axis		:= ADR(gVAxDouble);
	ReadPosDouble.ParID		:= 0;
	ReadPosDouble.Enable	:= gVAxDouble.network.phase = 90;
	
	ReadPosDouble();
	
	//Star M11
	ReadPosStar1In.Axis		:= ADR(gAxStar1In);
	ReadPosStar1In.ParID	:= 0;
	ReadPosStar1In.Enable	:= gAxStar1In.network.phase = 90;
	
	ReadPosStar1In();
	
	//////////////////////////////////////////////////////////////////////////////////////////////
	//
	// Step switch cam
	//
	
	//Switchcam
	StepCam.Switches.Period				:= 360;							//Assume that virtual step period is 360
	StepCam.Switches.StartPosition		:= 0;
	StepCam.Switches.FirstOnPosition[0]	:= 0;
	StepCam.Switches.LastOnPosition[0]	:= 180;
	
	StepCam.TrackOptions.Hysteresis		:= 2;
	StepCam.TrackOptions.DisableNegativeDirection := TRUE;
	
	StepCam.Mode						:= ASMCDCS_MODE_DIRECT;

	StepCam.PositionConfig.DataType		:= asMCDCS_DATATYPE_DINTREAL;
	StepCam.PositionConfig.Period		:= StepCam.Switches.Period;
	StepCam.PositionConfig.PositionCompensation	:= 0.0004 + 0.0008 - 0.0132;		//400us (acopos) + 800us (powerlink) - 13.2ms (t_total)

	StepCam.EnableTrack					:= TRUE;
	
	IF ReadPosStep.Valid THEN
		StepCam.Position.Integer		:= ReadPosStep.CyclicPosition.Integer;
		StepCam.Position.Real			:= ReadPosStep.CyclicPosition.Real;
	END_IF

	StepCam.Enable						:= ReadPosStep.Valid AND StepCam.EnableTrack;
	StepCam();
	
	gStepCam							:= StepCam.Value;


	//////////////////////////////////////////////////////////////////////////////////////////////
	//
	// Double step delayed position
	//
	
	DoubleStepDelay.Enable				:= NOT DoubleStepDelay.Error;
	DoubleStepDelay.DelayTime			:= -0.0004 - 0.0008 + 0.0120;		//-400us (acopos) - 800us (powerlink) + 12.0ms (t_total)
	DoubleStepDelay.In					:= DINT_TO_REAL(ReadPosDouble.CyclicPosition.Integer) + ReadPosDouble.CyclicPosition.Real;
	
	DoubleStepDelay();
	
	//////////////////////////////////////////////////////////////////////////////////////////////
	//
	// Carousel delayed position
	//
	
	CarouselDelay.Enable				:= NOT CarouselDelay.Error;
	CarouselDelay.DelayTime				:= -0.0004 - 0.0008 + 0.0140;		//-400us (acopos) - 800us (powerlink) + 14.0ms (t_total)
	CarouselDelay.In					:= DINT_TO_REAL(ReadPosCarousel.CyclicPosition.Integer) + ReadPosCarousel.CyclicPosition.Real;
	
	CarouselDelay();

	//////////////////////////////////////////////////////////////////////////////////////////////
	//
	// Bottle presence at carousel infeed switchcam
	//
	
	//Switchcam
	BottleCarouselInCam.Switches.Period							:= 360;							//Assume that virtual step period is 360
	BottleCarouselInCam.Switches.StartPosition					:= 0;
	BottleCarouselInCam.Switches.FirstOnPosition[0]				:= MCConfig.Shift.BottleCarouselInBegin;
	BottleCarouselInCam.Switches.LastOnPosition[0]				:= MCConfig.Shift.BottleCarouselInEnd;
	
	BottleCarouselInCam.TrackOptions.Hysteresis					:= 2;
	BottleCarouselInCam.TrackOptions.DisableNegativeDirection := TRUE;
	
	BottleCarouselInCam.Mode									:= ASMCDCS_MODE_DIRECT;

	BottleCarouselInCam.PositionConfig.DataType					:= asMCDCS_DATATYPE_DINTREAL;
	BottleCarouselInCam.PositionConfig.Period					:= BottleCarouselInCam.Switches.Period;
	BottleCarouselInCam.PositionConfig.PositionCompensation		:= 0.0004 + 0.0008 - 0.0132;		//400us (acopos) + 800us (powerlink) - 13.2ms (t_total)

	BottleCarouselInCam.EnableTrack								:= TRUE;
	
	IF ReadPosStep.Valid THEN
		BottleCarouselInCam.Position.Integer					:= ReadPosStep.CyclicPosition.Integer;
		BottleCarouselInCam.Position.Real						:= ReadPosStep.CyclicPosition.Real;
	END_IF

	BottleCarouselInCam.Enable									:= ReadPosStep.Valid AND BottleCarouselInCam.EnableTrack;
	BottleCarouselInCam();	
	
	R_BottleCarouselInCam.CLK	:= BottleCarouselInCam.Value;
	R_BottleCarouselInCam();
	
	F_BottleCarouselInCam.CLK	:= BottleCarouselInCam.Value;
	F_BottleCarouselInCam();
	
	//Check differences
	IF (OldBottleCarouselInBegin <> BottleCarouselInCam.Switches.FirstOnPosition[0] OR
		OldBottleCarouselInEnd <> BottleCarouselInCam.Switches.LastOnPosition[0])
		AND	BottleCarouselInCam.Busy THEN

		//Save old parameters
		OldBottleCarouselInBegin	:= REAL_TO_UINT(BottleCarouselInCam.Switches.FirstOnPosition[0]);		//Save old parameter
		OldBottleCarouselInEnd		:= REAL_TO_UINT(BottleCarouselInCam.Switches.LastOnPosition[0]);
	
		BottleCarouselInCam.InitSwitches := TRUE;
	END_IF
	
	IF BottleCarouselInCam.SwitchesInitialized OR NOT BottleCarouselInCam.Busy THEN
		BottleCarouselInCam.InitSwitches := FALSE;
	END_IF

	//////////////////////////////////////////////////////////////////////////////////////////////
	//
	// Bottle presence at carousel outfeed switchcam
	//
	
	//Switchcam
	BottleCarouselOutCam.Switches.Period						:= 360;							//Assume that virtual step period is 360
	BottleCarouselOutCam.Switches.StartPosition					:= 0;
	BottleCarouselOutCam.Switches.FirstOnPosition[0]			:= MCConfig.Shift.BottleCarouselOutBegin;
	BottleCarouselOutCam.Switches.LastOnPosition[0]				:= MCConfig.Shift.BottleCarouselOutEnd;
	
	BottleCarouselOutCam.TrackOptions.Hysteresis				:= 2;
	BottleCarouselOutCam.TrackOptions.DisableNegativeDirection 	:= TRUE;
	
	BottleCarouselOutCam.Mode									:= ASMCDCS_MODE_DIRECT;

	BottleCarouselOutCam.PositionConfig.DataType				:= asMCDCS_DATATYPE_DINTREAL;
	BottleCarouselOutCam.PositionConfig.Period					:= BottleCarouselOutCam.Switches.Period;
	BottleCarouselOutCam.PositionConfig.PositionCompensation	:= 0.0004 + 0.0008 - 0.0132;		//400us (acopos) + 800us (powerlink) - 13.2ms (t_total)

	BottleCarouselOutCam.EnableTrack							:= TRUE;
	
	IF ReadPosStep.Valid THEN
		BottleCarouselOutCam.Position.Integer					:= ReadPosStep.CyclicPosition.Integer;
		BottleCarouselOutCam.Position.Real						:= ReadPosStep.CyclicPosition.Real;
	END_IF

	BottleCarouselOutCam.Enable									:= ReadPosStep.Valid AND BottleCarouselOutCam.EnableTrack AND MCConfig.Optional.BottleCarouselOut;
	BottleCarouselOutCam();	
	
	R_BottleCarouselOutCam.CLK	:= BottleCarouselOutCam.Value;
	R_BottleCarouselOutCam();
	
	F_BottleCarouselOutCam.CLK	:= BottleCarouselOutCam.Value;
	F_BottleCarouselOutCam();
	
	//Check differences
	IF (OldBottleCarouselOutBegin <> BottleCarouselOutCam.Switches.FirstOnPosition[0] OR
		OldBottleCarouselOutEnd <> BottleCarouselOutCam.Switches.LastOnPosition[0])
		AND	BottleCarouselOutCam.Busy THEN

		//Save old parameters
		OldBottleCarouselOutBegin	:= REAL_TO_UINT(BottleCarouselOutCam.Switches.FirstOnPosition[0]);		//Save old parameter
		OldBottleCarouselOutEnd		:= REAL_TO_UINT(BottleCarouselOutCam.Switches.LastOnPosition[0]);
	
		BottleCarouselOutCam.InitSwitches := TRUE;
	END_IF
	
	IF BottleCarouselOutCam.SwitchesInitialized OR NOT BottleCarouselOutCam.Busy THEN
		BottleCarouselOutCam.InitSwitches := FALSE;
	END_IF	
	
END_ACTION
