ACTION ACT_Gate:
	//////////////////////////////////////////////////////////////////////////////
	//
	// Check close gate condition in macromodules
	//
	
	CloseGateMacro		:= FALSE;
	FOR i := 0 TO MAX_BAY - 1 DO
		FOR j := 0 TO 1 DO
			IF gMM[GROUP1_1+i+10*j].Enable AND 
				gMM[MC].Status.UnitModeCurrent <> MODE_MANUAL AND gMM[GROUP1_1+i+10*j].Status.UnitModeCurrent <> MODE_MANUAL THEN
						
				IF gMM[GROUP1_1+i+10*j].Admin.TotalAlarm.CloseGate THEN
					CloseGateMacro 	:= TRUE;
				END_IF
				
			END_IF
		END_FOR
	END_FOR
	
	i	:= HOTMELT_AUX;
	IF gMM[i].Enable AND 
		gMM[MC].Status.UnitModeCurrent <> MODE_MANUAL AND gMM[i].Status.UnitModeCurrent <> MODE_MANUAL THEN
					
		IF gMM[i].Admin.TotalAlarm.CloseGate THEN
			CloseGateMacro 	:= TRUE;
		END_IF
	END_IF	
		
	i	:= HANDLING;
	IF gMM[i].Enable AND 
		gMM[MC].Status.UnitModeCurrent <> MODE_MANUAL AND gMM[i].Status.UnitModeCurrent <> MODE_MANUAL THEN
					
		IF gMM[i].Admin.TotalAlarm.CloseGate THEN
			CloseGateMacro 	:= TRUE;
		END_IF
	END_IF
	
	IF CloseGateMacro OR gMM[MC].Admin.TotalAlarm.CloseGate THEN
		GateAutoOpen := FALSE;
	ELSIF gMM[MC].Status.UnitModeCurrent = MODE_AUTO AND gMM[MC].Status.GroupExecute AND gHandlingInterface.Status.ConvSpeedOk THEN
		GateAutoOpen := TRUE;
	END_IF

	//////////////////////////////////////////////////////////////////////////////
	//
	// Command buttons configuration
	//
	MCHmi.CommandBar.GateOpen.Present	:= TRUE;
	MCHmi.CommandBar.GateOpen.Enable	:= TRUE;
	MCHmi.CommandBar.GateClose.Present	:= TRUE;
	MCHmi.CommandBar.GateClose.Enable	:= TRUE;
		
	//////////////////////////////////////////////////////////////////////////////
	//
	// Gate mode selector
	//
	R_HMIGateOpen.CLK 	:= MCHmi.CommandBar.GateOpen.Cmd;
	R_HMIGateOpen();
	
	R_HMIGateClose.CLK 	:= MCHmi.CommandBar.GateClose.Cmd;
	R_HMIGateClose();
	
	CASE StGateMode OF
	
		0:	//Gate auto close
			IF GateAutoOpen THEN
				StGateMode	:= 1;
			ELSIF R_HMIGateClose.Q THEN
				StGateMode	:= 4;
			ELSIF R_HMIGateOpen.Q THEN
				StGateMode	:= 3;
			END_IF
			
		1:	//Gate auto open
			IF NOT GateAutoOpen THEN
				StGateMode	:= 0;
			ELSIF R_HMIGateClose.Q THEN
				StGateMode	:= 4;
			ELSIF R_HMIGateOpen.Q THEN
				StGateMode	:= 3;
			END_IF
	
		3:	//Gate man open
			IF R_HMIGateClose.Q THEN
				StGateMode 	:= 4;
			ELSIF R_HMIGateOpen.Q THEN
				StGateMode 	:= 0;
			END_IF
	
		4:	//Close
			IF R_HMIGateClose.Q THEN
				StGateMode	:= 0;
			ELSIF R_HMIGateOpen.Q THEN
				StGateMode	:= 3;
			END_IF
	
	END_CASE

	GateManualMode	:= StGateMode = 3;
	GateOffMode		:= StGateMode = 4;
	GateAutoMode	:= StGateMode = 0 OR StGateMode = 1;
	GateCloseMode	:= StGateMode = 0 OR StGateMode = 4;

	IF GateSpeedOk THEN
		GateCmdClose := GateCloseMode;
	END_IF
	
	MCHmi.CommandBar.GateOpen.State 	:= GateManualMode;														//Gate open status led
	MCHmi.CommandBar.GateClose.State 	:= GateOffMode;															//Gate close status led
	
END_ACTION
