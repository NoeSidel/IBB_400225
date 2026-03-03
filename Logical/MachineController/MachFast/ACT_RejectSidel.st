
ACTION ACT_RejectSidel: 
	
	//////////////////////////////////////////////////////////////////////////////////////////////
	//
	// Parameters
	//
	
	//Encoder parameters
	EncResolution		:= 1024 * 4;													//Encoder resolution [units/rev]
	EncRollerDiameter	:= MCConfig.Reject.ExtSidel.EncPinionDia;						//Encoder pinion diameter [mm]
	RejCountDir			:= -1;															//Invert encoder rotation direction
			
	//Scale parameters
	ConvFactMmUnits		:= EncResolution / (EncRollerDiameter * PI_CONST); 				//Conversion factor from mm to units
			
	//Converts distances into units
	RejStarFtcDist			:= REAL_TO_DINT(ConvFactMmUnits * MCConfig.Reject.ExtSidel.StarFtcDist);
	RejFtcPusherDist		:= REAL_TO_DINT(ConvFactMmUnits * MCConfig.Reject.ExtSidel.FtcPusherDist);
	RejBottleDia			:= REAL_TO_DINT(ConvFactMmUnits * gHandlingInterface.Status.BottleDiameter);
	
	//////////////////////////////////////////////////////////////////////////////////////////////
	//
	// Position
	//
	
	//Get position from encoder converted to UDINT to have 0 < x < period
	RejEncoderPos	:= DINT_TO_UDINT(RejCountDir * dcRejEncoder);
	RejConveyorPos	:= (RejEncoderPos MOD REJ_ENC_PERIOD);
			
	//Update pointers
	RejFtcPos		:= (RejConveyorPos - RejStarFtcDist + REJ_ENC_PERIOD) MOD REJ_ENC_PERIOD;
	RejPusherPos	:= (RejFtcPos - RejFtcPusherDist + REJ_ENC_PERIOD) MOD REJ_ENC_PERIOD;
			
	//////////////////////////////////////////////////////////////////////////////////////////////
	//
	// Bottle information on conveyor
	//
	
	BottleReject	:= RejectExtForward;
			
	//Update bottle information in array between old position and actual position
	ConvSample := ConvArray[OldRejConveyorPos];
	k := (OldRejConveyorPos + 1) MOD REJ_ENC_PERIOD;
	
	RejLoopCount	:= 10;
	WHILE RejConveyorPos <> OldRejConveyorPos AND (k < RejConveyorPos OR k > RejConveyorPos + REJ_ENC_PERIOD / 2) AND RejLoopCount > 0 DO
		ConvArray[k] := ConvSample;
		k := (k + 1) MOD REJ_ENC_PERIOD;
		RejLoopCount := RejLoopCount - 1;
	END_WHILE
	
	OldRejConveyorPos	:= RejConveyorPos;
	
	//Load bottle information in actual position
	ConvArray[RejConveyorPos]	:= 0;
	ConvArray[RejConveyorPos].0	:= BottleReject;
	
	//////////////////////////////////////////////////////////////////////////////////////////////
	//
	// Rephasing photocell
	//
	
	//Begin of bottle
	R_RejectFtc.CLK	:= diBottleRejectIn;
	R_RejectFtc();
	
	IF R_RejectFtc.Q THEN
		//Sample bottle information
		ConvSampleFtc	:= ConvArray[RejFtcPos];
		ConvSampleFtc.1	:= ConvSampleFtc.0;
		
		//Write bottle information on array
		FOR k := 0 TO RejBottleDia DO
			ConvArray[(RejFtcPos + k) MOD REJ_ENC_PERIOD] := ConvSampleFtc;
		END_FOR
	END_IF

	//////////////////////////////////////////////////////////////////////////////////////////////
	//
	// Pusher
	//
	RejConvSpeedCalc.Enable	:= TRUE;
	RejConvSpeedCalc.Gain	:= 1;
	RejConvSpeedCalc.TimeConstant	:= 40.0 / 1000.0;						//40ms
	RejConvSpeedCalc.In		:= RejEncoderPos;
	RejConvSpeedCalc();
	
	RejConvSpeed	:= LIMIT(-50000, RejConvSpeedCalc.Out, +50000);			//Limit speed at 50k u/s
	PusherCompDelay	:= REAL_TO_DINT(0.020 * RejConvSpeed);					//Delay of pneumatic
	PusherCompMove	:= REAL_TO_DINT(0.028 * RejConvSpeed);					//Delay of pusher movement
	
	PusherFwPos		:= MAX(RejPusherPos + PusherCompDelay + PusherCompMove + REJ_ENC_PERIOD, 0) MOD REJ_ENC_PERIOD;
	
	R_RejectPres.CLK := ConvArray[PusherFwPos].1;
	R_RejectPres();
	
	IF R_RejectPres.Q THEN
		RejectSidelPres		:= TRUE;
		RejConveyorPosFw	:= RejConveyorPos;
		RejConveyorPosBw	:= (RejConveyorPosFw + PusherCompMove + REJ_ENC_PERIOD) MOD REJ_ENC_PERIOD;
	END_IF
	
	IF RejectSidelPres AND NOT
		(RejConveyorPos >= RejConveyorPosFw AND RejConveyorPos <= RejConveyorPosBw OR
		RejConveyorPosBw < RejConveyorPosFw AND (RejConveyorPos >= RejConveyorPosFw OR RejConveyorPos <= RejConveyorPosBw)) THEN
		
		RejectSidelPres	:= FALSE;
	END_IF
	
	//Sidel reject forward / backward movement
	IF NOT MCHmi.Reject.Ext.Enable THEN 
		RejectSidelAuto	:= FALSE;
	ELSE
		RejectSidelAuto	:= RejectSidelPres;
	END_IF
	
	IF MCHmi.Reject.Ext.Mode.VALVE_MANUAL THEN					//Manual mode
		RejectSidelForward		:= TRUE;
	ELSIF MCHmi.Reject.Ext.Mode.VALVE_AUTO THEN					//Automatic mode
		RejectSidelForward		:= RejectSidelAuto;
	ELSE														//Off
		RejectSidelForward		:= FALSE;
	END_IF
	
	doRejectSidelSignal		:= RejectSidelForward;
	
	//////////////////////////////////////////////////////////////////////////////////////////////
	//
	// Reject detection
	//
	
	//Reject pusher command pulse
	R_RejectPusherCmd.CLK := doRejectSidelSignal;
	R_RejectPusherCmd();
	
	//Reject detection photocell pulse
	R_RejectDetect.CLK	:= diBottleRejectOut;
	R_RejectDetect();
	
	//Detection window
	TOF_RejectDetect.IN	:= R_RejectPusherCmd.Q;
	TOF_RejectDetect(PT := T#150ms);

	F_TOFRejectDetect.CLK := TOF_RejectDetect.Q;
	F_TOFRejectDetect();
	
	IF R_RejectPusherCmd.Q THEN
		RejectDetected	:= FALSE;
	ELSIF TOF_RejectDetect.Q AND diBottleRejectOut THEN
		RejectDetected	:= TRUE;
	ELSIF F_TOFRejectDetect.Q AND NOT RejectDetected AND MCHmi.Reject.Ext.Mode.VALVE_AUTO THEN
		ErrRejectDetect	:= TRUE;
	END_IF
	
	IF MCAlarmReset THEN
		ErrRejectDetect	:= FALSE;
	END_IF
	
	//////////////////////////////////////////////////////////////////////////////////////////////
	//
	// Bottle stuck in reject area
	//
	
	//Reject detection photocell
	TON_RejectStuck.IN	:= diBottleRejectOut;
	TON_RejectStuck(PT := T#500ms);

	IF TON_RejectStuck.Q AND gHandlingInterface.Status.ConvSpeedOk THEN
		ErrRejectStuck	:= TRUE;
	ELSIF MCAlarmReset THEN
		ErrRejectStuck	:= FALSE;
	END_IF

	//////////////////////////////////////////////////////////////////////////////////////////////
	//
	// Error management
	//

	// Broken wire error

	IF ErrRejectBrokenWire THEN
		doRejBrokenWireReset := MCAlarmReset;
	ELSE
		doRejBrokenWireReset := FALSE;
	END_IF

	IF diRejBrokenWireA OR diRejBrokenWireB THEN
		ErrRejectBrokenWire	:= TRUE;
	ELSIF MCAlarmReset THEN
		ErrRejectBrokenWire	:= FALSE;
	END_IF
	
END_ACTION
